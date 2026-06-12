# HW3 Progress Log

## Checkpoint 01: Research + provenance
- Read `SP25 HW 03.pdf` (6 questions). Mapped each to lectures and read the slides:
  Q1 → Lec 11 (leverage/influence/Cook's); Q2 → Lec 2 + Lec 10 (design matrix, VIF,
  overparameterization, overfitting); Q3 → Lec 12 (OLS as MLE); Q4 → Lec 6
  (indicators); Q5 → Lec 13 (nested models); Q6 → Lec 4/10/11 (diagnostics).
- Recorded every formula + slide number in `hw3_formula_provenance.md`.

## Checkpoint 02: Q6 data + computation
- Sandbox can't reach the fuel2001 URL; fetched a public mirror of the dataset and
  attached the canonical ALR4 state row-names (verified against driver/pop/miles).
- Computed the full Q6 analysis in Python/statsmodels (identical to R): model summary,
  leverage, Cook's distance, VIF, correlations. Generated the four diagnostic figures.

## Checkpoint 03: Draft + render
- Wrote `stats413_hw3.tex` (English + math, boxed answers, inline slide citations) in
  the hw2 house style; wrote `stats413_hw3_code.Rmd` with Posit Cloud instructions.
- Compiled to `stats413_hw3.pdf` (8 pages) with pdflatex — clean.

## Checkpoint 04: Independent verification (second pass)
- Re-derived/recomputed everything with *different* methods and confirmed:
  - Q2.1: X is 219 × 6 (n = 213 + 6).
  - Q2.2: R²_SATV = 1 − 1/1.44 = 0.3056.
  - Q3: symbolic — dℓ/dσ̂² = (RSS − nσ̂²)/(2σ̂⁴) ⇒ σ̂²_MLE = RSS/n = (n−2)/n · σ̂²_OLS.
  - Q6: explicit hat matrix Σhᵢᵢ = 5 = p+1; max leverage = DC (0.4149);
    Cook's D via the *course* formula → DC = 0.1408, max = AK = 0.5850;
    VIF via explicit sub-model R² → Tax 1.01, Dlic 1.04, Income 1.13, logMiles 1.10;
    max |corr| = 0.296 (Income–logMiles). All match the draft.
- Q1/Q4/Q5 logic re-checked against the slides.
- **Status: COMPLETE — all checks passed, PDF rendered, figures embedded.**

## Checkpoint 05: Switch to professor's fuel2001.rda + lab code style
- **Trigger**: professor said the data URL is dead and provided `fuel2001.rda` (in hw3/).
- Loaded the actual `.rda` (51x7, row names = state codes, no `X` column) and re-ran the
  whole Q6 analysis. **The .rda is value-for-value identical to the data used before**
  (sorted columns match exactly), so every number is unchanged: R²=0.5105, DC leverage
  0.4149, Cook's D 0.1408, AK largest 0.585, all VIFs ≈1, max |corr| 0.296.
  (Note: a transient int32-overflow in a *check* script briefly showed wrong numbers;
  fixed by float-casting — R isn't affected since its `1000` is a double.)
- Rewrote the code in both the `.Rmd` and the PDF to match the lab files
  (`stats413_lab02`, `stats413_lab04`): `load("fuel2001.rda")`, `plot(lm, which=1/2,...)`,
  `hatvalues()`, `cooks.distance()`, `vif()`, `cor()`, and the lab's leverage-vs-Cook's
  `ggplot` with `geom_text(label = row.names(...))`.
- Swapped the 6.2 figure to the lab-style leverage-vs-Cook's scatter; updated run
  instructions (upload the `.rda` too; added a local VS Code section). Recompiled (9 pp).
- **Status: COMPLETE — re-verified, re-rendered.**

## Deliverables (in 1_assmt/hw3/)
- `stats413_hw3.pdf`  — main solution (the thing to read)
- `stats413_hw3.tex`  — LaTeX source
- `stats413_hw3_code.Rmd` — R Markdown for Q6 (+ Posit Cloud how-to)
- `hw3_formula_provenance.md` — every formula → Lecture + slide
- `figures/` — the four Q6 diagnostic plots
- (reusable) `1_assmt/HW_SOLUTION_WORKFLOW_PLAN.md`
