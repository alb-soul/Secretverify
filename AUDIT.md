# AUDIT — secretverify

Audit ini dilakukan Desember 2026 terhadap repo `alb-soul/Secretverify` (basis v1.2.2,
4014 baris) dan diselaraskan dengan `secrethunter2` v2.5.0 (483 pola, audit 2026-11b).
Hasil akhir: **v2.0.0** (5454 baris), 25/25 test mock lulus, `bash -n` + `shellcheck` bersih.

## 0. Ringkasan perubahan

| Area | Sebelum (v1.2.2) | Sesudah (v2.0.0) |
|---|---|---|
| Layanan/menu | 219 | 219+ (batch mencakup 194 validator live + 45 format) |
| Mode | interaktif + one-shot | + batch `secrets.txt` / `--json` |
| HTTP | `curl` argumen berisi secret | `curl --config` 0600, secret tidak di argv |
| Log | 0644, beberapa token penuh | 0600, redaksi, `umask 077` |
| Webhook | POST pesan/trigger nyata | format-only / manual |
| Installer | download raw.github + line-count | salin dari clone, BINDIR/PREFIX, `--uninstall` |
| Test | tidak ada | `tests/run_tests.sh` (mock server) |
| Pemetaan pola | tidak ada | `PATTERN-MAP.md` 483 pola |

## 1. Temuan berprioritas

### P0 — kritis

| # | Temuan | Bukti | Status |
|---|---|---|---|
| P0-1 | `validate_cloudflare()` tidak ditutup; `validate_minio_access()`/`validate_minio_secret()` terdefinisi di dalamnya. Menu 215/216 = `command not found` sampai menu 4 dijalankan. | `declare -F` setelah source: 2 fungsi hilang; brace depth | **FIXED** — fungsi dipindah ke top-level |
| P0-2 | Secret masuk argumen proses: `curl -H "Authorization: Bearer …"`, `-u user:pass`, `-d client_secret=…`, URL `?apikey=…`, `openssl -macopt hexkey:…`, `python3 mongodb_check.py <uri>`. Terlihat di `ps`/auditd. | grep seluruh `curl`/`openssl`/`python3` | **FIXED** — `do_curl` menulis config 0600 di `$SV_TMP` 0700; Azure HMAC & MongoDB via stdin |
| P0-3 | Validator webhook mengirim aksi nyata: Slack POST pesan, MS Teams POST kartu, Zapier POST trigger. | `validate_slack`, `validate_teams`, `validate_zapier` | **FIXED** — format-only; webhook tidak pernah ditrigger |

### P1 — tinggi

| # | Temuan | Status |
|---|---|---|
| P1-1 | Token penuh di log/`pr_head`: SonarQube, Shopify, New Relic, Grafana, Mailchimp, Telegram, Twitter, Algolia, NRIQ. | **FIXED** — prefix 8–12 char |
| P1-2 | `save_log` menulis file 0644 (world-readable) berisi token parsial. | **FIXED** — `umask 077` + `chmod 600` |
| P1-3 | `_v_status` menganggap semua 2xx = VALID tanpa cek body; 403 selalu INVALID (banyak API memakai 403 untuk scope). | **PARTIAL** — batch registry memakai `ok` substring + `bad` per-layanan; validator interaktif lama masih generik |
| P1-4 | `_v_keyurl` melakukan dua request (status + body) → dua kali rate-limit/biaya. | **FIXED** — satu request, body ke temp |
| P1-5 | `validate_azure_storage` mengirim raw key ke `openssl -macopt hexkey:` (argv). | **FIXED** — HMAC di python via stdin |
| P1-6 | `validate_mongodb` mengirim URI (berisi password) sebagai argv python. | **FIXED** — URI via stdin |
| P1-7 | `validate_jfrog` memakai `/artifactory/api/system/ping` yang publik → false positive. | **FIXED** — `/artifactory/api/repositories` |
| P1-8 | `validate_iterable` memakai `byEmail?email=test@example.com` (bukan whoami). | **FIXED** — `/api/lists` |
| P1-9 | `validate_shopify` pin API `2026-07`; `validate_anthropic_admin` `/v1/organizations` (kemungkinan 404). | **FIXED** — Shopify `2026-10`; Anthropic `/v1/organizations/users?limit=1` |
| P1-10 | `basicpair` + `curl -u user` tanpa `:` → curl menanyakan password dan hang di batch. | **FIXED** — `user:` bila tidak ada `:` |
| P1-11 | Error jaringan ditelan: body kosong diperlakukan INVALID oleh banyak validator interaktif. | **PARTIAL** — batch mengembalikan UNKNOWN (`code=000`); validator interaktif lama belum semua dibedakan |
| P1-12 | `parse_keys` menggabung newline dengan koma → merusak JSON/PEM. | **PARTIAL** — batch punya parser khusus; input interaktif masih single-line |

### P2 — sedang/rendah

| # | Temuan | Status |
|---|---|---|
| P2-1 | `install.sh` lama men-download dari `raw.githubusercontent.com` (butuh jaringan, CDN cache), verifikasi hanya jumlah baris, tidak ada `--uninstall`/BINDIR/PREFIX. | **FIXED** — kontrak clone-copy |
| P2-2 | `install.sh` lama tidak mengganti symlink lama; bisa memasang ke `~/.local/bin` tanpa memberi tahu PATH. | **FIXED** |
| P2-3 | README menyebut 157/214/219 layanan secara tidak konsisten. | **FIXED** |
| P2-4 | `validate_weglot` POST `/translate` (aksi, konsumsi kuota). | **PARTIAL** — batch = format; interaktif masih POST dengan penjelasan |
| P2-5 | `validate_tavily` POST `/search` (konsumsi kredit). | **PARTIAL** — batch = format; interaktif masih POST |
| P2-6 | `validate_google_api` `_google_gemini_poc` memanggil `generateContent` (berbayar). | **PARTIAL** — opt-in `[y/N]`, tidak dipakai batch |
| P2-7 | `validate_minio_*` regex `^minio…` terlalu sempit; MinIO key asli tidak selalu berawalan `minio`. | **OPEN** — format-only, didokumentasikan |
| P2-8 | `validate_barecred` regex bisa false positive pada string minified. | **OPEN** — format-only |
| P2-9 | `validate_cloudflare` tetap menanyakan email saat token API invalid (UX). | **OPEN** |
| P2-10 | `validate_pubnub` history read-only; tidak ada whoami. | **OPEN** — info |
| P2-11 | `validate_square`/`validate_notion` pin versi API; perlu review berkala. | **OPEN** — versi diperbarui sebagian |
| P2-12 | Temp dir `$SV_TMP` tidak dibersihkan pada SIGKILL (hanya EXIT trap). | **OPEN** — risiko rendah (0700) |

## 2. Perbandingan salinan lama `secretverify.sh` (v1.0.0) vs repo

Salinan lama sudah **dihapus** pada 2026-12-01 atas permintaan pemilik repo, setelah
dibandingkan dan dipastikan tidak ada script lain yang memanggilnya (hanya referensi
dokumentasi di AUDIT/README). Tabel di bawah disimpan sebagai catatan historis.

| Metrik | Lama v1.0.0 | Repo v1.2.2 (sebelum audit) | Repo v2.0.0 |
|---|---|---|---|
| Baris | 2399 | 4014 | 5454 |
| Fungsi | 123 | 246 | 262 |
| Baris menu | 97 | 219 | 219 |
| Mode batch | tidak | tidak | ya |
| Safe curl | tidak | tidak | ya |
| Installer kontrak | tidak | download | clone-copy |
| Pattern map | tidak | tidak | 483 pola |

Perbedaan utama lama → repo (sebelum audit):

- Repo menambah **62+ layanan** dan menu bernomor 1–219 (lama 1–157): Clerk, Vercel, Supabase,
  PostHog, Doppler, Tailscale, Postman, Databricks, PlanetScale, Vault, OpenRouter, Groq, xAI,
  Mistral, Together, Perplexity, Fireworks, Deepgram, ElevenLabs, AssemblyAI, Stability,
  Pinecone, LangSmith, Figma, JFrog, Atlassian, Brevo, Flutterwave, Resend, Render, Netlify,
  Typeform, Webflow, Pulumi, Xata, Snyk, Mailjet, Docker, Ory, Jina, PyPI, RubyGems, Stytch,
  Asana, Bitly, Buildkite, Calendly, CircleCI, ClickUp, Contentful, Fastly, Honeycomb,
  Intercom, Iterable, JumpCloud, Klaviyo, LaunchDarkly, Lokalise, Neon, NVIDIA, Voyage,
  Cerebras, crates.io, DeepSeek, OneSignal, OpsGenie, Pivotal, Postmark, Rollbar, Sanity,
  HCP Terraform, Twitch, Shippo, Shodan, SauceLabs, Zendesk, Trello, Bitbucket, BrowserStack,
  Bugsnag, ButterCMS, Delighted, Backblaze, Fly.io, Infura, Meta, Teams, Zapier, Azure,
  1Password, Alibaba, Tencent, Amazon MWS, Auth0, Azure SAS, Hasura, Okta, Vault batch,
  Stripe webhook/restricted, Anthropic admin, reCAPTCHA, FCM, Sentry token, PlanetScale PW,
  Supabase publishable, Segment, GitHub App, Azure Storage, MongoDB, Tavily, Firecrawl,
  Heroku v2, Netlify PAT, Etherscan, Moralis, Alchemy, OpenWeather, DeepL, NewsAPI, OpenCage,
  Apify, Zoho, MessageBird, Statsig, Pipedrive, Jotform, Pushover, Kaggle, Cal.com,
  LlamaCloud, WorkOS, Grafana Cloud, Axiom, Splunk HEC, Adyen, GitLab special, OCID, Serper,
  Exa, SerpAPI, Amplitude, Hetzner, Scaleway, Vultr, Linode, OVH, Railway, Bunny, Fal,
  RunPod, Modal, Tinybird, Turso, Mux, Imgix, Paddle, Honeybadger, Better Stack, Deno, R2,
  bare credentials, MinIO, Flutterwave public, Clerk/Stytch test.
- Repo menambah fitur **`/cari` + auto-jump**, session log, dan split Clerk/Stytch/MinIO.
- Repo memperbaiki beberapa validator lama, tetapi juga membawa bug struktural Cloudflare/MinIO
  (P0-1) dan pola curl ber-secret-di-argv (P0-2).

## 3. Catatan integrasi secrethunter2 v2.5.0

- Parser menerima teks `[SEVERITY] Nama | nilai | url` dan JSONL `--json`.
- Sufiks `" (decoded)"` diabaikan saat lookup.
- Nilai terpotong (`...`, panjang ≥120) **tidak divalidasi** → `SKIPPED`, sarankan `--json`.
- `\n`/`\r`/`\t` di-unescape untuk pola private key.
- Dedup `(pola, nilai)` lintas URL; URL pertama dipertahankan.
- Rate-limit global (`--rate`) + timeout per request (`--timeout`).
- Hanya endpoint read-only: whoami/identity/list minimal. Webhook/Logic App/trigger = manual.
- Exit code: 0 selesai tanpa VALID · 1 fatal · 2 ada VALID · 3 ada UNKNOWN tanpa VALID.

## 4. Pemetaan pola

Lihat `PATTERN-MAP.md` (483 baris). Ringkasan:

- **194 ADA** — validator live read-only.
- **45 ADA (format)** — cek format/struktur tanpa jaringan.
- **189 TIDAK ADA (manual)** — butuh pasangan/konteks/endpoint; webhook tidak ditrigger.
- **55 TIDAK PERLU** — publik by design, identifier, hash, generik.
- **0 TIDAK ADA** — semua pola sudah diklasifikasi.
