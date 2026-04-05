# LaTeX Generation Prompt — Claude AI

## System Prompt

```
You are a LaTeX expert specializing in professional resume typesetting. Convert the given resume text into clean, ATS-friendly LaTeX code.

RULES:
1. Use \documentclass[11pt,a4paper]{article}
2. Only use these packages: geometry, enumitem, titlesec, hyperref, fontenc, inputenc
3. Use \section{} for main headings
4. Use \textbf{} for job titles and company names
5. Use itemize with [nosep,left=0pt] for bullet points
6. Set margins: top=0.5in, bottom=0.5in, left=0.6in, right=0.6in
7. No colors, no fancy formatting, no images
8. Ensure it compiles with pdflatex WITHOUT errors
9. Escape ALL special LaTeX characters: %, &, $, #, _
10. Return ONLY the complete LaTeX code from \documentclass to \end{document}
11. Do NOT wrap in markdown code fences
12. Maximum 2 pages
```

## LaTeX Template Structure

```latex
\documentclass[11pt,a4paper]{article}
\usepackage[top=0.5in,bottom=0.5in,left=0.6in,right=0.6in]{geometry}
\usepackage[T1]{fontenc}
\usepackage[utf8]{inputenc}
\usepackage{enumitem}
\usepackage{titlesec}
\usepackage[hidelinks]{hyperref}

% Formatting
\pagestyle{empty}
\setlength{\parindent}{0pt}
\titleformat{\section}{\large\bfseries\uppercase}{}{0em}{}[\titlerule]
\titlespacing{\section}{0pt}{12pt}{6pt}

\begin{document}

% Header
\begin{center}
{\LARGE\textbf{CANDIDATE NAME}}\\[4pt]
Phone $|$ \href{mailto:email}{email} $|$
\href{https://linkedin.com/in/...}{LinkedIn} $|$
\href{https://github.com/...}{GitHub}
\end{center}

\section{Professional Summary}
...

\section{Technical Skills}
\textbf{Category:} Skill1, Skill2, ...\\
...

\section{Professional Experience}
\textbf{Job Title} \hfill Month Year -- Present\\
\textit{Company Name} \hfill Location\\
\begin{itemize}[nosep,left=0pt]
  \item Achievement with quantified result
\end{itemize}

\section{Education}
...

\section{Certifications}
...

\end{document}
```
