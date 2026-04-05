# AI Resume Builder - n8n + AI + LaTeX

> Paste a job description + your resume → Get a perfectly optimized, ATS-friendly PDF resume in 30 seconds.

## How It Works

```
┌─────────────┐    ┌──────────────┐    ┌──────────────┐    ┌──────────────┐    ┌─────────┐
│  Web Form   │───>│  AI Engine   │───>│  AI Engine   │───>│ LaTeX.Online │───>│  PDF    │
│  (n8n)      │    │  Optimize    │    │  Generate    │    │  Compile     │    │ Output  │
│             │    │  Resume      │    │  LaTeX Code  │    │  to PDF      │    │         │
└─────────────┘    └──────────────┘    └──────────────┘    └──────────────┘    └─────────┘
     Input              Step 1              Step 2              Step 3           Download
```

1. **Input Form** — Fill job title, company, job description, and your resume
2. **AI Optimize** — Rewrites your resume with ATS keywords, quantified achievements, and job-specific focus
3. **AI → LaTeX** — Converts the optimized text into professional LaTeX code
4. **Compile PDF** — LaTeX.Online API compiles it into a clean PDF
5. **Download** — PDF returned directly to your browser

---

## Run Locally (5 Minutes)

### Prerequisites
- [Docker](https://docs.docker.com/get-docker/) installed and running
- [Anthropic API key](https://console.anthropic.com/) (free to create)

### One-Command Setup

```bash
git clone https://github.com/1998avinashsahu/ai-resume-builder.git
cd ai-resume-builder
chmod +x setup.sh
./setup.sh
```

This will:
- Check Docker is installed
- Start n8n on `http://localhost:5678`
- Guide you through API key setup

### Manual Setup (If you prefer)

```bash
# 1. Clone the repo
git clone https://github.com/1998avinashsahu/ai-resume-builder.git
cd ai-resume-builder

# 2. Start n8n
docker compose up -d

# 3. Open n8n
# Go to http://localhost:5678 in your browser

# 4. Import the workflow
# Workflows → Import from File → select n8n-workflow.json

# 5. Add your API key
# Credentials → New → Anthropic → paste your key

# 6. Connect the key to both AI nodes
# Open "2. AI - Optimize Resume" → select credential
# Open "3. AI - Generate LaTeX" → select credential

# 7. Activate the workflow → Use the form URL!
```

### Stop / Restart

```bash
docker compose down          # Stop
docker compose up -d         # Start again
docker compose logs -f n8n   # View logs
```

---

## Host Publicly (Free Options)

Want others to access your resume builder? Here are free hosting options:

### Option 1: Railway (Recommended — Easiest)

[![Deploy on Railway](https://railway.app/button.svg)](https://railway.app/new)

```bash
# 1. Install Railway CLI
npm install -g @railway/cli

# 2. Login
railway login

# 3. Deploy from this repo
cd ai-resume-builder
railway init
railway up

# 4. Get your public URL
railway open
```

**Free tier**: $5/month free credit (~500 hours) — enough for personal use.
**Public URL**: Railway gives you `https://your-app.up.railway.app`

After deploy:
1. Open your Railway URL
2. Set up n8n account
3. Import `n8n-workflow.json`
4. Add Anthropic API key in Credentials
5. Activate → Share the form URL with anyone!

### Option 2: Render (Free — One-Click Deploy)

This repo includes a `render.yaml` Blueprint that auto-configures everything.

**One-Click Deploy:**

[![Deploy to Render](https://render.com/images/deploy-to-render-button.svg)](https://render.com/deploy?repo=https://github.com/1998avinashsahu/ai-resume-builder)

**Or manually:**

1. Go to https://render.com → Sign up (free)
2. Click **New** → **Blueprint**
3. Connect your GitHub → Select `ai-resume-builder` repo
4. Render reads `render.yaml` and auto-creates:
   - n8n web service (free tier)
   - PostgreSQL database (free tier)
   - All environment variables auto-configured
5. Click **Deploy Blueprint** → Wait 5-10 minutes
6. Your public URL: `https://ai-resume-builder-XXXX.onrender.com`

**After deploy:**
1. Open your Render URL
2. Create n8n account (first time)
3. **Workflows** → **Import from File** → upload `n8n-workflow.json`
4. **Credentials** → **New** → **Anthropic** → paste your API key
5. Open both AI nodes → select the Anthropic credential
6. **Activate** the workflow (green toggle)
7. Copy the Form URL → Share with anyone!

**What render.yaml auto-configures:**
| Resource | Plan | Details |
|----------|------|---------|
| n8n Web Service | Free | Docker image, port 10000, HTTPS |
| PostgreSQL DB | Free | Auto-connected to n8n, encryption key generated |
| Environment | Auto | DB credentials, timezone, protocol — all set |

**Free tier limits:**
- Web service sleeps after 15 min inactivity (wakes on next request — ~30s cold start)
- Free database expires after 30 days (upgrade to $7/mo to keep it)
- 750 free compute hours/month

### Option 3: VPS (Full Control — $4-6/month)

For always-on hosting with a custom domain:

```bash
# On any VPS (DigitalOcean, Hetzner, Linode, etc.)

# 1. SSH into your server
ssh user@your-server-ip

# 2. Install Docker
curl -fsSL https://get.docker.com | sh

# 3. Clone and start
git clone https://github.com/1998avinashsahu/ai-resume-builder.git
cd ai-resume-builder
docker compose up -d

# 4. (Optional) Add Nginx + SSL for custom domain
sudo apt install nginx certbot python3-certbot-nginx -y
```

Then point your domain to the VPS IP and set up Nginx reverse proxy.

### Option 4: Run on Your Own PC + ngrok (Quick Public Access)

```bash
# 1. Start n8n locally
docker compose up -d

# 2. Install ngrok (https://ngrok.com)
# 3. Expose port 5678
ngrok http 5678

# 4. Share the ngrok URL
# Example: https://abc123.ngrok-free.app
```

**Free**: Works instantly, no server needed
**Caveat**: URL changes every time you restart ngrok (paid plan = fixed URL)

---

## Hosting Comparison

| Method | Cost | Always On | Custom Domain | Setup Time |
|--------|------|-----------|---------------|------------|
| **Local (Docker)** | Free | No (your PC) | No | 5 min |
| **Railway** | Free ($5 credit) | Yes | Yes (paid) | 10 min |
| **Render** | Free | Sleeps after 15m | Yes (paid) | 10 min |
| **VPS** | $4-6/mo | Yes | Yes | 30 min |
| **ngrok** | Free | While PC is on | No | 2 min |

---

## Get Your Anthropic API Key

1. Go to **https://console.anthropic.com/**
2. Sign up / Log in
3. Go to **API Keys** → **Create Key**
4. Copy the key (starts with `sk-ant-...`)
5. You get **$5 free credits** on signup — enough for ~500 resumes!

**Cost per resume**: ~$0.01 (using Sonnet model)

---

## File Structure

```
ai-resume-builder/
├── docker-compose.yml             # Local setup: docker compose up -d
├── setup.sh                       # Interactive setup script
├── Dockerfile                     # For Railway/Render cloud deploy
├── railway.json                   # Railway deploy config
├── render.yaml                    # Render Blueprint (one-click deploy)
├── n8n-workflow.json              # Import this into n8n
├── prompts/
│   ├── optimize-resume.md         # ATS optimization prompt (customizable)
│   └── generate-latex.md          # LaTeX generation prompt + template
├── examples/
│   └── sample-resume.md           # Sample resume for testing
└── README.md                      # This file
```

---

## How to Use (After Setup)

1. Open your n8n instance (local or hosted)
2. The workflow gives you a **Form URL** — looks like:
   ```
   http://localhost:5678/form/ai-resume-builder
   ```
3. Open the form URL in your browser
4. Fill in:
   - **Job Title**: e.g., "Sr. DevOps Engineer"
   - **Company**: e.g., "Google"
   - **Job Description**: Copy-paste from the job listing
   - **Your Resume**: Paste your current resume text
   - **Focus Areas** (optional): e.g., "Emphasize cloud security"
5. Click **Submit**
6. Wait ~30 seconds
7. **PDF downloads automatically** — optimized for that specific job!

---

## Customization

### Change the AI Model
In `n8n-workflow.json`, find `"model"` and change to:
- `claude-sonnet-4-20250514` — Best balance (default)
- `claude-haiku-4-5-20251001` — Faster, cheaper ($0.003/resume)
- `claude-opus-4-20250514` — Highest quality ($0.05/resume)

### Edit the Optimization Prompt
Open `prompts/optimize-resume.md` to customize:
- Industry-specific keywords
- Formatting preferences
- ATS optimization rules
- Bullet point style

### Use Different LaTeX Style
Edit `prompts/generate-latex.md` to change:
- Font size, margins
- Section heading style
- Color scheme (if desired)

---

## Troubleshooting

| Issue | Fix |
|-------|-----|
| n8n won't start | Check Docker is running: `docker ps` |
| Form URL not working | Make sure workflow is **Activated** (green toggle) |
| AI nodes show error | Check Anthropic credential is connected to both nodes |
| PDF is empty/broken | Check LaTeX code in node 4 output — fix any special characters |
| Port 5678 in use | Change port in docker-compose.yml: `"5679:5678"` |

---

## Tech Stack

- **n8n** — Open-source workflow automation
- **Anthropic API** — AI-powered resume optimization
- **LaTeX** — Professional document typesetting
- **LaTeX.Online** — Free LaTeX → PDF API
- **Docker** — Containerized deployment

## License

MIT License — Use it, modify it, share it.

## Author

**Avinash Sahu** — [GitHub](https://github.com/1998avinashsahu) | [LinkedIn](https://www.linkedin.com/in/avinash-sahu-0ba434181/) | [Portfolio](https://1998avinashsahu.github.io/portfolio/)
