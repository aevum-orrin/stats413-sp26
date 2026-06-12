# Lab 05 Progress Log

This log records what each checkpoint in `checkpoints/` contains, so that a
reviewer can revert to any stage (restore that `.Rmd` over
`stats413_lab05_report.Rmd`) and have work resume from there. Checkpoints are
ordered; later ones build on earlier ones.

Related files: `lab5_code_provenance.md` (source of every answer),
`test_output.txt` (verification record), `stats413_lab05_report_backup.Rmd`
(untouched original), `compute_answers.R` / `verify_lab05.R` (the scripts that
pre-computed and verified every numeric value).

## Checkpoint 00: Original
- **Date**: 2026-06-12
- **File**: `checkpoints/checkpoint_00_original.Rmd`
- **What it is**: A byte-identical copy of the untouched instructor template
  (`stats413_lab05_report_backup.Rmd`). Baseline for a full restart.
- **Status**: Untouched original.

## Checkpoint 01: Tutorial Filled
- **Date**: 2026-06-12
- **File**: `checkpoints/checkpoint_01_tutorial_filled.Rmd`
- **What was done**:
  - Set the `author` field to "Tianlang Chen".
  - **Demo #1**: stepwise regression on `mtcars` starting from the full model
    (`step(..., scope = mpg ~ 1, direction = "both")`, analogized from the
    `step_backward_elimination` chunk). Selects `wt + qsec + am` — the same
    model as backward elimination; noted in an in-chunk comment.
  - **Demo #2a/2b/2c**: lasso on `mtcars` (`hp` response): `glmnet(x, y,
    alpha = 1)`; seeded `cv.glmnet` + `plot()`; `lambda.min` (= 3.446914) and
    `coef()` at that lambda (analogized from the ridge chunks, alpha switched
    to 1 per the Lab 5 slides).
  - **Demo #3**: WLS `lm(quality ~ easiness + raterInterest, data = rateprof,
    weights = numRaters)` (analogized from the `wls_peas` chunk).
  - **Demo #4**: `logistic_diabetes <- glm(diabetic ~ chol + age, data =
    diabetes, family = "binomial")` + `summary()` (analogized from the
    `logistic_regression_cholesterol` chunk).
- **Status**: Tutorial section complete; assignment not yet started.

## Checkpoint 02: Assignment Filled
- **Date**: 2026-06-12
- **File**: `checkpoints/checkpoint_02_assignment_filled.Rmd`
- **What was done** — all 8 lab-assignment exercises (code + written answers):
  - **Ex 1** (swiss): stepwise null -> full; selects `Education`, `Catholic`,
    `Infant.Mortality`, `Agriculture` (`Examination` not chosen).
  - **Ex 2** (swiss): stepwise full -> null; removes `Examination` — same
    final model as Ex 1 (adjusted R^2 0.6707); noted agreement is not
    guaranteed in general (greedy algorithms).
  - **Ex 3** (swiss): `swiss_lasso` via `glmnet(..., alpha = 1)`; tested
    lambda = 0.1, 1, 5, 8, 9, 10; all slopes are 0 at approximately
    lambda = 9 (at lambda = 8 only `Education` remains nonzero).
  - **Ex 4** (swiss): seeded `cv.glmnet`; optimal lambda = 0.1035122; no
    variable removed (all 5 slopes nonzero at the optimum).
  - **Ex 5** (stopping): WLS quadratic model with `weights = 1/speed` (from
    Var(distance|speed) = speed * sigma^2 = sigma^2 / (1/speed)); all three
    WLS SEs smaller than OLS (3.0990 vs 5.1027, 0.4206 vs 0.5564,
    0.0112 vs 0.0130).
  - **Ex 6** (challenger): `logistic_temp` (`failed ~ temp`); predicted
    P(failure) at 31 F = 0.9996088.
  - **Ex 7** (challenger): `logistic_challenger` (`failed ~ temp + pres`);
    LRT deviance 1.3436, p = 0.2464 -> not a significant improvement; prefer
    `logistic_temp`.
  - **Ex 8** (challenger): `predictorEffects` plot; `pres` not significant
    (wide flat confidence band, consistent with Ex 7 p-value 0.2464).
  - Confirmed there are no remaining "Replace this text" placeholders
    (53 R chunks) and no Chinese characters.
- **Status**: All code and answers filled; not yet knitted.

## Checkpoint 03: Tested and Knitted
- **Date**: 2026-06-12
- **Files**: `checkpoints/checkpoint_03_tested_knitted.Rmd`,
  `checkpoint_03_tested_knitted.pdf`
- **What was done**:
  - Installed the required packages (`glmnet`, `effects`).
  - Knitted to PDF via `rmarkdown::render(output_format = "pdf_document")`.
  - All 53 code chunks executed with **zero errors**; produced a 22-page
    `stats413_lab05_report.pdf`.
- **Status**: Knits cleanly to PDF.

## Checkpoint 04: Final Verified
- **Date**: 2026-06-12
- **Files**: `checkpoints/checkpoint_04_final.Rmd`, `checkpoint_04_final.pdf`
- **What was done**:
  - Ran the independent verification script (`verify_lab05.R`) that re-computed
    every numeric value and compared it to the written answers — **all 17
    re-computation checks and all 14 PDF content checks PASS**
    (`test_output.txt`).
  - Re-knitted a second time; all 12 deterministic key values were identical
    between the two knits (every CV used in an answer is seeded with
    `set.seed(1234)` before `cv.glmnet` runs).
  - Confirmed the PDF contains **no Chinese characters** and the author is
    "Tianlang Chen".
  - Wrote `lab5_code_provenance.md` mapping every chunk/answer to its tutorial
    analog and lecture/lab slide source.
- **Status**: COMPLETE — all tests passed; final PDF is
  `stats413_lab05_report.pdf`.
