# AI Resume Builder - n8n + Claude + LaTeX

> Paste a job description + your resume → Get a perfectly optimized, ATS-friendly PDF resume in seconds.

## How It Works

```
┌─────────────┐    ┌──────────────┐    ┌──────────────┐    ┌──────────────┐    ┌─────────┐
│  Web Form   │───>│ Claude AI    │───>│ Claude AI    │───>│ LaTeX.Online │───>│  PDF    │
│  (n8n)      │    │ Optimize     │    │ Generate     │    │ Compile      │    │ Output  │
│             │    │ Resume       │    │ LaTeX Code   │    │ to PDF       │    │         │
└─────────────┘    └──────────────┘    └──────────────┘    └──────────────┘    └─────────┘
     Input              Step 1              Step 2              Step 3           Download
```

### Step-by-Step Flow

1. **Input Form** — User fills a web form with:
   - Job title & company name
   - Full job description (copy-paste from job listing)
   - Current resume text
   - Optional focus areas

2. **Claude AI — Optimize Resume** — Rewrites the resume to:
   - Match exact keywords from the job description
   - Quantify all achievements (numbers, percentages)
   - Optimize for ATS (Applicant Tracking Systems)
   - Prioritize relevant experience

3. **Claude AI — Generate LaTeX** — Converts optimized resume into clean LaTeX code with professional formatting

4. **LaTeX Compilation** — Sends LaTeX to [LaTeX.Online API](https://latex.ytotech.com) (free, no auth) to compile into PDF

5. **PDF Output** — Returns the compiled PDF directly to the user's browser for download

## Quick Setup (5 minutes)

### Prerequisites
- [n8n](https://n8n.io) (self-hosted or cloud)
- [Anthropic API key](https://console.anthropic.com/) (for Claude)

### Step 1: Get Your API Key
1. Go to https://console.anthropic.com/
2. Create an API key
3. Copy it

### Step 2: Import Workflow into n8n
1. Open your n8n instance
2. Go to **Workflows** → **Import from File**
3. Upload `n8n-workflow.json` from this repo
4. You'll see 7 nodes connected in a pipeline

### Step 3: Configure Claude Credentials
1. In n8n, go to **Credentials** → **New Credential**
2. Search for **Anthropic**
3. Paste your API key
4. Save
5. In nodes **"2. Claude AI - Optimize Resume"** and **"3. Claude AI - Generate LaTeX"**, select your Anthropic credential

### Step 4: Activate & Use
1. Click **Activate** on the workflow
2. n8n gives you a form URL (e.g., `https://your-n8n.com/form/ai-resume-builder`)
3. Open the URL, paste a job description + your resume
4. Click Submit → Get your optimized PDF in ~30 seconds

## File Structure

```
ai-resume-builder/
├── n8n-workflow.json              # Import this into n8n
├── prompts/
│   ├── optimize-resume.md         # Resume optimization prompt (customizable)
│   └── generate-latex.md          # LaTeX generation prompt + template
├── examples/
│   └── sample-resume.md           # Sample resume for testing
└── README.md                      # This file
```

## Customization

### Change the AI Model
In the workflow JSON, change `"model"` from `"claude-sonnet-4-20250514"` to:
- `"claude-opus-4-20250514"` — Higher quality, slower, more expensive
- `"claude-haiku-4-5-20251001"` — Faster, cheaper, good enough for most resumes

### Customize the Optimization Prompt
Edit `prompts/optimize-resume.md` to:
- Add industry-specific keywords
- Change formatting preferences
- Adjust ATS optimization rules

### Use a Different LaTeX Compiler
The workflow uses [LaTeX.Online](https://latex.ytotech.com) (free, no API key). Alternatives:
- **Self-hosted**: Run `pdflatex` in a Docker container (`blang/latex:ubuntu`)
- **GitHub Actions**: Auto-compile on push using `xu-cheng/latex-action`

## Architecture

```
USER → n8n Form Trigger
         │
         ▼
       Claude AI (Anthropic API)
       "Rewrite resume for this job"
         │
         ▼
       Claude AI (Anthropic API)
       "Convert to LaTeX code"
         │
         ▼
       Code Node (clean/validate LaTeX)
         │
         ▼
       HTTP Request → latex.ytotech.com
       "Compile LaTeX → PDF"
         │
         ▼
       Respond to Webhook
       "Return PDF to user browser"
```

## Why This Approach?

| Approach | Pros | Cons |
|----------|------|------|
| **This (n8n + Claude + LaTeX)** | Free, open-source, self-hosted, customizable | Requires n8n setup |
| Overleaf manual | Good editor | No API, can't automate |
| ChatGPT + copy-paste | Easy | No PDF output, no ATS optimization |
| Paid resume builders | Polished | $20-50/month, not customizable |

## Tech Stack

- **n8n** — Workflow automation (open-source)
- **Claude AI** — Resume optimization + LaTeX generation
- **LaTeX.Online** — Free LaTeX → PDF compilation API
- **LaTeX** — Professional typesetting for the final PDF

## License

MIT License — Use it, modify it, share it.

## Author

**Avinash Sahu** — [GitHub](https://github.com/1998avinashsahu) | [LinkedIn](https://www.linkedin.com/in/avinash-sahu-0ba434181/) | [Portfolio](https://1998avinashsahu.github.io/portfolio/)
