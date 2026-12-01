# secretverify

**Interactive Secret / Token Validator + batch validator untuk [secrethunter2](https://github.com/alb-soul/Secrethunter2) v2.5.0.**

Jalankan sekali, pilih layanan, tempel API key/token, dan script akan mengecek validitasnya
ke endpoint resmi (read-only) atau memvalidasi format bila butuh konteks tambahan.

Mendukung **219+ layanan** — AWS, Google, GitHub, GitLab, Stripe, Telegram, Twilio, Discord,
Slack, Azure Storage, MongoDB URI, Tavily, Firecrawl, Adyen, dan lainnya — dengan menu
interaktif, pencarian layanan (`/kata`), laporan valid/invalid, serta **mode batch** yang
membaca `secrets.txt` atau `--json` dari secrethunter2.

## Fitur

- ✅ **219+ layanan** dalam satu tool
- 🔎 **Pencarian** ketik `/stripe`, `/github`, `/aws`, `/mongo`, dst.
- 🚀 **Auto-jump** setelah pencarian: langsung tanya "Langsung cek #17?"
- 🧪 **Verifikasi nyata** — HTTP read-only ke endpoint resmi dengan key/token Anda
- 📦 **Batch mode** — `secretverify --batch secrets.txt` / `--json findings.json`
- 🧹 **Aman** — secret tidak pernah masuk argumen proses (`ps`), temp file `mktemp` 0700,
  log/hasil diredaksi, file hasil 0600
- 🗄️ **MongoDB URI** — TCP + isMaster + SCRAM auth (butuh reach host di URI)
- ☁️ **Azure Storage Account Key** — signed SharedKey request (list containers, read-only)
- 🎯 **Format-check** untuk layanan yang butuh context tambahan (client_id, tenant, dsb.)
- 📋 **Session log** — simpan hasil validasi ke file (tombol `S`)
- ⏱️ **CLI one-shot**: `secretverify 17` langsung validasi Stripe sekali jalan

## Instalasi

### Prasyarat

- `bash` (Linux/macOS, WSL, atau Git Bash)
- `curl`
- `python3` — untuk parser batch, MongoDB URI, dan Azure Storage HMAC (opsional untuk mode interaktif murni)

### Linux / macOS / WSL / Git Bash

```bash
git clone https://github.com/alb-soul/Secretverify.git
cd Secretverify
./install.sh
```

Installer memasang **salinan file biasa** (bukan symlink) ke `/usr/local/bin/secretverify`,
memakai `sudo` hanya bila direktori tujuan tidak bisa ditulis. Setelah itu ia memverifikasi
`secretverify --version` dan memperingatkan bila ada salinan lain di `PATH` yang mendahului
`/usr/local/bin` (salinan itu tidak dihapus otomatis).

```bash
git pull && ./install.sh                  # update
BINDIR="$HOME/.local/bin" ./install.sh    # tujuan lain (tanpa sudo); atau PREFIX=/opt/x → /opt/x/bin
./install.sh --uninstall                  # hapus $BINDIR/secretverify saja
./install.sh --help
```

Installer tidak men-download apa pun, tidak mengubah `PATH`/shell rc, dan idempoten.

### Windows

Repo masih menyertakan `install.bat` (legacy). Untuk WSL/Git Bash, gunakan `./install.sh`
di atas. Untuk Command Prompt/PowerShell, jalankan `install.bat` dari clone repo, lalu
pastikan folder instalasi ada di `PATH`.

### Tanpa install

```bash
git clone https://github.com/alb-soul/Secretverify.git
cd Secretverify
./secretverify
```

## Penggunaan interaktif

```bash
secretverify                # menu interaktif
secretverify 17             # langsung validasi Stripe (one-shot)
secretverify --version
secretverify --help
```

Di dalam menu:

| Input | Aksi |
|-------|------|
| `1-219` | Pilih layanan |
| `/kata` | Cari layanan (mis. `/stripe`, `/aws`) |
| `C` | Bersihkan layar |
| `S` | Simpan log sesi ke file (0600, teredaksi) |
| `Q` | Keluar |

## Batch mode — dipakai bersama secrethunter2

secrethunter2 v2.5.0 menulis satu temuan per baris:

```
[SEVERITY] Nama Layanan | nilai | url
```

Nilai di mode teks dipotong 120 karakter + `...`; newline/tab di-escape menjadi `\n`/`\t`.
Untuk nilai penuh (private key, token panjang), pakai `--json`:

```bash
# 1. scan
secrethunter2 -l urls.txt -o secrets.txt
# atau
secrethunter2 -l urls.txt --json > findings.json

# 2. validasi
secretverify --batch secrets.txt
secretverify --json findings.json

# 3. simpan hasil teredaksi + rate-limit
secretverify --batch secrets.txt --out hasil.txt --rate 2 --timeout 10
```

Opsi batch:

| Opsi | Arti |
|---|---|
| `--batch <file>` | input teks `[SEVERITY] Nama \| nilai \| url` |
| `--json <file>` | input JSONL dari secrethunter2 `--json` |
| `--stdin` | baca dari stdin (`--format text\|json` untuk memaksa) |
| `--out <file>` | tulis hasil ringkas teredaksi (0600) |
| `--rate <N>` | maksimal N request/detik (default 0 = tanpa batas) |
| `--timeout <detik>` | timeout per request (default 12) |
| `--only <sev,...>` | hanya proses severity tertentu, mis. `CRITICAL,HIGH` |
| `--parse-only` | parse + tampilkan pemetaan, tanpa HTTP |
| `--quiet` | hanya baris hasil, tanpa ringkasan |
| `--list-validators` | daftar pola yang punya validator |
| `--pattern-map` | tabel pemetaan 483 pola secrethunter2 → validator |

### Status per baris

```
[VALID]   GitHub | ghp_AB…WXYZ | https://target/app.js | HTTP 200
[INVALID] GitHub | ghp_AB…WXYZ | https://target/app.js | HTTP 401
[UNKNOWN] GitHub | ghp_AB…WXYZ | https://target/app.js | network/timeout
[SKIPPED] GitHub | ghp_AB…WXYZ | https://target/app.js | nilai terpotong 120 char — pakai --json
[MANUAL]  AWS    | AKIA…     | https://target/app.js | butuh Access Key ID + Secret
```

- **VALID** — endpoint menerima kredensial (bukti key aktif).
- **INVALID** — endpoint menolak (401/403/format salah).
- **UNKNOWN** — jaringan/timeout/rate-limit/body tidak konklusif.
- **SKIPPED** — nilai terpotong (`...`), placeholder, atau belum ada validator.
- **MANUAL** — butuh pasangan/konteks/endpoint; sengaja tidak diotomatiskan (termasuk webhook).

Nilai yang terpotong (`...` dari mode teks) **tidak pernah divalidasi** — gunakan `--json`.
Sufiks `" (decoded)"` di nama pola diabaikan saat memetakan validator. `\n` pada private key
di-unescape sebelum dicek.

### Exit code batch

| Kode | Arti |
|---|---|
| `0` | selesai, tidak ada VALID |
| `1` | error fatal (argumen/file/parser) |
| `2` | ada minimal satu VALID |
| `3` | ada UNKNOWN (jaringan) dan tidak ada VALID |

## Pemetaan pola

Lihat [`PATTERN-MAP.md`](PATTERN-MAP.md) — tabel 483 pola secrethunter2 v2.5.0 dengan status:

- **ADA** — validator live read-only.
- **ADA (format)** — cek format/struktur, tanpa request.
- **TIDAK ADA (manual)** — butuh pasangan/konteks/endpoint.
- **TIDAK PERLU** — publik by design, identifier, hash, atau pola generik.
- **TIDAK ADA** — belum ada validator (kandidat kontribusi berikutnya).

Ringkasan saat ini: **194 ADA live + 45 ADA (format) + 189 manual + 55 tidak perlu**.
Pola CRITICAL/HIGH yang belum punya validator live sudah dipetakan ke manual dengan alasan
(pasangan Access Key/Secret, tenant/endpoint, webhook yang tidak boleh ditrigger, dsb.).

Lihat juga [`AUDIT.md`](AUDIT.md) untuk temuan audit, status perbaikan, dan perbandingan
historis dengan salinan lama `secretverify.sh` v1.0.0 (sudah dihapus).

## Catatan Keamanan

- Tool ini hanya **verifikasi read-only** — tidak menulis, tidak mengirim pesan/email,
  tidak men-trigger webhook, tidak bertransaksi.
- Secret **tidak pernah** dikirim sebagai argumen proses: semua URL/header/body/user ditulis
  ke file `curl --config` sementara (0600) di direktori `mktemp` 0700.
- Log sesi dan file `--out` diredaksi (hanya sebagian karakter yang tampil) dan dibuat 0600.
- Beberapa layanan berbayar (AI/LLM) dapat membebankan biaya ke pemilik key. Validator batch
  memakai endpoint whoami/list/identity minimal; endpoint berbayar ditandai format/manual.
- Jangan pernah membagikan key/token yang Anda tempel.

## Lisensi

MIT
