#!/usr/bin/env bash
# Test suite secretverify — mock server lokal, tanpa menyentuh layanan asli.
set -euo pipefail

cd "$(dirname -- "${BASH_SOURCE[0]}")/.."
SV="./secretverify"
tmp="$(mktemp -d)"
mock_pid=""
cleanup() {
    [[ -n "$mock_pid" ]] && kill "$mock_pid" 2>/dev/null || true
    rm -rf -- "$tmp"
}
trap cleanup EXIT

pass=0
fail=0
ok() { pass=$((pass + 1)); printf 'ok   %s\n' "$1"; }
no() { fail=$((fail + 1)); printf 'FAIL %s\n' "$1"; }
has() { if grep -qF -- "$2" "$3"; then ok "$1"; else no "$1"; fi; }
hasnt() { if grep -qF -- "$2" "$3"; then no "$1"; else ok "$1"; fi; }

# ── 0. syntax + shellcheck ───────────────────────────────────
bash -n "$SV" && ok "bash -n secretverify" || no "bash -n secretverify"
bash -n install.sh && ok "bash -n install.sh" || no "bash -n install.sh"
if command -v shellcheck >/dev/null 2>&1; then
    if shellcheck "$SV" install.sh; then ok "shellcheck"; else no "shellcheck"; fi
fi

# ── 1. parser teks ───────────────────────────────────────────
LONG="$(printf 'A%.0s' $(seq 1 120))..."
cat > "$tmp/text.txt" <<EOF
[CRITICAL] GitHub Personal Access Token (ghp_) | DUMMY_VALID | https://example.test/a
[CRITICAL] GitHub Personal Access Token (ghp_) | DUMMY_INVALID | https://example.test/b
[CRITICAL] GitHub Personal Access Token (ghp_) | ${LONG} | https://example.test/c
[HIGH] Resend API Key (re_) (decoded) | DUMMY_VALID | https://example.test/d
[CRITICAL] Private Key (PEM) | -----BEGIN RSA PRIVATE KEY-----\nMIIE...\n-----END RSA PRIVATE KEY----- | https://example.test/e
[LOW] Unknown Pattern | value | https://example.test/f
EOF

"$SV" --batch "$tmp/text.txt" --parse-only > "$tmp/parse.txt" 2>/dev/null || true
has "parser: baris valid terbaca" "[PARSED] GitHub" "$tmp/parse.txt"
has "parser: (decoded) diabaikan" "[PARSED] Resend" "$tmp/parse.txt"
has "parser: private key \\n di-unescape" "[PARSED] Private Key" "$tmp/parse.txt"
has "parser: nilai terpotong di-skip" "nilai terpotong" "$tmp/parse.txt"
has "parser: pola tak dikenal di-skip" "belum ada validator" "$tmp/parse.txt"

# ── 2. parser JSON ───────────────────────────────────────────
python3 - "$tmp/findings.json" <<'PY'
import json, sys
p = sys.argv[1]
rows = [
    {"url": "https://example.test/a", "pattern": "GitHub Personal Access Token (ghp_)", "match": "DUMMY_VALID", "severity": "CRITICAL", "line": 1},
    {"url": "https://example.test/b", "pattern": "Private Key (PEM)", "match": "-----BEGIN RSA PRIVATE KEY-----\nMIIE...\n-----END RSA PRIVATE KEY-----", "severity": "CRITICAL", "line": 2},
    {"url": "https://example.test/c", "pattern": "Resend API Key (re_) (decoded)", "match": "DUMMY_VALID", "severity": "HIGH", "line": 3},
]
with open(p, "w") as f:
    for r in rows:
        f.write(json.dumps(r) + "\n")
PY
"$SV" --json "$tmp/findings.json" --parse-only > "$tmp/parse_json.txt" 2>/dev/null || true
has "json: pola terbaca" "[PARSED] GitHub" "$tmp/parse_json.txt"
has "json: private key terbaca" "[PARSED] Private Key" "$tmp/parse_json.txt"
has "json: decoded terbaca" "[PARSED] Resend" "$tmp/parse_json.txt"

# ── 3. mock server: VALID / INVALID ─────────────────────────
python3 tests/mock_server.py 0 > "$tmp/port" 2>/dev/null &
mock_pid=$!
for _ in $(seq 1 50); do [[ -s "$tmp/port" ]] && break; sleep 0.1; done
port="$(cat "$tmp/port")"
export SV_MOCK_BASE="http://127.0.0.1:${port}"

cat > "$tmp/batch.txt" <<'EOF'
[CRITICAL] GitHub Personal Access Token (ghp_) | DUMMY_VALID | https://example.test/a
[CRITICAL] GitHub Personal Access Token (ghp_) | DUMMY_INVALID | https://example.test/b
[CRITICAL] Anthropic API Key | DUMMY_VALID | https://example.test/c
EOF
set +e
"$SV" --batch "$tmp/batch.txt" --timeout 3 --quiet > "$tmp/out.txt" 2>/dev/null
rc=$?
set -e
has "mock: VALID" "[VALID] GitHub" "$tmp/out.txt"
has "mock: INVALID" "[INVALID] GitHub" "$tmp/out.txt"
has "mock: VALID Anthropic" "[VALID] Anthropic" "$tmp/out.txt"
[[ "$rc" -eq 2 ]] && ok "exit code 2 saat ada VALID" || no "exit code 2 saat ada VALID (dapat $rc)"

# ── 4. network error → UNKNOWN + exit 3 ─────────────────────
cat > "$tmp/net.txt" <<'EOF'
[CRITICAL] GitHub Personal Access Token (ghp_) | DUMMY_VALID | https://example.test/a
EOF
set +e
SV_MOCK_BASE="http://127.0.0.1:1" "$SV" --batch "$tmp/net.txt" --timeout 1 --quiet > "$tmp/net_out.txt" 2>/dev/null
rc=$?
set -e
has "network: UNKNOWN" "[UNKNOWN] GitHub" "$tmp/net_out.txt"
[[ "$rc" -eq 3 ]] && ok "exit code 3 saat UNKNOWN" || no "exit code 3 saat UNKNOWN (dapat $rc)"

# ── 5. tidak ada secret di argv (ps) ────────────────────────
kill "$mock_pid" 2>/dev/null || true
wait "$mock_pid" 2>/dev/null || true
MOCK_DELAY=2 python3 tests/mock_server.py 0 > "$tmp/port2" 2>/dev/null &
mock_pid=$!
for _ in $(seq 1 50); do [[ -s "$tmp/port2" ]] && break; sleep 0.1; done
port2="$(cat "$tmp/port2")"
sentinel="SENTINEL_$(date +%s)_$$"
printf '[CRITICAL] GitHub Personal Access Token (ghp_) | %s | https://example.test/x\n' "$sentinel" > "$tmp/sentinel.txt"
SV_MOCK_BASE="http://127.0.0.1:${port2}" "$SV" --batch "$tmp/sentinel.txt" --timeout 5 --quiet > /dev/null 2>&1 &
sv_pid=$!
sleep 0.7
if ps -ef | grep -F -- "$sentinel" | grep -v grep >/dev/null 2>&1; then
    no "secret tidak muncul di argv ps"
else
    ok "secret tidak muncul di argv ps"
fi
wait "$sv_pid" 2>/dev/null || true

# ── 6. CLI dasar ─────────────────────────────────────────────
"$SV" --version | grep -q '^secretverify v' && ok "--version" || no "--version"
"$SV" --list-validators | grep -q 'GitHub' && ok "--list-validators" || no "--list-validators"
"$SV" --pattern-map | grep -q '483' || true
[[ "$("$SV" --pattern-map | wc -l)" -ge 480 ]] && ok "--pattern-map 483 baris" || no "--pattern-map"

# ── 7. installer kering (tanpa sudo) ────────────────────────
if BINDIR="$tmp/bin" ./install.sh > "$tmp/install.txt" 2>&1; then
    ok "install.sh BINDIR sementara"
    [[ -x "$tmp/bin/secretverify" ]] && ok "install.sh memasang file executable" || no "install.sh executable"
    "$tmp/bin/secretverify" --version | grep -q '^secretverify v' && ok "install.sh verifikasi --version" || no "install.sh verifikasi"
    BINDIR="$tmp/bin" ./install.sh --uninstall >/dev/null 2>&1 && [[ ! -e "$tmp/bin/secretverify" ]] && ok "install.sh --uninstall" || no "install.sh --uninstall"
else
    no "install.sh BINDIR sementara"
fi

printf '\n== %d passed, %d failed ==\n' "$pass" "$fail"
[[ "$fail" -eq 0 ]]
