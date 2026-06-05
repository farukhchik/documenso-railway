# Documenso — Self-Hosted (Railway Template)

Deploy **[Documenso](https://documenso.com)**, the open-source **DocuSign
alternative**, on Railway in one click. Secure e-signatures on your own
infrastructure: **app + PostgreSQL**, HTTPS, and a configured signing certificate.

[![Deploy on Railway](https://railway.com/button.svg)](https://railway.com/new/template)

> Replace the button URL with your published template URL after publishing.

---

## ✨ What you get

- **Documenso app** (sign, send, and manage documents)
- **PostgreSQL** for documents, users, and audit logs
- **HTTPS** via Railway's domain + health checks + auto-restart
- Pre-wired encryption keys and signing-cert variables

## 🚀 Setup

1. Click **Deploy**. Railway provisions Postgres + the Documenso app.
2. Add your **signing certificate** and **SMTP** values (see below).
3. Open the generated domain → create your admin account.

## 🔐 Signing certificate (required)

Documenso signs PDFs with a `.p12` certificate. Generate a self-signed one
(fine for internal use; use a CA-issued cert for legal-grade trust):

```bash
# 1. Private key
openssl genrsa -out private.key 2048

# 2. Self-signed certificate (valid 1 year)
openssl req -new -x509 -key private.key -out certificate.crt -days 365 \
  -subj "/CN=Documenso/O=YourCompany"

# 3. Bundle into a .p12 (set a passphrase when prompted)
openssl pkcs12 -export -out certificate.p12 \
  -inkey private.key -in certificate.crt

# 4. Base64-encode the .p12 for the env variable (single line)
#    Linux/macOS:
base64 -w0 certificate.p12
#    Windows PowerShell:
#    [Convert]::ToBase64String([IO.File]::ReadAllBytes("certificate.p12"))
```

Then set in Railway:
- `NEXT_PRIVATE_SIGNING_LOCAL_FILE_CONTENTS` = the base64 string
- `NEXT_PRIVATE_SIGNING_PASSPHRASE` = the passphrase you chose
- `NEXT_PRIVATE_SIGNING_TRANSPORT` = `local`

## 📧 Email (required)

Documenso emails signing invitations. Plug in any SMTP provider (Resend, Mailgun,
Postmark, SendGrid, or a Gmail App Password) via the `NEXT_PRIVATE_SMTP_*`
variables. Without email, signers can't be notified.

## ⚙️ Key variables

| Variable | Purpose |
|---|---|
| `NEXTAUTH_SECRET` | Auth session signing |
| `NEXT_PRIVATE_ENCRYPTION_KEY` / `_SECONDARY_KEY` | Data encryption — **generate once, keep stable** |
| `NEXT_PRIVATE_DATABASE_URL` | Postgres connection |
| `NEXT_PUBLIC_WEBAPP_URL` | Public app URL |
| `NEXT_PRIVATE_SIGNING_LOCAL_FILE_CONTENTS` | Base64 `.p12` signing cert |
| `NEXT_PRIVATE_SMTP_*` | Email delivery |

Full list: [`.env.example`](./.env.example).

## 🔧 Upgrading

Pin a version in the [`Dockerfile`](./Dockerfile) (`FROM documenso/documenso:vX.Y.Z`),
commit, and Railway redeploys. Releases:
[github.com/documenso/documenso/releases](https://github.com/documenso/documenso/releases).

## 📝 License

Documenso is AGPL-3.0. This template config is MIT.
