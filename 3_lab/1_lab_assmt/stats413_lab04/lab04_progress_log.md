# Lab 04 Progress Log

This log records what each checkpoint in `checkpoints/` contains, so that a
reviewer can revert to any stage (restore that `.Rmd` over
`stats413_lab04_report.Rmd`) and have work resume from there. Checkpoints are
ordered; later ones build on earlier ones.

Related files: `lab4_code_provenance.md` (source of every answer), `test_output.txt`
(verification record), `stats413_lab04_report_backup.Rmd` (untouched original).

## Checkpoint 00: Original
- **Date**: 2026-06-06
- **File**: `checkpoints/checkpoint_00_original.Rmd`
- **What it is**: A byte-identical copy of the untouched instructor template
  (`stats413_lab04_report_backup.Rmd`). Baseline for a full restart.
- **Status**: Untouched original.

## Checkpoint 01: Tutorial Filled
- **Date**: 2026-06-06
- **File**: `checkpoints/checkpoint_01_tutorial_filled.Rmd`
- **What was done**:
  - Set the `author` field to "Tianlang Chen".
  - **Demo #1**: `vif(lm_salary3)` (analogized from the `vif_example` chunk).
  - **Tutorial LRT question**: answered "not appropriate — the models are not
    nested" (`total` is not a predictor of `lm_salary2`; even though `total =
    verbal + math`, the predictor `total` itself is absent from `lm_salary2`).
  - **Demo #2**: 5-fold CV (`K = 5, R = 10`) on `lm_salary2` with `set.seed(1234)`
    (analogized from the `cv_5fold_example` chunk).
- **Status**: Tutorial section complete; assignment not yet started.

## Checkpoint 02: Assignment Filled
- **Date**: 2026-06-06
- **File**: `checkpoints/checkpoint_02_assignment_filled.Rmd`
- **What was done** — all 8 lab-assignment exercises (code + written answers):
  - **Ex 1** (mtcars): fit model, `summary()`, `vif()`, `cor()`. No
    overparameterization (no `NA` coefficients); multicollinearity present
    (`disp` 10.55, `cyl` 9.96, `wt` 7.18, `hp` 5.36 all VIF > 5).
  - **Ex 2** (Jurors): `lm_jurors1`, `lm_jurors2`; adjusted R^2 0.1755 vs 0.7073
    → prefer `lm_jurors2`.
  - **Ex 3** (Jurors): `lm_jurors3` interaction; AIC 350.44 vs 352.28 → prefer
    `lm_jurors2`.
  - **Ex 4** (Kids198): `lm_kids1`, `lm_kids2` (interaction); LRT p ≈ 4.75e-08
    → prefer `lm_kids2`.
  - **Ex 5** (Kids198): leverage vs Cook's distance plot for `lm_kids2`; max
    Cook's distance ≈ 0.05 → no problematic outliers (threshold > 1).
  - **Ex 6** (diamonds): 5-fold CV, R = 100; RMSPE 2953.7 / 2160.7 / 2185.9 /
    2225.4 → prefer `lm_diamonds2`.
  - **Ex 7** (diamonds): LOOCV; RMSPE 2939.5 / 2156.3 / 2175.4 / 2212.0 →
    prefer `lm_diamonds2`.
  - **Ex 8**: written course feedback.
  - Confirmed there are no remaining "Replace this text" placeholders (32 R chunks).
- **Status**: All code and answers filled; not yet knitted.

## Checkpoint 03: Tested and Knitted
- **Date**: 2026-06-06
- **Files**: `checkpoints/checkpoint_03_tested_knitted.Rmd`,
  `checkpoint_03_tested_knitted.pdf`
- **What was done**:
  - Installed the required packages (`car`, `cvTools`).
  - Knitted to PDF via `rmarkdown::render(output_format = "pdf_document")`.
  - All 32 code chunks executed with **zero errors**; produced a 17-page
    `stats413_lab04_report.pdf`.
- **Status**: Knits cleanly to PDF.

## Checkpoint 04: Final Verified
- **Date**: 2026-06-06
- **Files**: `checkpoints/checkpoint_04_final.Rmd`, `checkpoint_04_final.pdf`
- **What was done**:
  - Ran an independent verification script that re-computed every numeric value
    and compared it to the written answers — **all 16 checks PASS**
    (`test_output.txt`).
  - Re-knitted a second time; every key value was identical between the two
    knits (CV is deterministic thanks to `set.seed(1234)`).
  - Confirmed the PDF contains **no Chinese characters** and the author is
    "Tianlang Chen".
  - Wrote `lab4_code_provenance.md` mapping every chunk/answer to its tutorial
    analog and lecture/lab slide source.
- **Status**: COMPLETE — all tests passed; final PDF is `stats413_lab04_report.pdf`.
