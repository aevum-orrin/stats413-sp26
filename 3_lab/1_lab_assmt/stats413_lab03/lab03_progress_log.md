# Lab 03 Progress Log

## Checkpoint 01: All Code Filled In
- **Date**: 2026-05-23
- **File**: checkpoints/checkpoint_01_all_code_filled.Rmd
- **What was done**:
  - Changed author to "Tianlang Chen"
  - Created backup: stats413_lab03_report_ORIGINAL_BACKUP.Rmd
  - Completed all 5 demos in the tutorial section:
    - Demo 1: relevel island to "Dream"
    - Demo 2: scatterplot of body mass vs flipper length by sex
    - Demo 3: quadratic fit for stopping distance
    - Demo 4: histogram of log(body weights)
    - Demo 5: log-log regression of brain weight vs body weight
  - Completed all 8 lab exercises:
    - Ex 1: scatterplot of height vs length by species with geom_smooth lines
    - Ex 2: interaction model lm_height; slopes: Bream=0.45027, Perch=0.29777, Pike=0.15600
    - Ex 3: scatterplot of weight vs length for perch (non-linear pattern observed)
    - Ex 4: quadratic fit lm_weight (t=10.458, p=1.72e-14)
    - Ex 5: scatterplot and histogram of ppgdp (right-skewed distribution)
    - Ex 6: histogram and scatterplot with log(ppgdp) transformation
    - Ex 7: log model lifeExpF ~ log(ppgdp); 10% increase -> 0.2783 years increase
    - Ex 8: residuals vs fitted plot; linearity and constant variance reasonably met
  - Completed the challenge exercise using emtrends()
- **Status**: Code filled, not yet tested/knitted

## Checkpoint 02: Tested and Knitted
- **Date**: 2026-05-23
- **File**: checkpoints/checkpoint_02_tested_and_knitted.Rmd, checkpoint_02_output.pdf
- **What was done**:
  - Installed pandoc (via Homebrew) and tinytex (via R) for knitting
  - Installed emmeans package
  - Successfully knitted to HTML (stats413_lab03_report.html)
  - Successfully knitted to PDF (stats413_lab03_report.pdf)
  - All 123 code chunks executed without errors
- **Status**: HTML and PDF generated successfully

## Checkpoint 03: Final Verified
- **Date**: 2026-05-23
- **File**: checkpoints/checkpoint_03_final.Rmd, checkpoint_03_final.pdf
- **What was done**:
  - Ran independent R verification script (test_output.txt)
  - All numeric answers verified:
    - Exercise 2 slopes match: Bream=0.45027, Perch=0.29777, Pike=0.15600
    - Exercise 4 test stat=10.458, p=1.72e-14
    - Exercise 7 result=0.2783 years for 10% GDP increase
    - Challenge emtrends results verified: all pairwise slope differences significant
  - Final PDF generated
- **Status**: COMPLETE - All tests passed

## Checkpoint 04: Provenance Corrections (Lecture 8 & 9 Integration)
- **Date**: 2026-05-24
- **File**: lab3_code_provenance.md (updated)
- **What was done**:
  - Re-examined all code provenance against newly uploaded Lecture 8 & 9 slides
  - **⚠️ Fixed 2 prior mis-attributions** (log content was wrongly attributed to Lecture 5):
    - Demo 5 额外参考: "Lec5 Sl.17-19" → **Lec9 Sl.11** (three forms of log transformation)
    - Exercise 7 对应关系: "Lecture 5 Slide 18" → **Lecture 9 Slide 19** (k% increase formula)
  - **Added 3 supplementary references** from Lecture 8 & 9:
    - Demo 3 额外参考 → **Lec8 Sl.7-9, 18** (quadratic CMF formula + `I()` syntax)
    - Exercise 4 对应关系 → **Lec8 Sl.7-9, 10** (quadratic CMF + hierarchy principle)
    - Exercise 7 更正标注 → **Lec9 Sl.16, 18-19** (Y ~ log(X) model + k% formula)
  - Updated summary table with all corrected references
  - Rmd answers and code: no changes needed — all were already correct
- **Status**: Provenance fully corrected; Rmd/PDF unchanged
