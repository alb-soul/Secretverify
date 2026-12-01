# Pemetaan pola secrethunter2 v2.5.0 → validator secretverify

Dibuat otomatis dari `patterns.go`, `patterns_extra.go`, `patterns_2026b.go` (483 pola) dan registry `SV_SPECS` di `secretverify`.

- **ADA** — validator live read-only (batch mode).
- **ADA (format)** — cek format/struktur, tanpa request jaringan.
- **TIDAK ADA (manual)** — butuh pasangan/konteks/endpoint; sengaja tidak diotomatiskan.
- **TIDAK PERLU** — publik by design, identifier, hash, atau pola generik.
- **TIDAK ADA** — belum ada validator (kandidat kontribusi berikutnya).

| # | Pola secrethunter2 | Severity | Status | Validator / catatan |
|---:|---|---|---|---|
| 1 | 1Password Service Account Token (ops_) | Critical | TIDAK ADA (manual) | 1Password — butuh Connect host |
| 2 | AWS Access Key ID | Critical | TIDAK ADA (manual) | AWS — butuh Access Key ID + Secret (pasangan) |
| 3 | AWS STS / Assumed Role Token | Critical | TIDAK ADA (manual) | AWS — butuh Access Key ID + Secret (pasangan) |
| 4 | AWS Secret Access Key | Critical | TIDAK ADA (manual) | AWS — butuh Access Key ID + Secret (pasangan) |
| 5 | AWS Secret Access Key (secretAccessKey) | Critical | TIDAK ADA (manual) | AWS — butuh Access Key ID + Secret (pasangan) |
| 6 | Adyen API Key (AQE…) | Critical | ADA | Adyen (GET https://management-live.adyen.com/v3/companies) |
| 7 | Algolia Admin API Key (context) | Critical | TIDAK ADA (manual) | Algolia — butuh Application ID pasangan |
| 8 | Anthropic API Key | Critical | ADA | Anthropic (GET https://api.anthropic.com/v1/models) |
| 9 | Anthropic Admin Key (sk-ant-admin01-) | Critical | ADA | Anthropic Admin (GET https://api.anthropic.com/v1/organizations/users) |
| 10 | Anthropic OAuth Token (sk-ant-oat01-/ort01-) | Critical | ADA | Anthropic OAuth (GET https://api.anthropic.com/v1/models) |
| 11 | Auth0 Client Secret | Critical | TIDAK ADA (manual) | Context (manual) — butuh domain/endpoint + pasangan (project id, instance URL, subscribe key) |
| 12 | Azure AD Client Secret (Q~) | Critical | ADA (format) | Azure AD |
| 13 | Azure Client Secret | Critical | TIDAK ADA (manual) | Azure — butuh tenant/account/endpoint; webhook jangan ditrigger |
| 14 | Azure Connection String | Critical | TIDAK ADA (manual) | Azure — butuh tenant/account/endpoint; webhook jangan ditrigger |
| 15 | Azure Cosmos DB Connection String | Critical | TIDAK ADA (manual) | Azure — butuh tenant/account/endpoint; webhook jangan ditrigger |
| 16 | Azure DevOps PAT (context) | Critical | TIDAK ADA (manual) | Azure — butuh tenant/account/endpoint; webhook jangan ditrigger |
| 17 | Azure OpenAI Key (context) | Critical | TIDAK ADA (manual) | Azure — butuh tenant/account/endpoint; webhook jangan ditrigger |
| 18 | Azure Service Bus / Event Hub Connection String | Critical | TIDAK ADA (manual) | Azure — butuh tenant/account/endpoint; webhook jangan ditrigger |
| 19 | Azure Storage Account Key | Critical | TIDAK ADA (manual) | Azure — butuh tenant/account/endpoint; webhook jangan ditrigger |
| 20 | Checkout.com Secret Key (sk_sbox_/sk_live_) | Critical | ADA | Checkout.com (GET https://api.checkout.com/events) |
| 21 | Clerk Secret Key (sk_live_) | Critical | ADA | Clerk (GET https://api.clerk.com/v1/users) |
| 22 | ClickHouse / Trino URI with credentials | Critical | TIDAK ADA (manual) | Database/Broker URI — koneksi ke host target = manual (tidak dilakukan batch) |
| 23 | Cloudflare API Token | Critical | ADA | Cloudflare (GET https://api.cloudflare.com/client/v4/user/tokens/verify) |
| 24 | Cloudflare API Token (cfut_/cfat_/cfk_) | Critical | ADA | Cloudflare (GET https://api.cloudflare.com/client/v4/user/tokens/verify) |
| 25 | Cloudflare Global API Key | Critical | TIDAK ADA (manual) | Cloudflare — butuh email akun Cloudflare |
| 26 | Culqi Secret Key (context) | Critical | TIDAK ADA (manual) | Payment (context) — butuh merchant/endpoint/pasangan |
| 27 | DOKU Secret Key (context) | Critical | TIDAK ADA (manual) | Payment (context) — butuh merchant/endpoint/pasangan |
| 28 | DSA Private Key | Critical | ADA (format) | Private Key |
| 29 | Databricks Personal Access Token (dapi) | Critical | TIDAK ADA (manual) | Databricks — butuh workspace URL |
| 30 | DigitalOcean OAuth Token | Critical | ADA | DigitalOcean (GET https://api.digitalocean.com/v2/account) |
| 31 | DigitalOcean Personal Access Token | Critical | ADA | DigitalOcean (GET https://api.digitalocean.com/v2/account) |
| 32 | Directory URI with credentials (LDAP/LDAPS/IMAP) | Critical | TIDAK ADA (manual) | Database/Broker URI — koneksi ke host target = manual (tidak dilakukan batch) |
| 33 | Discord Bot Token | Critical | ADA | Discord (GET https://discord.com/api/v10/users/@me) |
| 34 | EC Private Key | Critical | ADA (format) | Private Key |
| 35 | Encrypted Private Key | Critical | ADA (format) | Private Key |
| 36 | Facebook App Secret | Critical | TIDAK ADA (manual) | Facebook — butuh app id |
| 37 | Flutterwave Secret Key (FLWSECK...) | Critical | ADA | Flutterwave (GET https://api.flutterwave.com/v3/subaccounts) |
| 38 | Fly.io Token (fm2_) | Critical | ADA | Fly.io (GET https://api.machines.dev/v1/apps) |
| 39 | GitHub Client Secret | Critical | TIDAK ADA (manual) | GitHub — refresh token butuh client id/secret; client secret butuh app |
| 40 | GitHub Fine-grained PAT | Critical | ADA | GitHub (GET https://api.github.com/user) |
| 41 | GitHub OAuth Access Token (gho_) | Critical | ADA | GitHub (GET https://api.github.com/user) |
| 42 | GitHub Personal Access Token (ghp_) | Critical | ADA | GitHub (GET https://api.github.com/user) |
| 43 | GitLab Personal Access Token | Critical | ADA | GitLab (GET https://gitlab.com/api/v4/user) |
| 44 | Google Cloud Private Key ID | Critical | TIDAK PERLU | publik/identifier/generik |
| 45 | Google Cloud Service Account JSON (with private key) | Critical | ADA (format) | GCP SA JSON |
| 46 | Google OAuth Access Token | Critical | ADA | Google OAuth (GET https://www.googleapis.com/oauth2/v3/tokeninfo) |
| 47 | Google OAuth Client Secret (GOCSPX-) | Critical | TIDAK ADA (manual) | Google OAuth — butuh Client ID pasangan |
| 48 | Heroku API Key v2 (HRKU-) | Critical | ADA | Heroku (GET https://api.heroku.com/account) |
| 49 | JDBC URL with password | Critical | TIDAK ADA (manual) | Database/Broker URI — koneksi ke host target = manual (tidak dilakukan batch) |
| 50 | JFrog Access Token (AKCp) | Critical | TIDAK ADA (manual) | JFrog — butuh base URL |
| 51 | Kubernetes kubeconfig client-key-data (base64 key) | Critical | TIDAK PERLU | publik/identifier/generik |
| 52 | MSSQL / SQL Server connection string | Critical | TIDAK ADA (manual) | Database/Broker URI — koneksi ke host target = manual (tidak dilakukan batch) |
| 53 | Mapbox Secret Token | Critical | ADA | Mapbox (GET https://api.mapbox.com/geocoding/v5/mapbox.places/test.json) |
| 54 | Midtrans Server Key | Critical | TIDAK ADA (manual) | Payment (context) — butuh merchant/endpoint/pasangan |
| 55 | MinIO Secret Key | Critical | TIDAK ADA (manual) | Context (manual) — butuh domain/endpoint + pasangan (project id, instance URL, subscribe key) |
| 56 | Mollie API Key (live_/test_, context) | Critical | ADA | Mollie (GET https://api.mollie.com/v2/organizations/me) |
| 57 | MongoDB URI | Critical | TIDAK ADA (manual) | Database/Broker URI — koneksi ke host target = manual (tidak dilakukan batch) |
| 58 | MySQL URI | Critical | TIDAK ADA (manual) | Database/Broker URI — koneksi ke host target = manual (tidak dilakukan batch) |
| 59 | Nicepay / Faspay Credentials (context) | Critical | TIDAK ADA (manual) | Payment (context) — butuh merchant/endpoint/pasangan |
| 60 | Okta API Token | Critical | TIDAK ADA (manual) | Okta — butuh domain Okta |
| 61 | Omise Secret Key | Critical | ADA | Omise (GET https://api.omise.co/account) |
| 62 | OpenAI API Key (legacy) | Critical | ADA | OpenAI (GET https://api.openai.com/v1/models) |
| 63 | OpenAI API Key (project) | Critical | ADA | OpenAI (GET https://api.openai.com/v1/models) |
| 64 | OpenAI Admin Key (sk-admin-) | Critical | ADA | OpenAI Admin (GET https://api.openai.com/v1/organization/projects) |
| 65 | OpenAI Service Account Key | Critical | ADA | OpenAI (GET https://api.openai.com/v1/models) |
| 66 | OpenSSH Private Key | Critical | ADA (format) | Private Key |
| 67 | PGP Private Key Block | Critical | ADA (format) | Private Key |
| 68 | PKCS8 Private Key | Critical | ADA (format) | Private Key |
| 69 | Pagar.me Secret Key (context) | Critical | ADA | Pagar.me (GET https://api.pagar.me/core/v5/customers) |
| 70 | PayMongo Secret Key (context) | Critical | TIDAK ADA (manual) | Payment (context) — butuh merchant/endpoint/pasangan |
| 71 | PayPal / Braintree Access Token | Critical | ADA | PayPal (GET https://api-m.paypal.com/v1/identity/oauth2/userinfo) |
| 72 | PlanetScale DB Password (pscale_pw_) | Critical | TIDAK ADA (manual) | PlanetScale — butuh org/token id atau host DB |
| 73 | PlanetScale Service Token (pscale_tkn_) | Critical | TIDAK ADA (manual) | PlanetScale — butuh org/token id atau host DB |
| 74 | PostgreSQL URI | Critical | TIDAK ADA (manual) | Database/Broker URI — koneksi ke host target = manual (tidak dilakukan batch) |
| 75 | PuTTY Private Key (PPK) | Critical | ADA (format) | Private Key |
| 76 | PubNub Secret Key | Critical | TIDAK ADA (manual) | Context (manual) — butuh domain/endpoint + pasangan (project id, instance URL, subscribe key) |
| 77 | PubNub Secret Key (sec-c-) | Critical | TIDAK ADA (manual) | Context (manual) — butuh domain/endpoint + pasangan (project id, instance URL, subscribe key) |
| 78 | Pulumi Access Token (pul-) | Critical | ADA | Pulumi (GET https://api.pulumi.com/api/user) |
| 79 | RSA Private Key | Critical | ADA (format) | Private Key |
| 80 | Razorpay Live Key | Critical | TIDAK ADA (manual) | Razorpay — key id butuh key secret pasangan |
| 81 | Redis URI with password | Critical | TIDAK ADA (manual) | Database/Broker URI — koneksi ke host target = manual (tidak dilakukan batch) |
| 82 | SMTP / SMTPS URI | Critical | TIDAK ADA (manual) | Database/Broker URI — koneksi ke host target = manual (tidak dilakukan batch) |
| 83 | Salesforce Access Token | Critical | TIDAK ADA (manual) | Context (manual) — butuh domain/endpoint + pasangan (project id, instance URL, subscribe key) |
| 84 | Shopify Admin API Access Token | Critical | TIDAK ADA (manual) | Shopify — butuh store domain / signature |
| 85 | Slack App-level Token (xapp-) | Critical | TIDAK ADA (manual) | Slack — webhook jangan ditrigger; xapp butuh method khusus |
| 86 | Slack Bot Token (xoxb-) | Critical | ADA | Slack (POST https://slack.com/api/auth.test) |
| 87 | Slack User Token (xoxp-) | Critical | ADA | Slack (POST https://slack.com/api/auth.test) |
| 88 | Square Access Token | Critical | ADA | Square (GET https://connect.squareup.com/v2/locations) |
| 89 | Stripe Live Secret Key | Critical | ADA | Stripe (GET https://api.stripe.com/v1/account) |
| 90 | Stytch Live Secret (secret-live-) | Critical | TIDAK ADA (manual) | Context (manual) — butuh domain/endpoint + pasangan (project id, instance URL, subscribe key) |
| 91 | Supabase Secret Key (sb_secret_) | Critical | ADA | Supabase (GET https://supabase.invalid/rest/v1/) |
| 92 | Supabase Service Role Key | Critical | ADA | Supabase (GET https://supabase.invalid/rest/v1/) |
| 93 | Terraform Cloud / HCP Token (atlasv1) | Critical | ADA | HCP Terraform (GET https://app.terraform.io/api/v2/account/details) |
| 94 | Toss Payments Secret Key | Critical | ADA | Toss Payments (GET https://api.tosspayments.com/v1/payments) |
| 95 | Twilio Auth Token | Critical | TIDAK ADA (manual) | Twilio — butuh Account SID pasangan |
| 96 | Vault Service Token (hvs.) | Critical | TIDAK ADA (manual) | Vault — butuh VAULT_ADDR |
| 97 | Wompi Private Key | Critical | TIDAK ADA (manual) | Payment (context) — butuh merchant/endpoint/pasangan |
| 98 | Xendit Secret API Key | Critical | ADA | Xendit (GET https://api.xendit.co/balance) |
| 99 | age Secret Key (AGE-SECRET-KEY-1) | Critical | ADA (format) | age |
| 100 | .netrc credentials (machine login password) | High | TIDAK ADA (manual) | Generic credentials — butuh target/login endpoint — generik |
| 101 | AWS Cognito Identity Pool ID (context) | High | TIDAK PERLU | publik/identifier/generik |
| 102 | AWS Session Token (IQoJ) | High | TIDAK ADA (manual) | AWS — butuh Access Key ID + Secret (pasangan) |
| 103 | Ably / LiveKit API Secret (context) | High | TIDAK ADA (manual) | Realtime/Voice — butuh app id/endpoint |
| 104 | Agora App Certificate (context) | High | TIDAK ADA (manual) | Realtime/Voice — butuh app id/endpoint |
| 105 | Airtable Personal Access Token | High | ADA | Airtable (GET https://api.airtable.com/v0/meta/whoami) |
| 106 | Algolia API Key | High | TIDAK ADA (manual) | Algolia — butuh Application ID pasangan |
| 107 | Alibaba Cloud AccessKey ID (LTAI) | High | TIDAK ADA (manual) | Cloud (manual) — butuh secret/pasangan atau signature |
| 108 | Amazon MWS Auth Token | High | TIDAK ADA (manual) | Cloud (manual) — butuh secret/pasangan atau signature |
| 109 | Amplitude Secret Key (Export/REST, context) | High | TIDAK ADA (manual) | Analytics — butuh api key/project pasangan |
| 110 | Ansible Vault Encrypted Blob | High | ADA (format) | Ansible Vault |
| 111 | Asana PAT (context) | High | ADA | Asana (GET https://app.asana.com/api/1.0/users/me) |
| 112 | Asana Personal Access Token | High | ADA | Asana (GET https://app.asana.com/api/1.0/users/me) |
| 113 | AssemblyAI API Key (context) | High | ADA | AssemblyAI (GET https://api.assemblyai.com/v2/transcript) |
| 114 | Atlassian API Token (ATATT3) | High | TIDAK ADA (manual) | Atlassian — butuh site + email |
| 115 | Atlassian Scoped Access Token (ATCTT3) | High | TIDAK ADA (manual) | Atlassian — butuh site + email |
| 116 | Authorization: Basic header | High | TIDAK ADA (manual) | Generic credentials — butuh target/login endpoint — generik |
| 117 | Azure Logic App / Power Automate Webhook (sig) | High | TIDAK ADA (manual) | Azure — butuh tenant/account/endpoint; webhook jangan ditrigger |
| 118 | Azure SAS Token | High | TIDAK ADA (manual) | Azure — butuh tenant/account/endpoint; webhook jangan ditrigger |
| 119 | Backblaze B2 Application Key (context) | High | TIDAK ADA (manual) | Backblaze — butuh key ID pasangan |
| 120 | Basic Auth Token in code | High | TIDAK ADA (manual) | Generic credentials — butuh target/login endpoint — generik |
| 121 | BigCommerce / Magento / Wix API Credentials (context) | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 122 | Binance API Key (context) | High | TIDAK ADA (manual) | Crypto Exchange — butuh secret + signature |
| 123 | Bitbucket App Password (ATBB) | High | TIDAK ADA (manual) | Bitbucket — butuh username |
| 124 | Block comment credentials (user:pass) | High | TIDAK ADA (manual) | Generic credentials — butuh target/login endpoint — generik |
| 125 | Brevo API Key (xkeysib-) | High | ADA | Brevo (GET https://api.brevo.com/v3/account) |
| 126 | Brevo SMTP Key (xsmtpsib-) | High | TIDAK ADA (manual) | Email API — butuh pasangan/konteks |
| 127 | Buildkite API Token | High | ADA | Buildkite (GET https://api.buildkite.com/v2/user) |
| 128 | Buildkite User Access Token (bkua_) | High | ADA | Buildkite (GET https://api.buildkite.com/v2/user) |
| 129 | BunnyCDN / Bunny Storage API Key (context) | High | ADA | BunnyCDN (GET https://api.bunny.net/user) |
| 130 | Cal.com API Key (cal_live/cal_test) | High | ADA | Cal.com (GET https://api.cal.com/v1/me) |
| 131 | Canva / Miro / Box / Vimeo Client Secret (context) | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 132 | Cerebras API Key (csk-) | High | ADA | Cerebras (GET https://api.cerebras.ai/v1/models) |
| 133 | CircleCI Personal API Token | High | ADA | CircleCI (GET https://circleci.com/api/v2/me) |
| 134 | CircleCI Personal API Token (CCIPAT_) | High | ADA | CircleCI (GET https://circleci.com/api/v2/me) |
| 135 | ClickUp Personal Token (pk_<id>_) | High | ADA | ClickUp (GET https://api.clickup.com/api/v2/user) |
| 136 | Cloudflare Turnstile Secret Key (0x4AAAA, long) | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 137 | Cloudinary URL | High | TIDAK ADA (manual) | Database/Broker URI — koneksi ke host target = manual (tidak dilakukan batch) |
| 138 | Coinbase API Key (context) | High | ADA | Coinbase (GET https://api.coinbase.com/v2/user) |
| 139 | Contentful Access Token | High | ADA | Contentful (GET https://api.contentful.com/spaces) |
| 140 | Contentful Personal Access Token (CFPAT-) | High | ADA | Contentful (GET https://api.contentful.com/spaces) |
| 141 | DataDog API Key | High | ADA | DataDog (GET https://api.datadoghq.com/api/v1/validate) |
| 142 | DataDog Application Key (context) | High | TIDAK ADA (manual) | DataDog — butuh API key pasangan |
| 143 | DeepL API Key (context) | High | ADA | DeepL (GET https://api.deepl.com/v2/usage) |
| 144 | DeepL API Key (free :fx) | High | ADA | DeepL (GET https://api.deepl.com/v2/usage) |
| 145 | Deepgram API Key (context) | High | ADA | Deepgram (GET https://api.deepgram.com/v1/projects) |
| 146 | DeviantArt Client Secret | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 147 | DigitalOcean Functions Token (dof_v1_) | High | ADA | DigitalOcean (GET https://api.digitalocean.com/v2/account) |
| 148 | DigitalOcean Refresh Token | High | TIDAK ADA (manual) | DigitalOcean — butuh client id/secret atau secret key pasangan |
| 149 | DigitalOcean Spaces Access Key (DO00) | High | TIDAK ADA (manual) | DigitalOcean — butuh client id/secret atau secret key pasangan |
| 150 | Discord Client Secret | High | TIDAK ADA (manual) | Discord — butuh client id |
| 151 | Discord Webhook URL | High | ADA | Discord Webhook (GET {KEY}) |
| 152 | Docker Hub Organization Access Token (dckr_oat_) | High | TIDAK ADA (manual) | Docker — butuh username/registry |
| 153 | Docker Hub Personal Access Token (dckr_pat_) | High | TIDAK ADA (manual) | Docker — butuh username/registry |
| 154 | Docker config.json auth (base64) | High | TIDAK ADA (manual) | Docker — butuh username/registry |
| 155 | Doppler Token (dp.xx.) | High | ADA | Doppler (GET https://api.doppler.com/v3/me) |
| 156 | Dropbox App Key/Secret (context) | High | TIDAK ADA (manual) | OAuth (manual) — butuh client id/secret atau app context |
| 157 | Dropbox Long-lived Token | High | ADA | Dropbox (POST https://api.dropboxapi.com/2/users/get_current_account) |
| 158 | Dropbox Short-Lived Access Token (sl.) | High | ADA | Dropbox (POST https://api.dropboxapi.com/2/users/get_current_account) |
| 159 | Dynatrace Token | High | TIDAK ADA (manual) | Observability — butuh environment/base URL |
| 160 | Elastic Cloud API Key (context) | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 161 | ElevenLabs API Key (context) | High | ADA | ElevenLabs (GET https://api.elevenlabs.io/v1/user) |
| 162 | Encryption Key in code | High | TIDAK PERLU | publik/identifier/generik |
| 163 | Facebook / Meta Access Token | High | ADA | Meta Graph (GET https://graph.facebook.com/v22.0/me) |
| 164 | Fal.ai API Key (key_id:sk_live_...) | High | ADA (format) | Fal.ai |
| 165 | Fastly API Token (context) | High | ADA | Fastly (GET https://api.fastly.com/current_user) |
| 166 | Figma Access Token (figd_/figu_/figr_) | High | ADA | Figma (GET https://api.figma.com/v1/me) |
| 167 | Firebase Cloud Messaging (FCM) Server Key | High | ADA (format) | FCM |
| 168 | Fireworks AI Key (fw_) | High | ADA | Fireworks (GET https://api.fireworks.ai/inference/v1/models) |
| 169 | Fly.io Legacy Token (fo1_) | High | ADA | Fly.io (GET https://api.machines.dev/v1/apps) |
| 170 | Freeform credentials near keyword (user:pass) | High | TIDAK ADA (manual) | Generic credentials — butuh target/login endpoint — generik |
| 171 | FreshDesk API Key | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 172 | FusionAuth / Descope API Key (context) | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 173 | Ghost Admin API Key (id:secret) | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 174 | GitHub App Refresh Token (ghr_) | High | TIDAK ADA (manual) | GitHub — refresh token butuh client id/secret; client secret butuh app |
| 175 | GitHub App Server-to-Server Token (ghs_) | High | ADA | GitHub (GET https://api.github.com/user) |
| 176 | GitHub App User-to-Server Token (ghu_) | High | ADA | GitHub (GET https://api.github.com/user) |
| 177 | GitLab Agent Token (glagent-) | High | TIDAK ADA (manual) | GitLab — butuh konteks; glptt jangan ditrigger |
| 178 | GitLab CI/CD Job Token | High | TIDAK ADA (manual) | GitLab — butuh konteks; glptt jangan ditrigger |
| 179 | GitLab Deploy Token | High | TIDAK ADA (manual) | GitLab — butuh konteks; glptt jangan ditrigger |
| 180 | GitLab OAuth App Secret (gloas-) | High | TIDAK ADA (manual) | GitLab — butuh konteks; glptt jangan ditrigger |
| 181 | GitLab Runner Authentication Token (glrt-) | High | ADA | GitLab Runner (POST https://gitlab.com/api/v4/runners/verify) |
| 182 | GitLab Runner Registration Token | High | TIDAK ADA (manual) | GitLab — butuh konteks; glptt jangan ditrigger |
| 183 | Gitea / Forgejo Access Token (context) | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 184 | Google API Key | High | ADA | Google API Key (GET https://maps.googleapis.com/maps/api/geocode/json) |
| 185 | Google Chat Webhook | High | TIDAK ADA (manual) | Webhook — jangan trigger — format/manual saja |
| 186 | Google OAuth Refresh Token (1//0...) | High | TIDAK ADA (manual) | OAuth (manual) — butuh client id/secret atau app context |
| 187 | Grafana API Key | High | TIDAK ADA (manual) | Grafana — butuh URL/region stack |
| 188 | Grafana Cloud Access Policy Token (glc_) | High | TIDAK ADA (manual) | Grafana — butuh URL/region stack |
| 189 | Groq API Key (gsk_) | High | ADA | Groq (GET https://api.groq.com/openai/v1/models) |
| 190 | HTML comment credentials (user:pass) | High | TIDAK ADA (manual) | Generic credentials — butuh target/login endpoint — generik |
| 191 | Hardcoded password input value | High | TIDAK ADA (manual) | Generic credentials — butuh target/login endpoint — generik |
| 192 | Hardcoded password input value (value before type) | High | TIDAK ADA (manual) | Generic credentials — butuh target/login endpoint — generik |
| 193 | Heroku API Key | High | ADA | Heroku (GET https://api.heroku.com/account) |
| 194 | Hetzner Cloud API Token (64, context) | High | ADA | Hetzner (GET https://api.hetzner.cloud/v1/servers) |
| 195 | HubSpot API Key (hapikey) | High | ADA | HubSpot Legacy (GET https://api.hubapi.com/contacts/v1/lists/all/contacts/all) |
| 196 | HubSpot Private App Token | High | ADA | HubSpot (GET https://api.hubapi.com/crm/v3/objects/contacts) |
| 197 | Hugging Face Access Token | High | ADA | Hugging Face (GET https://huggingface.co/api/whoami-v2) |
| 198 | Hugging Face Org Token (api_org_) | High | ADA | Hugging Face (GET https://huggingface.co/api/whoami-v2) |
| 199 | IFTTT Webhook Key | High | TIDAK ADA (manual) | Webhook — jangan trigger — format/manual saja |
| 200 | Infura Project ID / Secret | High | ADA | Infura (POST https://mainnet.infura.io/v3/{KEY}) |
| 201 | Instagram Graph API Token (EAAJj...) | High | ADA | Meta Graph (GET https://graph.facebook.com/v22.0/me) |
| 202 | Intercom Access Token | High | ADA | Intercom (GET https://api.intercom.io/me) |
| 203 | Iterable API Key | High | ADA | Iterable (GET https://api.iterable.com/api/lists) |
| 204 | JS/line comment credentials (user:pass) | High | TIDAK ADA (manual) | Generic credentials — butuh target/login endpoint — generik |
| 205 | Jenkins API Token (context) | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 206 | Jina AI API Key (jina_) | High | ADA | Jina (GET https://api.jina.ai/v1/models) |
| 207 | JumpCloud API Key | High | ADA | JumpCloud (GET https://console.jumpcloud.com/api/systemusers) |
| 208 | Kafka SASL JAAS password | High | TIDAK ADA (manual) | Database/Broker URI — koneksi ke host target = manual (tidak dilakukan batch) |
| 209 | Keen.io API Key | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 210 | Keygen API Token | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 211 | Kinde / Stytch Client Secret (context) | High | TIDAK ADA (manual) | Context (manual) — butuh domain/endpoint + pasangan (project id, instance URL, subscribe key) |
| 212 | Klarna API Credentials (context) | High | TIDAK ADA (manual) | Payment (context) — butuh merchant/endpoint/pasangan |
| 213 | Klaviyo Private Key (context) | High | ADA | Klaviyo (GET https://a.klaviyo.com/api/accounts/) |
| 214 | Kraken API Key (context) | High | TIDAK ADA (manual) | Crypto Exchange — butuh secret + signature |
| 215 | LangSmith API Key (lsv2_) | High | ADA | LangSmith (GET https://api.smith.langchain.com/api/v1/sessions) |
| 216 | Langfuse Secret Key | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 217 | LaunchDarkly SDK/Mobile/API Key (sdk-/mob-/api-) | High | TIDAK ADA (manual) | LaunchDarkly — SDK/mobile key publik; API token butuh endpoint |
| 218 | Linear API Key | High | ADA | Linear (POST https://api.linear.app/graphql) |
| 219 | Linode Personal Access Token (context) | High | ADA | Linode (GET https://api.linode.com/v4/account) |
| 220 | LlamaCloud / LlamaIndex Key (llx-) | High | ADA (format) | LlamaCloud |
| 221 | Mailchimp API Key | High | ADA | Mailchimp (GET https://us1.api.mailchimp.com/3.0/) |
| 222 | MailerSend API Token (mlsn.) | High | ADA | MailerSend (GET https://api.mailersend.com/v1/domains) |
| 223 | Mailgun Private API Key | High | ADA | Mailgun (GET https://api.mailgun.net/v3/domains) |
| 224 | Mailjet API Key/Secret (context) | High | TIDAK ADA (manual) | Email API — butuh pasangan/konteks |
| 225 | Meilisearch Master Key (context) | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 226 | MessageBird Access Key (live_/test_, context) | High | ADA | MessageBird (GET https://rest.messagebird.com/balance) |
| 227 | Messaging URI with credentials (AMQP/NATS/MQTT/Kafka) | High | TIDAK ADA (manual) | Database/Broker URI — koneksi ke host target = manual (tidak dilakukan batch) |
| 228 | Microsoft Teams Webhook | High | TIDAK ADA (manual) | Webhook — jangan trigger — format/manual saja |
| 229 | MinIO Access Key (context) | High | TIDAK ADA (manual) | Context (manual) — butuh domain/endpoint + pasangan (project id, instance URL, subscribe key) |
| 230 | Monday.com API Token (context) | High | ADA | Monday.com (POST https://api.monday.com/v2) |
| 231 | Moralis Web3 API Key (context) | High | ADA | Moralis (GET https://deep-index.moralis.io/api/v2/0xd8dA6BF26964aF9D7eEd9e03E5415D9dA6a1d20b/balance) |
| 232 | Mux Token ID (context) | High | ADA (format) | Mux |
| 233 | Mux Token Secret (context) | High | ADA (format) | Mux |
| 234 | NPM Access Token | High | ADA | NPM (GET https://registry.npmjs.org/-/npm/v1/user) |
| 235 | NPM Auth Token (_authToken) | High | ADA | NPM (GET https://registry.npmjs.org/-/npm/v1/user) |
| 236 | NVIDIA NIM API Key (nvapi-) | High | ADA | NVIDIA NIM (GET https://integrate.api.nvidia.com/v1/models) |
| 237 | Neon API Key (context) | High | ADA | Neon (GET https://console.neon.tech/api/v2/users/me) |
| 238 | Netlify Access Token (context) | High | ADA | Netlify (GET https://api.netlify.com/api/v1/user) |
| 239 | Netlify Personal Access Token (nfp_) | High | ADA | Netlify (GET https://api.netlify.com/api/v1/user) |
| 240 | New Relic Ingest / Insert Key (context) | High | ADA (format) | New Relic Insert |
| 241 | New Relic Insert Key (NRII-) | High | ADA (format) | New Relic Insert |
| 242 | New Relic License Key (context) | High | ADA (format) | New Relic Insert |
| 243 | New Relic User API Key (NRAK-) | High | ADA | New Relic (POST https://api.newrelic.com/v2/users.json) |
| 244 | Notion Integration Token | High | ADA | Notion (GET https://api.notion.com/v1/users/me) |
| 245 | Notion Internal Integration Token (ntn_) | High | ADA | Notion (GET https://api.notion.com/v1/users/me) |
| 246 | NuGet API Key (oy2) | High | ADA (format) | NuGet |
| 247 | OVH API Key (context) | High | TIDAK ADA (manual) | Cloud (manual) — butuh secret/pasangan atau signature |
| 248 | OneSignal REST API Key (context) | High | ADA | OneSignal (GET https://api.onesignal.com/apps) |
| 249 | OpenRouter API Key (sk-or-v1-) | High | ADA | OpenRouter (GET https://openrouter.ai/api/v1/key) |
| 250 | OpsGenie API Key | High | ADA | OpsGenie (GET https://api.opsgenie.com/v2/account) |
| 251 | Oracle JDBC Thin URL | High | TIDAK ADA (manual) | Database/Broker URI — koneksi ke host target = manual (tidak dilakukan batch) |
| 252 | Ory API Key (ory_pat_/ory_apikey_/ory_wak_) | High | TIDAK ADA (manual) | Ory — butuh project slug/endpoint |
| 253 | Paddle API Key (context) | High | ADA (format) | Paddle |
| 254 | PagerDuty API Token | High | ADA | PagerDuty (GET https://api.pagerduty.com/users) |
| 255 | PayPal OAuth Access Token (A21AA) | High | ADA | PayPal (GET https://api-m.paypal.com/v1/identity/oauth2/userinfo) |
| 256 | PayU Merchant Key/Salt (context) | High | TIDAK ADA (manual) | Payment (context) — butuh merchant/endpoint/pasangan |
| 257 | Paystack Secret Key (context) | High | ADA | Paystack (GET https://api.paystack.co/balance) |
| 258 | Perplexity API Key (pplx-) | High | ADA (format) | Perplexity |
| 259 | Pinecone API Key (pcsk_) | High | ADA | Pinecone (GET https://api.pinecone.io/indexes) |
| 260 | Plaid Access Token | High | ADA (format) | Plaid |
| 261 | Plaid Secret (context) | High | TIDAK ADA (manual) | Plaid — butuh client id + access token |
| 262 | PlanetScale OAuth Token (pscale_oauth_) | High | TIDAK ADA (manual) | PlanetScale — butuh org/token id atau host DB |
| 263 | PostHog Personal API Key (phx_) | High | ADA | PostHog (GET https://us.posthog.com/api/users/@me/) |
| 264 | Postman API Key (PMAK-) | High | ADA | Postman (GET https://api.getpostman.com/me) |
| 265 | Postmark Server Token (context) | High | ADA | Postmark (GET https://api.postmarkapp.com/server) |
| 266 | Prefect API Key (pnu_) | High | ADA | Prefect (GET https://api.prefect.cloud/api/me) |
| 267 | Pusher Key/Secret (context) | High | TIDAK ADA (manual) | Realtime/Voice — butuh app id/endpoint |
| 268 | PyPI Upload Token (pypi-) | High | ADA (format) | PyPI |
| 269 | Qdrant API Key (context) | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 270 | QuickNode / Helius RPC Key (context) | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 271 | Railway API Token (context) | High | ADA | Railway (POST https://backboard.railway.app/graphql/v2) |
| 272 | Render API Key (rnd_) | High | ADA | Render (GET https://api.render.com/v1/owners) |
| 273 | Replicate API Token | High | ADA | Replicate (GET https://api.replicate.com/v1/account) |
| 274 | Resend API Key (re_) | High | ADA | Resend (GET https://api.resend.com/domains) |
| 275 | RubyGems API Key (rubygems_) | High | ADA | RubyGems (GET https://rubygems.org/api/v1/profile.json) |
| 276 | RunPod API Key (rpa_) | High | ADA | RunPod (POST https://api.runpod.io/graphql) |
| 277 | Sanity API Token (context) | High | ADA | Sanity (GET https://api.sanity.io/v1/projects) |
| 278 | Scaleway Access Key (SCW) | High | TIDAK ADA (manual) | Cloud (manual) — butuh secret/pasangan atau signature |
| 279 | Scaleway Secret Key (context) | High | TIDAK ADA (manual) | Cloud (manual) — butuh secret/pasangan atau signature |
| 280 | Segment Write Key (context) | High | TIDAK PERLU | publik/identifier/generik |
| 281 | SendGrid API Key | High | ADA | SendGrid (GET https://api.sendgrid.com/v3/user/profile) |
| 282 | Sentry Auth Token (sntrys_/sntryu_) | High | ADA | Sentry (GET https://sentry.io/api/0/projects/) |
| 283 | ServiceNow Credentials (context) | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 284 | Shippo API Key | High | ADA | Shippo (GET https://api.goshippo.com/carrier_accounts/) |
| 285 | Shodan API Key | High | ADA | Shodan (GET https://api.shodan.io/api-info) |
| 286 | Shopify Custom App Token | High | TIDAK ADA (manual) | Shopify — butuh store domain / signature |
| 287 | Shopify Partner API Token | High | TIDAK ADA (manual) | Shopify — butuh store domain / signature |
| 288 | Shopify Shared Secret | High | TIDAK ADA (manual) | Shopify — butuh store domain / signature |
| 289 | Slack App Token (xoxa-) | High | TIDAK ADA (manual) | Slack — webhook jangan ditrigger; xapp butuh method khusus |
| 290 | Slack OAuth v2 Token (xoxe-) | High | ADA | Slack (POST https://slack.com/api/auth.test) |
| 291 | Slack Signing Secret (context) | High | TIDAK ADA (manual) | Slack — webhook jangan ditrigger; xapp butuh method khusus |
| 292 | Slack Webhook URL | High | TIDAK ADA (manual) | Slack — webhook jangan ditrigger; xapp butuh method khusus |
| 293 | Slack Workflow / Trigger Webhook | High | TIDAK ADA (manual) | Slack — webhook jangan ditrigger; xapp butuh method khusus |
| 294 | Snyk API Token (context) | High | ADA | Snyk (GET https://api.snyk.io/rest/self) |
| 295 | SonarCloud Token | High | ADA | SonarQube (GET https://sonarcloud.io/api/authentication/validate) |
| 296 | SonarQube Project Analysis Token | High | ADA | SonarQube (GET https://sonarcloud.io/api/authentication/validate) |
| 297 | SonarQube User Token | High | ADA | SonarQube (GET https://sonarcloud.io/api/authentication/validate) |
| 298 | SparkPost API Key (context) | High | TIDAK ADA (manual) | Email API — butuh pasangan/konteks |
| 299 | Splunk HEC Token (context) | High | TIDAK ADA (manual) | Observability — butuh environment/base URL |
| 300 | Square OAuth Client Secret (sq0csp-) | High | ADA (format) | Square OAuth |
| 301 | Stability AI Key (context) | High | ADA | Stability AI (GET https://api.stability.ai/v1/user/account) |
| 302 | Statsig Server Secret (context) | High | ADA | Statsig (GET https://statsigapi.net/console/v1/me) |
| 303 | Strapi / Prismic API Token (context) | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 304 | Stripe Restricted Key | High | ADA | Stripe (GET https://api.stripe.com/v1/account) |
| 305 | Stripe Webhook Secret | High | TIDAK ADA (manual) | Stripe — verifikasi signature, bukan HTTP call |
| 306 | Tailscale Auth/API Key (tskey-) | High | ADA | Tailscale (GET https://api.tailscale.com/api/v2/tailnet/-/devices) |
| 307 | Telegram Bot API Token | High | ADA | Telegram (GET https://api.telegram.org/bot{KEY}/getMe) |
| 308 | Telnyx API Key (context) | High | ADA | Telnyx (GET https://api.telnyx.com/v2/whoami) |
| 309 | Tencent Cloud SecretId (AKID) | High | TIDAK ADA (manual) | Cloud (manual) — butuh secret/pasangan atau signature |
| 310 | Together AI Key (context) | High | ADA | Together AI (GET https://api.together.xyz/v1/models) |
| 311 | Travis CI API Token | High | ADA | Travis CI (GET https://api.travis-ci.com/user) |
| 312 | Turso Database Token (context) | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 313 | Twitch Client Secret | High | TIDAK ADA (manual) | OAuth (manual) — butuh client id/secret atau app context |
| 314 | Twitch OAuth Token | High | ADA | Twitch (GET https://id.twitch.tv/oauth2/validate) |
| 315 | Twitter/X API Secret | High | TIDAK ADA (manual) | Twitter/X — butuh API key pasangan |
| 316 | Twitter/X Bearer Token | High | ADA | Twitter/X (GET https://api.x.com/2/users/by/username/twitter) |
| 317 | Typeform Personal Token (tfp_) | High | ADA | Typeform (GET https://api.typeform.com/me) |
| 318 | URI with embedded credentials | High | TIDAK ADA (manual) | Database/Broker URI — koneksi ke host target = manual (tidak dilakukan batch) |
| 319 | Upstash REST Token (context) | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 320 | Username + Password pair assignment | High | TIDAK ADA (manual) | Generic credentials — butuh target/login endpoint — generik |
| 321 | VS App Center / AppCenter API Token | High | ADA | App Center (GET https://api.appcenter.ms/v0.1/user) |
| 322 | Vault Batch Token (hvb.) | High | TIDAK ADA (manual) | Vault — butuh VAULT_ADDR |
| 323 | Vault Recovery Token (hvr.) | High | TIDAK ADA (manual) | Vault — butuh VAULT_ADDR |
| 324 | Vercel Access Token | High | ADA | Vercel (GET https://api.vercel.com/v2/user) |
| 325 | Vercel Access Token (vcp_) | High | ADA | Vercel (GET https://api.vercel.com/v2/user) |
| 326 | Vercel Blob Read-Write Token | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 327 | Vonage/Nexmo API Secret (context) | High | TIDAK ADA (manual) | Realtime/Voice — butuh app id/endpoint |
| 328 | Voyage AI API Key (pa-) | High | ADA | Voyage AI (GET https://api.voyageai.com/v1/models) |
| 329 | Vultr API Key (context) | High | ADA | Vultr (GET https://api.vultr.com/v2/account) |
| 330 | Wasabi Access Key (context) | High | TIDAK ADA (manual) | Cloud (manual) — butuh secret/pasangan atau signature |
| 331 | Weaviate API Key (context) | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 332 | Webflow API Token (context) | High | ADA | Webflow (GET https://api.webflow.com/v2/token/authorized_by) |
| 333 | WhatsApp Cloud API Token (EAAG) | High | ADA | Meta Graph (GET https://graph.facebook.com/v22.0/me) |
| 334 | Wompi Integrity/Events Secret | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 335 | WooCommerce API Key (ck_/cs_) | High | TIDAK ADA (manual) | WooCommerce — butuh store URL |
| 336 | WorkOS Secret Key (sk_test/sk_prod/sk_live) | High | ADA (format) | WorkOS |
| 337 | Xata API Key (xau_) | High | ADA | Xata (GET https://api.xata.io/workspaces) |
| 338 | Yandex API Key (AQVN) | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 339 | Zendesk API Token | High | TIDAK ADA (manual) | Zendesk — butuh subdomain + email |
| 340 | Zoom Client/SDK Secret (context) | High | TIDAK ADA (manual) | OAuth (manual) — butuh client id/secret atau app context |
| 341 | crates.io API Token (cio) | High | ADA | crates.io (GET https://crates.io/api/v1/tokens) |
| 342 | n8n Personal API Key (n8n_api_) | High | TIDAK ADA (manual) | Context (manual) — butuh endpoint/instance/merchant/pasangan |
| 343 | npm legacy _auth (base64 user:pass) | High | ADA | NPM legacy (GET https://registry.npmjs.org/-/whoami) |
| 344 | xAI API Key (xai-) | High | ADA | xAI (GET https://api.x.ai/v1/api-key) |
| 345 | AWS AppSync API Key (da2-) | Medium | ADA (format) | AWS AppSync |
| 346 | AWS Cognito User Pool ID (context) | Medium | TIDAK PERLU | publik/identifier/generik |
| 347 | Adafruit IO Key (aio_) | Medium | ADA (format) | Adafruit IO |
| 348 | Airtable API Key (legacy) | Medium | TIDAK ADA (manual) | Context (manual) — butuh endpoint/pasangan; Airtable legacy sudah mati |
| 349 | Alchemy API Key (context) | Medium | ADA | Alchemy (POST https://eth-mainnet.g.alchemy.com/v2/{KEY}) |
| 350 | Algolia Search-Only API Key | Medium | TIDAK PERLU | publik/identifier/generik |
| 351 | Apify API Token (apify_api_) | Medium | ADA | Apify (GET https://api.apify.com/v2/users/me) |
| 352 | Axiom.co Dataset Token (xaat-) | Medium | ADA | Axiom (GET https://api.axiom.co/v1/datasets) |
| 353 | Azure APIM Subscription Key (context) | Medium | TIDAK ADA (manual) | Azure — butuh tenant/account/endpoint; webhook jangan ditrigger |
| 354 | Bearer Token in code | Medium | TIDAK PERLU | publik/identifier/generik |
| 355 | Better Stack / Logtail Source Token (context) | Medium | ADA | Better Stack (GET https://telemetry.betterstack.com/api/v1/sources) |
| 356 | Bing Maps API Key | Medium | ADA (format) | Bing Maps |
| 357 | Bit.ly Access Token | Medium | ADA | Bitly (GET https://api-ssl.bitly.com/v4/user) |
| 358 | Braze REST API Key (context) | Medium | TIDAK ADA (manual) | Context (manual) — butuh endpoint/pasangan; Airtable legacy sudah mati |
| 359 | BrowserStack Access Key | Medium | TIDAK ADA (manual) | BrowserStack — butuh username |
| 360 | Bugsnag API Key (context) | Medium | ADA | Bugsnag (GET https://api.bugsnag.com/user/organizations) |
| 361 | ButterCMS API Key | Medium | ADA | ButterCMS (GET https://api.buttercms.com/v2/posts/) |
| 362 | Calendly API Key | Medium | ADA | Calendly (GET https://api.calendly.com/users/me) |
| 363 | Chroma / vector DB token (context) | Medium | TIDAK ADA (manual) | Context (manual) — butuh endpoint/pasangan; Airtable legacy sudah mati |
| 364 | Clerk Publishable Key (pk_live_/pk_test_) | Medium | TIDAK PERLU | publik/identifier/generik |
| 365 | Clerk Secret Key (sk_test_) | Medium | ADA | Clerk (GET https://api.clerk.com/v1/users) |
| 366 | Codecov Upload Token (context) | Medium | ADA (format) | Codecov/Cypress |
| 367 | Cohere API Key | Medium | ADA | Cohere (POST https://api.cohere.com/v1/check-api-key) |
| 368 | Cypress Record Key | Medium | ADA (format) | Codecov/Cypress |
| 369 | DeepSeek / Kimi / OpenAI-compat key (sk- context) | Medium | ADA | DeepSeek (GET https://api.deepseek.com/v1/models) |
| 370 | DefectDojo / Codecov Token (context) | Medium | TIDAK ADA (manual) | Context (manual) — butuh endpoint/pasangan; Airtable legacy sudah mati |
| 371 | Delighted API Key | Medium | ADA | Delighted (GET https://api.delighted.com/v1/people.json) |
| 372 | Deno Deploy Token (context) | Medium | ADA | Deno Deploy (GET https://api.deno.com/v1/projects) |
| 373 | Elastic Email / Customer.io Key (context) | Medium | TIDAK ADA (manual) | Context (manual) — butuh endpoint/pasangan; Airtable legacy sudah mati |
| 374 | Etherscan-family Explorer Key (context) | Medium | ADA | Etherscan (GET https://api.etherscan.io/api) |
| 375 | Firebase API Key / Config | Medium | ADA | Google API Key (GET https://maps.googleapis.com/maps/api/geocode/json) |
| 376 | Firecrawl API Key (fc-) | Medium | ADA | Firecrawl (GET https://api.firecrawl.dev/v1/team/credit-usage) |
| 377 | GitLab Pipeline Trigger Token (glptt-) | Medium | TIDAK ADA (manual) | GitLab — butuh konteks; glptt jangan ditrigger |
| 378 | Google Cloud Service Account (type field) | Medium | ADA (format) | GCP SA |
| 379 | Grafana API Key (legacy basic auth context) | Medium | TIDAK ADA (manual) | Grafana — butuh URL/region stack |
| 380 | Hasura Admin Secret (context) | Medium | TIDAK ADA (manual) | Hasura — butuh endpoint GraphQL |
| 381 | Heroku API Key (UUID, context) | Medium | ADA | Heroku (GET https://api.heroku.com/account) |
| 382 | Honeybadger API Key (hbp_) | Medium | ADA | Honeybadger (GET https://api.honeybadger.io/v1/projects) |
| 383 | Honeycomb API Key (context) | Medium | ADA | Honeycomb (GET https://api.honeycomb.io/1/auth) |
| 384 | Imgix Signing Key (context) | Medium | ADA (format) | Imgix |
| 385 | Infura Project Key (context) | Medium | ADA | Infura (POST https://mainnet.infura.io/v3/{KEY}) |
| 386 | JSON Web Token (JWT) | Medium | ADA (format) | JWT |
| 387 | Kaggle Credential (username+key json) | Medium | TIDAK ADA (manual) | Kaggle — butuh username+key pasangan |
| 388 | LinkedIn Client ID/Secret | Medium | TIDAK ADA (manual) | Context (manual) — butuh endpoint/pasangan; Airtable legacy sudah mati |
| 389 | Lokalise API Key | Medium | ADA | Lokalise (GET https://api.lokalise.com/api2/projects/) |
| 390 | Loqate API Key | Medium | ADA (format) | Loqate |
| 391 | Make / Integromat Webhook (scenario trigger) | Medium | TIDAK ADA (manual) | Webhook — jangan trigger — format/manual saja |
| 392 | Mapbox Public Token | Medium | TIDAK PERLU | publik/identifier/generik |
| 393 | Mapbox Temporary Token | Medium | TIDAK PERLU | publik/identifier/generik |
| 394 | Mercado Pago Credential (APP_USR-) | Medium | ADA | Mercado Pago (GET https://api.mercadopago.com/users/me) |
| 395 | Mistral API Key (context) | Medium | ADA | Mistral (GET https://api.mistral.ai/v1/models) |
| 396 | Mixpanel Secret (context) | Medium | TIDAK ADA (manual) | Analytics — butuh api key/project pasangan |
| 397 | Modal API Key (context) | Medium | ADA (format) | Modal |
| 398 | New Relic Insights Query Key (NRIQ) | Medium | ADA | New Relic NRIQ (GET https://insights-api.newrelic.com/v1/accounts/1/query) |
| 399 | NewsAPI Key (context) | Medium | ADA | NewsAPI (GET https://newsapi.org/v2/top-headlines) |
| 400 | OpenWeatherMap appid | Medium | ADA | OpenWeatherMap (GET https://api.openweathermap.org/data/2.5/weather) |
| 401 | Password assignment (quoted or bare) | Medium | TIDAK ADA (manual) | Generic credentials — butuh target/login endpoint — generik |
| 402 | Password assignment bare (env/config) | Medium | TIDAK ADA (manual) | Generic credentials — butuh target/login endpoint — generik |
| 403 | PayPal Client ID/Secret (context) | Medium | TIDAK ADA (manual) | PayPal — butuh pasangan client id/secret |
| 404 | Pendo Integration Key | Medium | ADA | Pendo (GET https://app.pendo.io/api/v1/feature) |
| 405 | Pipedrive API Token (context) | Medium | ADA | Pipedrive (GET https://api.pipedrive.com/v1/users/me) |
| 406 | PivotalTracker API Token | Medium | ADA | PivotalTracker (GET https://www.pivotaltracker.com/services/v5/me) |
| 407 | PostHog Project API Key (phc_) | Medium | TIDAK PERLU | publik/identifier/generik |
| 408 | PubNub Subscribe Key | Medium | TIDAK PERLU | publik/identifier/generik |
| 409 | Razorpay Test Key | Medium | TIDAK ADA (manual) | Razorpay — key id butuh key secret pasangan |
| 410 | Rollbar Access Token (context) | Medium | ADA | Rollbar (GET https://api.rollbar.com/api/1/projects) |
| 411 | SauceLabs Access Key | Medium | TIDAK ADA (manual) | SauceLabs — butuh username |
| 412 | SerpAPI Key (context) | Medium | ADA | SerpAPI (GET https://serpapi.com/account.json) |
| 413 | Speechmatics / LogRocket Key (context) | Medium | TIDAK ADA (manual) | Context (manual) — butuh endpoint/pasangan; Airtable legacy sudah mati |
| 414 | Split.io / Flagsmith / Unleash Key (context) | Medium | TIDAK ADA (manual) | Context (manual) — butuh endpoint/pasangan; Airtable legacy sudah mati |
| 415 | Spotify Client ID/Secret (context) | Medium | TIDAK ADA (manual) | Context (manual) — butuh endpoint/pasangan; Airtable legacy sudah mati |
| 416 | Square Sandbox Token | Medium | ADA | Square (GET https://connect.squareup.com/v2/locations) |
| 417 | Stripe Live Publishable Key | Medium | TIDAK PERLU | publik/identifier/generik |
| 418 | Stripe Test Publishable/Restricted Key | Medium | TIDAK PERLU | publik/identifier/generik |
| 419 | Stripe Test Secret Key | Medium | ADA | Stripe (GET https://api.stripe.com/v1/account) |
| 420 | Stytch Test Secret (secret-test-) | Medium | TIDAK ADA (manual) | Stytch — butuh project id |
| 421 | Supabase Publishable Key (sb_publishable_) | Medium | TIDAK PERLU | publik/identifier/generik |
| 422 | Tavily API Key (tvly-) | Medium | ADA (format) | Tavily |
| 423 | Tinybird API Token (context) | Medium | ADA | Tinybird (GET https://api.tinybird.co/v0/datasources) |
| 424 | Trello Key/Token (context) | Medium | TIDAK ADA (manual) | Trello — butuh key + token pasangan |
| 425 | Turso Database URL (libsql://) | Medium | ADA (format) | Turso |
| 426 | Twilio API Key SID | Medium | TIDAK PERLU | publik/identifier/generik |
| 427 | Typesense API Key (context) | Medium | TIDAK ADA (manual) | Context (manual) — butuh endpoint/pasangan; Airtable legacy sudah mati |
| 428 | UptimeRobot API Key (context) | Medium | ADA | UptimeRobot (POST https://api.uptimerobot.com/v2/getAccountDetails) |
| 429 | WPEngine API Key | Medium | TIDAK ADA (manual) | Context (manual) — butuh endpoint/pasangan; Airtable legacy sudah mati |
| 430 | WakaTime API Key | Medium | ADA | WakaTime (GET https://wakatime.com/api/v1/users/current) |
| 431 | Weglot API Key | Medium | ADA (format) | Weglot |
| 432 | Weglot API Key (context) | Medium | ADA (format) | Weglot |
| 433 | Weights & Biases API Key (context) | Medium | TIDAK ADA (manual) | Context (manual) — butuh endpoint/pasangan; Airtable legacy sudah mati |
| 434 | Zapier Webhook URL | Medium | TIDAK ADA (manual) | Webhook — jangan trigger — format/manual saja |
| 435 | Zoho OAuth Token (1000.xxx) | Medium | ADA (format) | Zoho |
| 436 | AWS S3 Bucket URL | Low | TIDAK PERLU | publik/identifier/generik |
| 437 | Algolia Application ID | Low | TIDAK PERLU | publik/identifier/generik |
| 438 | Amplitude API Key | Low | TIDAK PERLU | publik/identifier/generik |
| 439 | Auth0 Domain | Low | TIDAK PERLU | publik/identifier/generik |
| 440 | Cloudflare R2 S3 URL (r2.cloudflarestorage.com) | Low | TIDAK PERLU | publik/identifier/generik |
| 441 | Cloudflare Turnstile Site Key (0x4AAAA) | Low | TIDAK PERLU | publik/identifier/generik |
| 442 | Contentful Space ID | Low | TIDAK PERLU | publik/identifier/generik |
| 443 | Exa AI API Key (context) | Low | ADA (format) | Exa |
| 444 | Firebase Realtime Database URL | Low | TIDAK PERLU | publik/identifier/generik |
| 445 | GCP Service Account Email | Low | TIDAK PERLU | publik/identifier/generik |
| 446 | Generic API Key in code | Low | TIDAK PERLU | publik/identifier/generik |
| 447 | Generic Secret / Password in code | Low | TIDAK PERLU | publik/identifier/generik |
| 448 | GitLab Feed Token (glfeed-) | Low | TIDAK ADA (manual) | GitLab — butuh konteks; glptt jangan ditrigger |
| 449 | Google OAuth Client ID | Low | TIDAK PERLU | publik/identifier/generik |
| 450 | Google reCAPTCHA Site Key | Low | TIDAK PERLU | publik/identifier/generik |
| 451 | HERE Maps API Key (context) | Low | ADA (format) | HERE |
| 452 | Healthchecks.io Ping URL (token) | Low | TIDAK PERLU | publik/identifier/generik |
| 453 | Ipstack API Key | Low | ADA | Ipstack (GET https://api.ipstack.com/check) |
| 454 | Jotform API Key (context) | Low | ADA | Jotform (GET https://api.jotform.com/user) |
| 455 | Mailgun Public API Key | Low | TIDAK PERLU | publik/identifier/generik |
| 456 | NTLM / NTLMv2 Hash (context) | Low | TIDAK PERLU | publik/identifier/generik |
| 457 | OAuth Client ID (UUID) | Low | TIDAK PERLU | publik/identifier/generik |
| 458 | Okta Domain | Low | TIDAK PERLU | publik/identifier/generik |
| 459 | OpenAI Organization / Project ID | Low | TIDAK PERLU | publik/identifier/generik |
| 460 | OpenCage Geocoder Key (context) | Low | ADA | OpenCage (GET https://api.opencagedata.com/geocode/v1/json) |
| 461 | Oracle Cloud ID (ocid1) | Low | TIDAK PERLU | publik/identifier/generik |
| 462 | Password assignment (pass/pwd) | Low | TIDAK ADA (manual) | Generic credentials — butuh target/login endpoint — generik |
| 463 | PostgreSQL .pgpass entry | Low | TIDAK ADA (manual) | Generic credentials — butuh target/login endpoint — generik |
| 464 | PubNub Publish Key | Low | TIDAK PERLU | publik/identifier/generik |
| 465 | Pushover Key (context) | Low | ADA | Pushover (POST https://api.pushover.net/1/users/validate.json) |
| 466 | Sentry DSN | Low | TIDAK PERLU | publik/identifier/generik |
| 467 | Serper.dev API Key (context) | Low | ADA (format) | Serper |
| 468 | Shopify Storefront Access Token (context, public) | Low | TIDAK PERLU | publik/identifier/generik |
| 469 | Square Application ID (sq0idp-) | Low | TIDAK PERLU | publik/identifier/generik |
| 470 | Supabase Anon/Public Key (context) | Low | TIDAK PERLU | publik/identifier/generik |
| 471 | Twilio Account SID | Low | TIDAK PERLU | publik/identifier/generik |
| 472 | Twilio App SID | Low | TIDAK PERLU | publik/identifier/generik |
| 473 | bcrypt Password Hash | Low | TIDAK PERLU | publik/identifier/generik |
| 474 | Culqi Public Key (context, public) | Info | TIDAK PERLU | publik/identifier/generik |
| 475 | Flutterwave Public Key (FLWPUBK...) | Info | TIDAK PERLU | publik/identifier/generik |
| 476 | Langfuse Public Key (public) | Info | TIDAK PERLU | publik/identifier/generik |
| 477 | Midtrans Client Key (public) | Info | TIDAK PERLU | publik/identifier/generik |
| 478 | Omise Public Key (public) | Info | TIDAK PERLU | publik/identifier/generik |
| 479 | Pagar.me Public Key (context, public) | Info | TIDAK PERLU | publik/identifier/generik |
| 480 | PayMongo Public Key (context, public) | Info | TIDAK PERLU | publik/identifier/generik |
| 481 | Paystack Public Key (context, public) | Info | TIDAK PERLU | publik/identifier/generik |
| 482 | Toss Payments Client Key (public) | Info | TIDAK PERLU | publik/identifier/generik |
| 483 | Wompi Public Key (public) | Info | TIDAK PERLU | publik/identifier/generik |
