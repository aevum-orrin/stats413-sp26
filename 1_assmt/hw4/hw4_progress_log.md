# HW4 Progress Log

## Checkpoint 01: Research + provenance (new lectures studied)
- Folder had been updated with new lectures (Lec 16 Shrinkage, 17 Variance Violations,
  18 Logistic). Note: Lec 2–15 were temporarily "online-only" placeholders (VM couldn't
  parse them); read them via the host-side reader instead.
- Studied: Lec 14 (CV/LOOCV/k-fold/RMSPE), Lec 15 (variable selection: all-subsets,
  forward, backward, stepwise/bi-directional), Lec 16 (ridge), Lec 17 (WLS), end of
  Lec 2 (Gauss–Markov: OLS unbiased+linear), Lec 8/9 (poly/log).
- Recorded every formula + slide in `hw4_formula_provenance.md` (per request, the PDF
  itself carries NO inline citations).

## Checkpoint 02: Q5 computation + numerical due diligence
- Built train/test from the provided logical (107 train / 46 test). Fit lmsrp~lmpg plus
  poly(mpg, 1..10); computed out-of-sample RMSPE in Python (≡ R's lm).
- Cross-checked with 3 methods (SVD lstsq, statsmodels, QR-standardized): degrees 1–7
  and lmpg agree exactly (reproducible, match R); degrees 8–10 DIVERGE between methods
  (raw design matrix is catastrophically ill-conditioned → not reliably reproducible,
  overfit). Could not install R in the sandbox (no root) to get exact 8–10 values.
- Reproducible minimum: **poly(mpg, 6) = 0.375**. Documented the high-degree instability
  as a caveat in the solution.

## Checkpoint 03: Draft (clean PDF) + Rmd + render
- Wrote `stats413_hw4.tex` (Q1–Q5, boxed answers, full derivations, NO lecture citations)
  and `stats413_hw4_code.Rmd` (lab-style R, Posit/VS Code how-to). Generated the Q5 RMSPE
  figure. Compiled to `stats413_hw4.pdf` (6 pages).

## Checkpoint 04: Independent verification (second pass)
- Q1: combinatorial reasoning (LOOCV = C(n,1)=n ⇒ exhaustive k-fold = C(n, n/k)).
- Q2: re-ran all 5 selection algorithms programmatically from the R²_adj table:
  2.1 {X1,X4}=0.73, 2.2 {X1,X2,X3}=0.59, 2.3 {X1,X4}=0.73, 2.4 {X1,X3}=0.69,
  2.5 {X1,X4}=0.73. ✓ (match the PDF)
- Q3: verified numerically (XᵀX+λI)⁻¹XᵀX = I − λ(XᵀX+λI)⁻¹ (max diff 0.0) and
  bias = −λ(XᵀX+λI)⁻¹β ≠ β. ✓
- Q4: both weighted-SS identities simplify to 0 symbolically (sympy). ✓
- Q5: reproducible min = poly degree 6 (0.375). ✓
- **Status: COMPLETE — verified, rendered (6 pp).**

## Deliverables (in 1_assmt/hw4/)
- `stats413_hw4.pdf` / `.tex` — solution (clean, no inline citations)
- `stats413_hw4_code.Rmd` — R Markdown for Q5 (+ Posit/VS Code how-to)
- `hw4_formula_provenance.md` — all lecture/slide citations
- `HW4_PLAN.md`, `hw4_progress_log.md`, `figures/q5_rmspe.png`
