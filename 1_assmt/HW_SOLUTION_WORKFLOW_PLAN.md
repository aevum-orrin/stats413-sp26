# Stats 413 — Reusable Homework-Solution Workflow Plan

A general, repeatable workflow for producing a fully-worked, slide-cited solution
to any Stats 413 homework (HW3, HW4, …). Copy this file, change the HW number and
the per-question topic map, and follow the steps in order.

> **Goal of every run:** a LaTeX-rendered **PDF** with detailed English + math
> answers, **every formula traced to a specific lecture + slide**, plus a
> companion **`.Rmd`** (only if the HW has coding questions) that runs on Posit
> Cloud. Match the look of the existing `hw1` / `hw2` solutions.

---

## 0. Folder map (this repo)

```
2_stats413/
├── 0_syllabus/                     # course PDF
├── 1_assmt/                        # homework lives here
│   ├── hw1/  hw2/  hw3/ ...        # one folder per HW (input PDF + outputs)
│   ├── *.csv                       # data sets referenced by HWs
│   └── HW_SOLUTION_WORKFLOW_PLAN.md   <-- this file (reusable)
├── 2_slides/                       # Lecture 1–15 ANNOTATED PDFs  + codes/
├── 3_lab/                          # lab .Rmd reports (good Rmd style refs)
└── 4_exams/                        # exam review + formula sheet
```

**Per-HW deliverables (drop into `1_assmt/hwN/`):**

| File | Purpose |
|------|---------|
| `stats413_hwN.tex` | LaTeX source of the solution |
| `stats413_hwN.pdf` | Rendered solution (the main deliverable) |
| `stats413_hwN_code.Rmd` | R Markdown for coding questions (+ Posit how-to) |
| `hwN_formula_provenance.md` | Every formula → Lecture + slide number |
| `hwN_progress_log.md` | Checkpoint log (draft → verified → rendered) |

---

## 1. Topic → Lecture map (memorize / reuse)

This is the single most useful artifact. Most HW questions map cleanly onto one or
two lectures. Confirm slide numbers each time, but start here.

| Topic | Lecture | Key slides |
|-------|---------|-----------|
| SLR CMF, fitted value, residual, `β̂₁=SSxy/SSxx`, `β̂₀=ȳ−β̂₁x̄` | **Lec 1** | 11, 13, 24–27 |
| MLR, **design matrix dimensions** `X: n×(p+1)`, `β̂=(XᵀX)⁻¹XᵀY` | **Lec 2** | 11–12, 19–21 |
| Inference: t-test `t=(β̂ⱼ−βⱼ₀)/SE`, CI, linear combinations | **Lec 3** | 5–6, 8–9, 11–12, 14–16 |
| Assumptions + diagnostic plots (resid-vs-fitted, Q–Q) | **Lec 4** | 3–4, 6–8, 10–12 |
| Model fit: `SST=SSM+SSE`, `R²=SSM/SST`, F-test | **Lec 5** | 3–7, 12–15 |
| Categorical predictors, indicators, **reference category**, two-group means | **Lec 6** | 4–7, 9–10, 20–21 |
| Interactions (different slopes), Simpson's paradox, `I²=I` | **Lec 7** | 3–6, 11–13, 15–19 |
| Polynomials (quadratic fit, keep lower-order terms) | **Lec 8** | 7–10 |
| Log transformations (predictor / response, `Δŷ=β̂₁log(1+k/100)`) | **Lec 9** | 5, 11–12, 16–25 |
| **Overparameterization, multicollinearity, predictor sub-models, VIF** | **Lec 10** | 2–5, 11–15, 32–44, 49–50 |
| **Outliers, leverage `hᵢᵢ`, influence, Cook's distance** | **Lec 11** | 6–9, 10–17 |
| **OLS = MLE; MLE of β and σ²** | **Lec 12** | 10–14 |
| **Nested models**, likelihood-ratio / partial-F, model complexity | **Lec 13** | 11–19 |
| Cross-validation (formal overfitting check), RMSE | **Lec 14** | — |
| Variable selection (stepwise, AIC/BIC) | **Lec 15** | — |

> When in doubt, the lecture title in `2_slides/` names the topic. The slides are
> **ANNOTATED**: the handwritten (blue/green/orange) ink usually contains the
> actual derivation and the rules of thumb — read the *images*, not just the text.

---

## 2. Step-by-step workflow

### Step 1 — Read the assignment
- Open `1_assmt/hwN/SP25 HW 0N.pdf` (or the SP26 version). List every question and
  sub-part. Note which are **conceptual** (math/derivation), which are **interpret-the-output**,
  and which are **coding** (`{r}` chunk, a data URL, "in R …").
- For any figure-based question (e.g. "which point has the largest leverage?"),
  read the figure carefully — describe each labelled point's `(x, y)` vs. the
  mean lines / fitted line.

### Step 2 — Pin the data & environment (coding questions only)
- Find the data: a URL in the prompt, or a `.csv` in `1_assmt/`.
- The sandbox **cannot reach most data URLs** (network allow-list). Options:
  (a) fetch a public mirror of the dataset via the web tool;
  (b) use a `.csv` already in the repo.
- The sandbox has **no R**, but **does** have `pdflatex`, `pandoc`, and Python
  (`pip install statsmodels --break-system-packages`). **Use Python/statsmodels to
  reproduce R's numbers** (OLS, hat values, Cook's D, VIF, correlations are
  identical to R). The `.Rmd` is still written in R for the student to knit.

### Step 3 — Gather provenance (read the slides)
- For each question, open the mapped lecture(s) and **read the exact slides**.
- Record: the formula *as the course writes it*, the variable names the course
  uses, any rule-of-thumb cutoffs, and the **slide number**.
- Write these into `hwN_formula_provenance.md` *as you go*. Never invent a formula
  — if it isn't in the slides, find the lecture that has it.

### Step 4 — Solve every question (first pass)
- Draft `stats413_hwN.tex` using the **house style** (see §3).
- For each answer: state the relevant CMF/formula, show the algebra/derivation in
  full, plug in numbers, and `\boxed{}` the final answer.
- Add an inline citation on each part, e.g.
  `\textit{(Lec 11, sl. 16–17: Cook's distance)}`.
- For coding questions, write the R code in `lstlisting`, and report the numeric
  results you computed in Step 2.

### Step 5 — Write the companion `.Rmd` (coding questions only)
- Mirror exactly what the PDF describes: data load → model → summaries → plots →
  diagnostics. Use base-R + `car` (for `vif()`), matching course style.
- Put **Posit Cloud run instructions** both as a short appendix section in the PDF
  **and** as comments / a markdown intro in the `.Rmd` (see §4).

### Step 6 — Verify (second pass — do it twice!)
- Re-derive each conceptual answer independently; re-run the Python checks.
- Cross-check every numeric value in the `.tex` against the computed output.
- Recompute "trap" items: design-matrix dims (`n = resid df + p + 1`),
  `R² = 1 − 1/VIF`, leverage average `(p+1)/n`, etc.
- Confirm each slide citation actually says what you claim.
- For high-stakes correctness, run the verification as a separate pass / subagent.

### Step 7 — Render & place
- Compile: `pdflatex -interaction=nonstopmode stats413_hwN.tex` (run twice for refs).
- If figures are needed, generate PNGs (Python/matplotlib is fine as a stand-in
  for R plots in the PDF; the `.Rmd` still uses R plots).
- Copy final `.pdf`, `.tex`, `.Rmd`, `*_provenance.md`, `*_progress_log.md` into
  `1_assmt/hwN/`. Clean up `.aux/.log/.out`.

---

## 3. LaTeX house style (from hw2)

```latex
\documentclass[11pt]{article}
\usepackage[margin=1in]{geometry}
\usepackage{amsmath, amssymb}
\usepackage{graphicx}
\usepackage{listings}     % R code
\usepackage{xcolor}
\usepackage{enumitem}
\usepackage{booktabs}
\usepackage{hyperref}
\lstset{language=R, basicstyle=\ttfamily\small,
        backgroundcolor=\color{gray!10}, frame=single, breaklines=true,
        columns=fullflexible, keepspaces=true}
\title{Stats 413: Homework 0N}
\author{Tianlang Chen}
\date{}
```

Conventions:
- `\section*{Question k}` per question, `\subsection*{k.j}` per sub-part.
- Display math in `\[ ... \]`; multi-line derivations in `align*`.
- `\boxed{...}` the final answer of every part.
- R code / output in `lstlisting` / `verbatim`.
- One short *(Lec N, sl. X)* citation per part, italicized.
- Keep prose tight: state assumption → formula → math → number → boxed answer.

---

## 4. Posit Cloud run-instructions (boilerplate for the `.Rmd`)

```
1. posit.cloud → New Project → New RStudio Project (or open your Stats 413 project).
2. Upload stats413_hwN_code.Rmd (Files pane → Upload).
3. First time only, install packages in the Console:
       install.packages("car")     # vif(); add others if used
4. Open the .Rmd → click **Knit** → "Knit to PDF" (TinyTeX ships with Posit Cloud).
   If Knit-to-PDF errors, run once in Console:  tinytex::install_tinytex()
5. Run chunks one-by-one with the green ▶ arrow to see each output inline.
Data note: read.csv() pulls the dataset from its URL at knit time, so the project
must have internet access (Posit Cloud does by default).
```

---

## 5. Quality checklist (before declaring done)

- [ ] Every question and sub-part answered.
- [ ] Every formula cited to a lecture + slide; variable names match the slides.
- [ ] All numbers independently recomputed and matched.
- [ ] `\boxed{}` final answer on each part.
- [ ] `.Rmd` runs top-to-bottom; Posit instructions included (PDF + Rmd).
- [ ] PDF compiles cleanly; figures render; no overfull boxes that break math.
- [ ] Deliverables copied into `1_assmt/hwN/`; scratch/aux files cleaned.
- [ ] `provenance.md` and `progress_log.md` updated.
```
