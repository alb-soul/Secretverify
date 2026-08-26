#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────
#  secretverify installer v1.1.0 — Linux / macOS / WSL / Git Bash
#  Pasang ke folder PATH agar bisa dipanggil dari mana saja.
#
#  Pakai:
#    curl -fsSL https://raw.githubusercontent.com/alb-soul/Secretverify/main/install.sh | bash
# ─────────────────────────────────────────────────────────────
set -euo pipefail

INSTALLER_VERSION="1.1.0"
SV_EXPECT_MIN_LINES=3400     # sanity: script utuh (validator ~4.1k baris)

REPO="alb-soul/Secretverify"
BRANCH="${SV_BRANCH:-main}"
# Cache-buster: CDN raw.github max-age=300 -> query unik memaksa fetch baru.
RAW_URL="https://raw.githubusercontent.com/${REPO}/${BRANCH}/secretverify?nocache=$(date +%s)"
API_URL="https://api.github.com/repos/${REPO}/contents/secretverify?ref=${BRANCH}&nocache=$(date +%s)"

info() { printf '\033[1;36m[i]\033[0m %s\n' "$*"; }
ok()   { printf '\033[1;32m[✓]\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[!]\033[0m %s\n' "$*"; }
fail() { printf '\033[1;31m[✗]\033[0m %s\n' "$*"; exit 1; }

info "secretverify installer v${INSTALLER_VERSION}"

# ── 0. Pre-checks
command -v curl >/dev/null 2>&1 || fail "curl tidak ditemukan. Install: apt install curl"
command -v python3 >/dev/null 2>&1 || warn "python3 tidak ada — validator MongoDB (#159) tidak akan jalan."

# ── 1. Folder target (pilih yang writable)
if [[ -w /usr/local/bin ]]; then
    DEST="/usr/local/bin"
elif [[ -w "$HOME/.local/bin" || -d "$HOME/.local/bin" ]]; then
    DEST="$HOME/.local/bin"
elif [[ -w /usr/bin ]]; then
    DEST="/usr/bin"
else
    DEST="$HOME/.local/bin"
fi
mkdir -p "$DEST"

# ── 2. Download
info "Downloading secretverify"
info "  sumber : ${RAW_URL%%\?*} (CDN-bypassed)"
tmp="$(mktemp)"
tmp_api="$(mktemp)"
trap 'rm -f "$tmp" "$tmp_api"' EXIT

fetch_ok=0
if curl -fsSL "$RAW_URL" -o "$tmp"; then
    bash -n "$tmp" 2>/dev/null && fetch_ok=1
fi
if (( ! fetch_ok )); then
    warn "raw.githubusercontent gagal/stale — fallback ke api.github.com"
    curl -fsSL -H "Accept: application/vnd.github.raw" "$API_URL" -o "$tmp_api"         || fail "Gagal download dari dua sumber. Cek koneksi internet."
    mv "$tmp_api" "$tmp"
fi

# ── 3. Validasi sebelum pasang
[[ -s "$tmp" ]] || fail "File hasil download kosong."
bash -n "$tmp" || fail "File rusak (syntax error) — download korup?"
lines=$(wc -l < "$tmp")
(( lines >= SV_EXPECT_MIN_LINES )) || fail "File terlalu kecil (${lines} baris) — kemungkinan halaman error, bukan script."

# ── 4. Pasang
install -m 755 "$tmp" "$DEST/secretverify"

# ── 5. Verifikasi pasca-install (non-interaktif: nomor di luar rentang)
ver_out="$(bash "$DEST/secretverify" 99999 2>&1 || true)"
if [[ "$ver_out" == *"rentang 1-"* ]]; then
    ok "Verifikasi OK — script utuh (rentang menu terbaca)."
else
    warn "Verifikasi otomatis tidak konklusif. Coba manual: secretverify lalu ketik /cari"
fi

# ── 6. PATH notice
case ":$PATH:" in
    *":$DEST:"*) : ;;
    *) warn "'$DEST' belum ada di PATH. Tambahkan ke ~/.bashrc:"
       info "  echo 'export PATH=\"\$PATH:$DEST\"' >> ~/.bashrc && source ~/.bashrc" ;;
esac

ok "Terpasang: $DEST/secretverify"
info "Jalankan : secretverify          (menu interaktif)"
info "           secretverify 17        (one-shot: validasi Stripe)"
info "Uninstall: rm $DEST/secretverify"
