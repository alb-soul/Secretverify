#!/usr/bin/env bash
# install.sh — pasang secretverify dari clone repo ini sebagai FILE BIASA
# (bukan symlink) di $BINDIR (default /usr/local/bin).
#
#   ./install.sh                 pasang ke /usr/local/bin
#   BINDIR=~/.local/bin ./install.sh
#   PREFIX=/opt/tools ./install.sh    → /opt/tools/bin
#   ./install.sh --uninstall     hapus $BINDIR/secretverify saja
#
# Update: git pull && ./install.sh
#
# Script ini tidak men-download/clone apa pun dan tidak mengubah PATH/shell rc.
# Idempoten: aman dijalankan berulang.
set -euo pipefail

readonly NAME="secretverify"
readonly MIN_BYTES=150000   # sanity: script utuh (±220 KB)

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
readonly SCRIPT_DIR
readonly SRC="$SCRIPT_DIR/$NAME"

if [[ -n "${BINDIR:-}" ]]; then
    BIN_DIR="$BINDIR"
elif [[ -n "${PREFIX:-}" ]]; then
    BIN_DIR="${PREFIX%/}/bin"
else
    BIN_DIR="/usr/local/bin"
fi
[[ "$BIN_DIR" == "/" ]] || BIN_DIR="${BIN_DIR%/}"
readonly BIN_DIR
readonly DEST="$BIN_DIR/$NAME"

info() { printf '[*] %s\n' "$*"; }
warn() { printf '[!] WARN: %s\n' "$*" >&2; }
die() {
    printf '[x] ERROR: %s\n' "$*" >&2
    exit 1
}

usage() {
    cat <<EOF
Usage: ./install.sh [--uninstall] [-h|--help]

Pasang $NAME dari source di direktori script ini ke:
  $DEST

Opsi:
  --uninstall   hapus \$BINDIR/$NAME (hanya file itu; salinan lain tidak disentuh)
  -h, --help    tampilkan bantuan ini

Variabel lingkungan:
  BINDIR=<dir>  direktori tujuan (default /usr/local/bin)
  PREFIX=<dir>  tujuan = <dir>/bin (diabaikan bila BINDIR diset)

sudo dipakai hanya bila direktori tujuan tidak bisa ditulis user saat ini.
Tidak ada download, tidak mengubah PATH, tidak mengubah shell rc.
EOF
}

# ─── sudo seperlunya ──────────────────────────────────────────────────────────

SUDO=()

run() {
    if ((${#SUDO[@]})); then
        "${SUDO[@]}" "$@"
    else
        "$@"
    fi
}

nearest_existing_dir() {
    local d="$1"
    while [[ ! -d "$d" ]]; do
        d="$(dirname -- "$d")"
    done
    printf '%s\n' "$d"
}

setup_privileges() {
    if [[ "$(id -u)" -eq 0 ]]; then
        return
    fi
    local probe
    probe="$(nearest_existing_dir "$BIN_DIR")"
    if [[ -w "$probe" ]]; then
        return
    fi
    if ! command -v sudo >/dev/null 2>&1; then
        die "$probe tidak bisa ditulis user $(id -un) dan sudo tidak tersedia. Jalankan sebagai root, atau pilih direktori lain: BINDIR=\$HOME/.local/bin ./install.sh"
    fi
    info "$probe butuh hak root → memakai sudo"
    if ! sudo -v; then
        die "sudo gagal (password salah / tidak ada terminal / bukan sudoer). Jalankan ulang di terminal interaktif, sebagai root, atau dengan BINDIR=\$HOME/.local/bin"
    fi
    SUDO=(sudo)
}

# ─── PATH ─────────────────────────────────────────────────────────────────────

list_path_copies() {
    local dir f ver seen=""
    local IFS=':'
    for dir in $PATH; do
        [[ -n "$dir" ]] || dir="."
        f="$dir/$NAME"
        [[ -f "$f" && -x "$f" ]] || continue
        case ":$seen:" in *":$f:"*) continue ;; esac
        seen="$seen:$f"
        ver="$("$f" --version 2>/dev/null | head -n1 || true)"
        if [[ -L "$f" ]]; then
            printf '      %s -> %s  (%s)\n' "$f" "$(readlink -f -- "$f" 2>/dev/null || readlink -- "$f")" "${ver:-versi tidak terbaca}"
        else
            printf '      %s  (%s)\n' "$f" "${ver:-versi tidak terbaca}"
        fi
    done
}

check_path_resolution() {
    hash -r 2>/dev/null || true
    local found
    found="$(command -v "$NAME" 2>/dev/null || true)"
    if [[ -z "$found" ]]; then
        warn "$BIN_DIR tidak ada di PATH — '$NAME' belum bisa dipanggil tanpa path lengkap. Tambahkan $BIN_DIR ke PATH (script ini tidak mengubah shell rc)."
        return
    fi
    if [[ "$found" -ef "$DEST" ]]; then
        info "PATH OK: '$NAME' → $found"
        local others
        others="$(list_path_copies | grep -vF -- "      $found " || true)"
        if [[ -n "$others" ]]; then
            info "salinan lain di PATH (tertutup oleh $found, tidak terpakai):"
            printf '%s\n' "$others"
        fi
        return
    fi
    warn "'$NAME' di PATH menunjuk ke $found, BUKAN $DEST — versi yang baru dipasang TIDAK akan terpakai."
    warn "Semua salinan di PATH (urutan prioritas):"
    list_path_copies >&2
    warn "Hapus/ganti nama salinan yang mendahului $DEST (script ini tidak menghapusnya otomatis), lalu jalankan: hash -r"
}

# ─── aksi ─────────────────────────────────────────────────────────────────────

do_uninstall() {
    if [[ ! -e "$DEST" && ! -L "$DEST" ]]; then
        info "$DEST tidak ada — tidak ada yang dihapus"
    else
        if [[ -d "$DEST" && ! -L "$DEST" ]]; then
            die "$DEST adalah direktori — tidak disentuh"
        fi
        setup_privileges
        run rm -f -- "$DEST"
        info "dihapus: $DEST"
    fi
    hash -r 2>/dev/null || true
    local left
    left="$(list_path_copies)"
    if [[ -n "$left" ]]; then
        warn "masih ada salinan $NAME lain di PATH (tidak disentuh):"
        printf '%s\n' "$left" >&2
    fi
}

do_install() {
    [[ -f "$SRC" ]] || die "source tidak ditemukan: $SRC — jalankan install.sh dari clone repo Secretverify"
    [[ -d "$DEST" && ! -L "$DEST" ]] && die "$DEST adalah direktori — hapus/pindahkan dulu"

    command -v bash >/dev/null 2>&1 || die "bash tidak ditemukan"
    command -v curl >/dev/null 2>&1 || warn "curl tidak ditemukan — validator HTTP tidak akan jalan"
    command -v python3 >/dev/null 2>&1 || warn "python3 tidak ditemukan — batch parser, MongoDB, dan Azure Storage HMAC tidak akan jalan"

    local size
    size="$(wc -c < "$SRC")"
    (( size >= MIN_BYTES )) || die "file source terlalu kecil (${size} bytes) — clone rusak?"

    bash -n "$SRC" || die "syntax error di $SRC — file rusak?"
    local srcver
    srcver="$(bash "$SRC" --version 2>&1)" || die "source tidak bisa dijalankan: $srcver"
    info "source: $srcver ($size bytes)"

    setup_privileges

    run mkdir -p -- "$BIN_DIR"
    if [[ -L "$DEST" ]]; then
        info "$DEST berupa symlink → $(readlink -- "$DEST"); symlink dihapus (target-nya tidak disentuh)"
        run rm -f -- "$DEST"
    fi
    run install -m 755 -- "$SRC" "$DEST"
    info "terpasang: $DEST"

    local got
    if ! got="$("$DEST" --version 2>&1)"; then
        die "verifikasi gagal: '$DEST --version' error: $got"
    fi
    info "verifikasi: $DEST --version → $got"
    check_path_resolution
}

main() {
    local action="install"
    while (($#)); do
        case "$1" in
        --uninstall) action="uninstall" ;;
        -h | --help)
            usage
            exit 0
            ;;
        *)
            printf '[x] ERROR: opsi tidak dikenal: %s\n\n' "$1" >&2
            usage >&2
            exit 2
            ;;
        esac
        shift
    done
    if [[ "$action" == "uninstall" ]]; then
        do_uninstall
    else
        do_install
    fi
}

main "$@"
