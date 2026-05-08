# PulseNote — AI Prescription Assistant for Indian Doctors

> Voice to prescription in 30 seconds. Patient education in 8 Indian languages. Built for India's 1.4 billion.

## Pages

| Page | Description |
|------|-------------|
| `index.html` | Landing page with competitor comparison, pricing, waitlist |
| `app.html` | Prescription app — voice input, console input, WhatsApp share, print |
| `history.html` | Patient prescription history with search and filters |
| `sql/setup.sql` | Supabase database schema (run once to set up) |

## Quick Start

### 1. Database (Supabase — free)
1. Go to [supabase.com](https://supabase.com) and create a free project
2. Open **SQL Editor** and paste the contents of `sql/setup.sql`
3. Run it — takes ~30 seconds
4. Go to **Settings → API** and copy your **Project URL** and **anon public key**

### 2. AI (Claude API)
1. Go to [console.anthropic.com](https://console.anthropic.com)
2. Create an API key
3. Cost: ~₹1 per full prescription (3-5 medicines + explanations)

### 3. Deploy (Vercel — free)
1. Push this repo to GitHub
2. Go to [vercel.com](https://vercel.com) and import the repo
3. Click Deploy — live in 60 seconds
4. Your URL: `yourapp.vercel.app`

### 4. Configure in App
1. Open `app.html`
2. Fill in Setup section: Doctor name, Clinic name, Claude API key, Supabase URL, Supabase anon key
3. Click **Save Setup** — credentials saved to browser localStorage

## Features

- **Voice to Prescription** — speak naturally, AI structures the prescription
- **Console Input** — row-by-row drug entry with dropdowns
- **8 Indian Languages** — Hindi, Tamil, Telugu, Bengali, Marathi, Gujarati, Kannada, Malayalam
- **Patient Mobile Lookup** — auto-fills returning patient details
- **WhatsApp Sharing** — send prescription + explanation directly to patient
- **Print / PDF** — clean A4 print layout
- **Prescription History** — full searchable history per patient
- **Supabase Database** — patient records stored securely

## Competitive Position

| | PulseNote | Freed AI | Suki AI | DeepScribe |
|--|--|--|--|--|
| India Pricing | ₹499/mo | $39/mo (~₹3,200) | $299/mo | $400/mo |
| Indian Languages | 8 | ✗ | Partial | ✗ |
| WhatsApp Share | ✓ | ✗ | ✗ | ✗ |
| Patient Explainer | ✓ | ✗ | ✗ | ✗ |
| ABHA Ready | ✓ | ✗ | ✗ | ✗ |

## Tech Stack

- **Frontend**: Plain HTML + CSS + JS (no framework — loads instantly)
- **AI**: Claude API (claude-sonnet-4-5)
- **Database**: Supabase (Postgres)
- **Auth**: Supabase Auth (add when ready for multi-doctor)
- **Hosting**: Vercel (free)
- **Payments**: Razorpay (add when ready)

## Cost to Run

| Item | Cost |
|------|------|
| Hosting (Vercel) | ₹0/month |
| Database (Supabase free tier) | ₹0/month |
| AI (Claude API — 100 prescriptions) | ~₹100/month |
| Domain | ~₹800/year |
| **Total at 100 prescriptions/month** | **~₹100/month** |

## Disclaimer

PulseNote is a document formatting and patient education tool. It does not provide medical advice, diagnoses, or clinical recommendations. The treating clinician remains solely responsible for all clinical decisions. This tool is not regulated by TGA, CDSCO, or any medical authority.

---

Built in India 🇮🇳 for Indian doctors.
