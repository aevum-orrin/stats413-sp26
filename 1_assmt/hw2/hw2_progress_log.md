# HW2 Progress Log

## Checkpoint 01: Full Draft
- **Date**: 2026-05-24
- **Files**: checkpoints/checkpoint_01_full_draft.tex, checkpoint_01_full_draft.pdf, checkpoint_01_hw2_code.R
- **What was done**:
  - Created backup: hw2_ORIGINAL_BACKUP/
  - Wrote complete LaTeX solution for all 5 questions (stats413_hw2.tex)
  - Wrote R script for Q3 analysis (hw2_code.R)
  - Generated scatterplot (q3_1_scatterplot.png)
  - Compiled to PDF (8 pages)
  - Question 1 (NHL): 1.1-1.10, interaction model with categorical predictors
  - Question 2 (Diagnostics): 2.1-2.2, residual and Q-Q plot interpretation
  - Question 3 (Income): 3.1-3.5, SLR, one-sided test, interaction model, CI, Simpson's paradox
  - Question 4 (R² equivalency): algebraic proof F = R²/(1-R²) * (n-(p+1))/p
  - Question 5 (Blood Pressure): 5.1 CMF selection, 5.2 indicator squared = indicator
- **Status**: Full draft, not yet verified

## Checkpoint 02: Verified
- **Date**: 2026-05-24
- **Files**: checkpoints/checkpoint_02_verified.tex, checkpoint_02_verified.pdf
- **What was done**:
  - Cleaned up deliberation text in Q5.1 section
  - Ran independent verification script (test_output.txt)
  - All numeric answers verified:
    - Q1.10: Aaron Ekblad fitted value = 7.27
    - Q1.8: Slopes — C=0.55, D=0.08, LW=0.40, RW=0.27
    - Q1.9: H0: beta3 + 20*beta2 + 80*beta6 = 0
    - Q3.1: Income_hat = 25.2100 - 0.5172 * Education
    - Q3.2: t = -3.268, p = 0.0006, 90% CI = (-0.7279, -0.3066)
    - Q3.3: Non-Mill: 21.1297 + 0.3990*Edu; Mill: 12.9768 + 0.3131*Edu
    - Q3.4: 90% CI for interaction = (-0.4120, 0.2401), contains 0
- **Status**: COMPLETE - All tests passed

## Checkpoint 03: Added Q6 & Q7 (Lecture 8 & 9)
- **Date**: 2026-05-24
- **Files**: stats413_hw2.tex (updated), hw2_formula_provenance.md (updated), lab3_code_provenance.md (updated)
- **What was done**:
  - Discovered HW2 has 7 questions, not 5 — Q6 and Q7 were missing
  - Added Q6 (mtcars, log transformation of predictor):
    - Q6.1: For 10% increase in hp → Δmpg = β̂₁·log(1.10) = -10.764×0.09531 = -1.03 mpg
    - Q6.2: Answer = "Analyze the diagnostic plots (as well as the histograms)"
  - Added Q7 (log base 10 transformation):
    - Derived: for 1-unit increase in X, Y is multiplied by 10^β̂₁
    - Percentage change = (10^β̂₁ - 1) × 100%
  - Updated hw2_formula_provenance.md:
    - Fixed Q5.1: quadratic source corrected from "Lec5 Sl.17-18" to **Lec8 Sl.7-8**
    - Added Q6.1 provenance → Lec9 Sl.16, 18-19
    - Added Q6.2 provenance → Lec9 Sl.5, 32-33, 39
    - Added Q7 provenance → Lec9 Sl.22-25
    - Added Q2.2 supplementary note → Lec9 Sl.5 (fan shape)
  - Updated lab3_code_provenance.md:
    - Fixed Demo 5: log transformation reference corrected from "Lec5 Sl.17-19" to **Lec9 Sl.11**
    - Fixed Exercise 7: log interpretation corrected from "Lec5 Sl.18-19" to **Lec9 Sl.16, 18-19**
    - Added Demo 3 & Exercise 4: quadratic fit theory reference → **Lec8 Sl.7-9, 18**
- **Status**: Needs PDF recompilation (pdflatex not installed on this machine)
