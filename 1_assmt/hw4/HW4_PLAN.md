# HW4 Plan (Stats 413)

Follows the reusable workflow in `1_assmt/HW_SOLUTION_WORKFLOW_PLAN.md`, with the
**one change requested for HW4**:

> **No inline lecture citations in the PDF.** The LaTeX solution stays clean
> (statements + math + boxed answers, no "(Lec X, sl. Y)"). *All* lecture/lab
> provenance lives in a separate file: `hw4_formula_provenance.md`.

## Deliverables (in `1_assmt/hw4/`)
- `stats413_hw4.pdf` / `.tex` — the solution (clean, no citations)
- `stats413_hw4_code.Rmd` — R Markdown for the coding question (Q5) + run how-to
- `hw4_formula_provenance.md` — every formula/method → Lecture + slide (and lab code)
- `hw4_progress_log.md` — checkpoint log

## New lectures studied (the folder was updated)
- **Lec 14 – Cross Validation**: train/test, RMSE vs RMSPE, model comparison,
  LOOCV, k-fold. (Q1, Q5)
- **Lec 15 – Variable Selection**: all-subsets, forward, backward, stepwise
  (bi-directional). (Q2)
- **Lec 16 – Shrinkage Methods**: ridge `PRSS = RSS + λΣβ̂ⱼ²`,
  `β̂_ridge = (XᵀX + λI)⁻¹XᵀY`, biased. (Q3)
- **Lec 17 – Variance Violations**: weighted least squares, weighted means, weighted
  RSS. (Q4)
- **Lec 2 (end) – Gauss–Markov**: OLS is unbiased + linear (BLUE). (Q3 hint)
- **Lec 8 – Polynomials** / **Lec 9 – Log**: poly + log transforms. (Q5)

## Per-question approach
| Q | Topic | Plan | Lecture (→ provenance.md) |
|---|-------|------|------|
| 1 | LOOCV vs k-fold combinatorics | LOOCV = leave out every size-1 subset = C(n,1)=n. Exhaustive k-fold = leave out every size-(n/k) chunk = **C(n, n/k)** → "n choose n/k". | Lec 14 |
| 2 | Selection from a table of R²_adj | Trace each path (all-subsets = global max; forward = greedy add; backward = greedy drop; stepwise = bi-directional from null / from full). | Lec 15 |
| 3 | Ridge β̂ is biased | `E(β̂_ridge\|X) = (XᵀX+λI)⁻¹XᵀXβ = β − λ(XᵀX+λI)⁻¹β ≠ β`. Contrast OLS unbiasedness. | Lec 16 + Lec 2 (Gauss–Markov) |
| 4 | Two weighted-SS identities | Expand `(xᵢ−x̄_w)(yᵢ−ȳ_w)` and `(xᵢ−x̄_w)²`, use `Σwᵢxᵢ = x̄_w Σwᵢ`. | Lec 17 |
| 5 | Train/test RMSPE for 11 models (hybrid cars) | Build train/test from the provided logical; fit lmsrp~lmpg + poly(mpg, 1..10); compute test RMSPE; pick smallest. Lab-style R code. | Lec 14 (+ Lec 8, 9) |

## Q5 data + numerical note
- Data: `hybrid_car.csv` (153 cars) + `train_hybrid_car.csv` (107 train / 46 test).
- Computed in Python (statsmodels/numpy ≡ R's `lm`) and cross-checked with 3 methods.
- **Reproducible** RMSPE (all methods agree, match R): lmpg 0.434; poly 1–7 =
  0.449, 0.416, 0.417, 0.413, 0.403, **0.375**, 0.387. Minimum = **poly degree 6 ≈ 0.375**.
- **Degrees 8–10**: the raw design matrix is so ill-conditioned that the RMSPE is
  numerically unstable (varies by software) and clearly overfits — note this in the
  solution (R may even warn of singularities / NA coefficients).

## Workflow (same as HW3)
1. Read assignment → 2. Study lectures → 3. Provenance.md (citations) → 4. Draft `.tex`
(no citations) → 5. `.Rmd` for Q5 (lab style + Posit/VS Code how-to) → 6. **Verify
twice** (independently re-derive Q1–Q4, recompute Q5) → 7. Render PDF, place in `hw4/`.
