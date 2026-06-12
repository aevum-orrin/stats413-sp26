# STATS 413 Lab — General Completion Workflow (Reusable Plan)

This is a **generic, reusable plan** for completing any STATS 413 lab report
(`stats413_labNN_report.Rmd`). It was written while completing Lab 4 and is
intended to be copied for future labs (Lab 5, etc.) with only the lab number,
datasets, and topic list changed.

> Golden rule for every lab: **follow the course's own conventions, notation,
> formulas, and thresholds. Never invent statistics.** Every filled-in code
> chunk and every written answer must be traceable to (a) another chunk in the
> same lab tutorial, (b) a previous lab report, or (c) a specific lecture / lab
> slide. If a convention is uncertain, prefer the lab slides and lecture slides
> for that unit over outside knowledge.

---

## 0. Inputs and file map

For lab `NN`, the relevant files are:

| Purpose | Location |
|---|---|
| Target report (to be completed) | `stats413_labNN/stats413_labNN_report.Rmd` |
| Datasets | `stats413_labNN/*.csv`, `*.rda` |
| This lab's discussion slides | `3_lab/2_lab_slides/LabNN_slides.pptx` |
| Lecture slides | `2_slides/Lecture X - ... ANNOTATED*.pdf` |
| Prior lab reports (reference) | `stats413_lab01_report_ctlang.Rmd`, `stats413_lab02_report_ctlang.Rmd`, `stats413_lab03_report.Rmd`, `stats413_lab04_report.Rmd`, `stats413_lab05_report.Rmd` |

Tooling expected in the environment: R (`Rscript`), `pandoc`, `tinytex`
(LaTeX, for PDF), and the R packages the lab requires (install with
`install.packages()` if missing).

---

## 1. Understand the assignment (read-only)

1. Read the target `stats413_labNN_report.Rmd` end to end. Catalogue every
   place that must be filled:
   - **Demos** in the tutorial (code only, or code + short note).
   - **Exercises** in the assignment (code only / code + reported answer /
     answer only).
   - The `author` field in the YAML header.
2. Read the most recent completed prior lab report (e.g. Lab 3) — it is the
   closest model for tone, plot style (`labs()` + `theme_bw()`, `subtitle =
   "by <name>"`), and answer phrasing.
3. Extract this lab's `LabNN_slides.pptx` text (the slides usually state the
   exact thresholds and "is it appropriate?" questions that the tutorial asks).
   `unzip` the `.pptx` and read text from `ppt/slides/slideK.xml` (`<a:t>` tags).
4. Deep-read the lecture slides for this unit's topics to capture exact
   formulas, notation, and numeric thresholds, and to record **slide page
   numbers** for the provenance file. Fan these reads out in parallel when there
   are many lectures.

---

## 2. Set up backup, checkpoints, and log

1. **Backup** the untouched original: `stats413_labNN_report_backup.Rmd`
   (or `..._ORIGINAL_BACKUP.Rmd`). Confirm it is byte-identical to the original.
2. Create a `checkpoints/` folder. Plan a small number of logical checkpoints so
   a reviewer can revert to any stage and have work resume from there:
   - `checkpoint_00_original.Rmd` — untouched copy.
   - `checkpoint_01_tutorial_filled.Rmd` — author + all tutorial demos/questions.
   - `checkpoint_02_assignment_filled.Rmd` — all exercises (code + answers).
   - `checkpoint_03_tested_knitted.Rmd` (+ `.pdf`) — runs/knits cleanly.
   - `checkpoint_04_final.Rmd` (+ `.pdf`) — verified, final.
3. Maintain `labNN_progress_log.md` describing what each checkpoint did.

---

## 3. Compute every numerical answer first (independent R script)

Before writing prose answers, run a standalone R script (outside the Rmd) that
fits every model and prints every value the written answers need (adjusted
R-squared, AIC, LRT statistic + p-value, VIF, Cook's distance maxima, CV RMSPE,
etc.). Use the **exact** code (same `set.seed`, same chunk order) that the Rmd
will use, so the reported numbers match the knit output bit-for-bit. Inspect
dataset structure (`str()`) first to know which variables are factors vs numeric.

---

## 4. Fill in the Rmd

- Wrap every code answer in a proper chunk fence:
  ````
  ```{r chunk_label}
  # code here
  ```
  ````
  Reuse the existing chunk label/options that the template provides (e.g.
  `error = T`, `set.seed(1234)` lines that are already there) — do not delete them.
- **Analogize from the tutorial**: most demo/exercise code is a near-copy of a
  tutorial chunk with the dataset/variables swapped. Match the tutorial's style
  exactly (argument order, `theme_bw()`, labels, etc.).
- Code comments, when used, are in **English** and only where they add value.
- The entire deliverable (report, answers, all `.md` files, test logs) is in
  **English** — no Chinese anywhere in the submitted artifacts.
- Written answers state the conclusion AND cite the specific number/threshold
  that supports it, using the course's notation (e.g. `VIF > 5`, `AIC` lower is
  better, Cook's distance `> 1` is problematic, `$\hat{\beta}_1$`).
- Update the `author` field to the student's name and any plot `subtitle = "by
  <name>"` to match the prior labs.

---

## 5. Test and knit

1. Render to PDF (Gradescope wants a PDF):
   `Rscript -e 'rmarkdown::render("stats413_labNN_report.Rmd", output_format="pdf_document")'`
   (override the YAML at render time, matching how prior labs produced their PDF).
2. Confirm **zero chunk errors** and that the PDF is produced.
3. Re-run the independent verification script and check the printed values
   against the answers written in the Rmd.
4. Record everything in `test_output.txt` (what was tested, the values, PASS/FAIL).

---

## 6. Provenance (traceability)

Write `labNN_code_provenance.md` mapping **every** filled chunk and every written
answer to its source:
- which tutorial chunk it was analogized from (with line numbers),
- and/or which prior lab chunk,
- and/or which lecture/lab slide page and the exact formula/threshold there.
End with a summary table. This is what lets a reviewer confirm nothing was made up.

---

## 7. Deliverables checklist

- [ ] `stats413_labNN_report.Rmd` — fully completed, knits cleanly.
- [ ] `stats413_labNN_report.pdf` — final knitted PDF.
- [ ] `stats413_labNN_report_backup.Rmd` — untouched original copy.
- [ ] `checkpoints/` — checkpoint_00 … checkpoint_04 (+ PDFs).
- [ ] `labNN_progress_log.md` — checkpoint log.
- [ ] `labNN_code_provenance.md` — source of every answer/chunk.
- [ ] `test_output.txt` — test record with verified values.
