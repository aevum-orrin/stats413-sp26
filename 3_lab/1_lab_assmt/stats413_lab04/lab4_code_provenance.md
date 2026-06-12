# Lab 4 Code Provenance (Traceability)

This document records the source of **every** place that was filled in inside
`stats413_lab04_report.Rmd` — each tutorial demo, the tutorial LRT question, and
all 8 lab-assignment exercises. For each item it states:

- the **Lab 4 tutorial chunk** it was analogized from (the lab gives a direct
  worked example of nearly every required line), and/or a **prior lab** chunk,
- the **slide reference** for the underlying statistical concept / formula /
  threshold (Lab 4 discussion slides `Lab4_slides.pptx`, and the lecture slides
  in `2_slides/`).

Nothing here was invented: every code line mirrors a course-provided example,
and every reported conclusion uses a course-stated rule (VIF > 5, AIC lower is
better, Cook's distance > 1 is problematic, LRT requires nested models, etc.).

Line numbers refer to the completed `stats413_lab04_report.Rmd`.

---

## Tutorial

### Demo #1 — `vif(lm_salary3)`

```r
vif(lm_salary3)
```

- **Lab 4 tutorial analog:** `vif_example` chunk — `vif(lm_salary2)`. Identical
  call, only the stored model is swapped (`lm_salary2` → `lm_salary3`).
- **Slides:** Lab 4 slide 5 ("check multicollinearity by `vif()` function from
  the `car` package (VIF > 5)"). Lecture 10 slide 42 (`vif()` from the `car`
  package) and slide 41 (VIF > 5 rule of thumb). VIF formula on lecture 10 slide
  40: `VIF_i = 1 / (1 - R^2_i)`.

### Tutorial Question — "Is it appropriate to run this Likelihood Ratio Test?"

> Answer written: *No — the models are not nested.* `lm_salary3` uses `total` as
> a predictor, but `total` is not one of the predictors of `lm_salary2`
> (`expend, ratio, takers, verbal, math`). Even though `total = verbal + math`
> numerically, the predictor `total` itself does not appear in `lm_salary2`, so
> `lm_salary3` is not nested within `lm_salary2`.

- **Slides:** Lab 4 slide 7 ("We require one model to be nested inside the other
  (larger) model, which means all predictors used in the smaller model should
  all be present in the larger model" — and it poses exactly this "Q2: Is it
  appropriate to run this Likelihood Ratio Test?"). Lecture 13 slide 13 ("The
  nested model must be entirely contained in the larger model … have a predictor
  in common, but neither model is nested") and **slide 14** ("Transformed
  variables do matter … Model 2 with `log(X_2)` is NOT nested inside Model 1") —
  a combined/transformed predictor like `total = verbal + math` breaks nesting.
  Lecture 13 slide 26 notes such an LRT is invalid but "R will not throw an error
  message," which is why the tutorial chunk still printed output.

### Demo #2 — 5-fold CV (R = 10) on `lm_salary2`

```r
set.seed(1234)
cv5_salary2 <- cvFit(lm_salary2, data = sat, y = sat$salary,
                     cost = rmspe, K = 5, R = 10)
cv5_salary2
```

- **Lab 4 tutorial analog:** `cv_5fold_example` chunk — the same `cvFit(...)`
  call with `K = 5, R = 10` and `set.seed(1234)`, applied to `lm_salary3`. Only
  the model is swapped to `lm_salary2` (which is exactly what the Demo asks).
- **Slides:** Lab 4 slide 11 (`cvFit()`, k-fold CV, and that k-fold CV is random
  and requires `set.seed()`). Lecture 14 slide 4 (RMSPE cost), slide 18 (k-fold
  CV), slide 19 (k-fold CV is random → `set.seed`).

---

## Lab Assignment

### Exercise 1 — overparameterization & multicollinearity (`mtcars`)

```r
lm_mtcars <- lm(mpg ~ cyl + disp + hp + drat + wt + qsec, data = mtcars)
summary(lm_mtcars)
vif(lm_mtcars)
cor(mtcars[, c("cyl", "disp", "hp", "drat", "wt", "qsec")])
```

- **Lab 4 tutorial analogs:**
  - `lm(...)` + `summary(...)`: `overparameterization_example` /
    `updated_model_multicollinearity` chunks.
  - `vif(...)`: `vif_example` chunk.
  - `cor(...)` on a subset of columns: `correlation_example` chunk —
    `cor(sat[, c(1,2,4,5,6)])`. (Here columns are selected by name for clarity.)
- **Prior lab:** Lab 2 `storing_a_linear_model_example` / `summary` chunks
  establish `lm(response ~ p1 + p2 + ..., data=)` and `summary(model)`.
- **Reported reasoning:**
  - *Overparameterization → none.* Lecture 10 slide 13 (overparameterization
    shows up as `NA` / "(… not defined because of singularities)" coefficients)
    and slide 15 (summary). `summary(lm_mtcars)` returns an estimate for all six
    predictors (no `NA`), so there is no exact linear dependence → not
    overparameterized.
  - *Multicollinearity → yes.* Lecture 10 slide 41 (VIF > 5) and slide 44
    (detection summary: VIF > 5; |cor| > 0.9). Four predictors exceed VIF 5
    (`disp` 10.55, `cyl` 9.96, `wt` 7.18, `hp` 5.36); the correlation matrix
    corroborates (e.g. `cyl`–`disp` = 0.90). Lab 4 slide 5 lists `vif()` and
    `cor()` as the two checks.

### Exercise 2 — adjusted R-squared comparison (`Jurors`)

```r
lm_jurors1 <- lm(PctReport ~ Period, data = Jurors)
lm_jurors2 <- lm(PctReport ~ Period + Year, data = Jurors)
summary(lm_jurors1)
summary(lm_jurors2)
```

- **Lab 4 tutorial analog:** the report states "The adjusted R-squared can be
  found in the `summary()` output," and the `summary()` pattern is shown
  throughout (`overparameterization_example`, etc.).
- **Slides:** Lab 4 slide 6 (Adjusted R^2: "Use for comparing models with
  different numbers of predictors"). Lecture 13 slides 4–5 (R^2_adj formula and
  penalty for added predictors) and slide 9 ("adjusted R^2 is best used for model
  comparison"); slide 8 shows the worked "higher adjusted R^2 is preferred" logic.
- **Conclusion:** `lm_jurors2` (adj R^2 = 0.7073) > `lm_jurors1` (0.1755) → prefer
  `lm_jurors2`.

### Exercise 3 — AIC comparison (`Jurors`)

```r
lm_jurors3 <- lm(PctReport ~ Period * Year, data = Jurors)
AIC(lm_jurors2, lm_jurors3)
```

- **Lab 4 tutorial analog:** `AIC_example` chunk — `AIC(lm_salary3, lm_salary2)`.
  Same call, models swapped. The interaction model `Period * Year` uses the `*`
  operator taught in Lab 3 (`interactionTerm`).
- **Slides:** Lab 4 slide 8 (AIC; `AIC(model1, model2)`: the lower, the better;
  AIC does not require nested models). Lecture 13 slide 28 (AIC = −2ℓ + 2k),
  slide 30 (lower AIC preferred), slide 31 (`AIC()` to compare). The "preferred
  model from Exercise 2" is `lm_jurors2`, as the question instructs.
- **Conclusion:** `lm_jurors2` AIC 350.44 < `lm_jurors3` AIC 352.28 → prefer
  `lm_jurors2`.

### Exercise 4 — Likelihood Ratio Test (`Kids198`)

```r
lm_kids1 <- lm(Weight ~ Age, data = Kids198)
lm_kids2 <- lm(Weight ~ Age * Sex, data = Kids198)
anova(lm_kids1, lm_kids2, test = "LRT")
```

- **Lab 4 tutorial analog:** `LRT_example` chunk — `anova(lm_salary3,
  lm_salary2, test = "LRT")`, smaller model first. The interaction `Age * Sex`
  follows the Lab 3 `*` interaction syntax.
- **Validity of the LRT here:** `lm_kids1` (predictor: `Age`) is nested within
  `lm_kids2` (predictors: `Age`, `Sex`, `Age:Sex`) because every predictor of
  the smaller model is present in the larger one — Lab 4 slide 7; Lecture 13
  slide 12 (nested-model definition) and slide 16 (LRT requires nested models).
- **Slides:** Lecture 13 slides 17–19 (LRT hypotheses / `χ² = −2(ℓ₁ − ℓ₂)` /
  df = q − p) and slides 24–25 (`anova(small, large, test="LRT")`).
- **Conclusion:** LRT p-value ≈ 4.75e-08 < 0.05 → the interaction model
  `lm_kids2` significantly outperforms `lm_kids1`.

### Exercise 5 — Leverage vs Cook's Distance plot (`Kids198`)

```r
ggplot(mapping = aes(x = cooks.distance(lm_kids2),
                     y = hatvalues(lm_kids2))) +
  geom_text(aes(label = row.names(Kids198))) +
  labs(x = "Cook's Distance", y = "Leverage") +
  theme_bw()
```

- **Lab 4 tutorial analog:** `plot_of_leverage_vs_cooks_distance_example` chunk —
  exactly this `ggplot(mapping = aes(x = cooks.distance(model), y =
  hatvalues(model))) + geom_text(aes(label = row.names(data))) + labs(...) +
  theme_bw()` structure. Only the model (`lm_salary3` → `lm_kids2`) and the data
  used for row names (`sat` → `Kids198`) are swapped. Uses the preferred model
  from Exercise 4 (`lm_kids2`), as instructed.
- **Slides:** Lab 4 slide 9 (`hatvalues()` = leverage; `cooks.distance()` =
  Cook's distance combining leverage + influence; rule of thumb: Cook's distance
  > 0.5 is high, **> 1 is problematic**; problematic outlier = high leverage AND
  high influence). Lecture 11 slide 17 (Cook's distance thresholds), slide 14
  (high leverage + high influence = problematic), slide 21 (leverage vs Cook's
  distance plot).
- **Conclusion:** max Cook's distance ≈ 0.05 ≪ 0.5 (and ≪ 1) → no problematic
  outliers.

### Exercise 6 — 5-fold cross-validation, R = 100 (`diamonds`)

```r
set.seed(1234)
cv_diamonds1 <- cvFit(lm_diamonds1, data = diamonds, y = diamonds$Price,
                      cost = rmspe, K = 5, R = 100)
# ... cv_diamonds2, cv_diamonds3, cv_diamonds4 identical except the model ...
cv_diamonds1; cv_diamonds2; cv_diamonds3; cv_diamonds4
```

- **Lab 4 tutorial analog:** `cv_5fold_example` chunk — the `cvFit(object,
  data=, y=, cost=rmspe, K=5, R=...)` call with `set.seed(1234)`. Repeated once
  per candidate model; `set.seed(1234)` is kept at the top of the chunk as the
  question requires. The four models are the ones defined in the provided
  `diamond_models` chunk.
- **Slides:** Lab 4 slide 11 (`cvFit()`; k-fold is random → `set.seed`).
  Lecture 14 slide 4 (RMSPE), slide 5 ("choose the model with the lowest RMSPE"),
  slide 19 (k-fold randomness).
- **Conclusion:** lowest 5-fold RMSPE is `lm_diamonds2` (≈ 2160.7), vs 2953.7 /
  2185.9 / 2225.4 → prefer `lm_diamonds2`.

### Exercise 7 — LOOCV (`diamonds`)

```r
loocv_diamonds1 <- cvFit(lm_diamonds1, data = diamonds, y = diamonds$Price,
                         cost = rmspe, K = nrow(diamonds))
# ... loocv_diamonds2, loocv_diamonds3, loocv_diamonds4 ...
loocv_diamonds1; loocv_diamonds2; loocv_diamonds3; loocv_diamonds4
```

- **Lab 4 tutorial analog:** `LOOCV` chunk — `cvFit(..., K = nrow(sat))`. LOOCV
  is run by setting the number of folds equal to the number of rows; no
  `set.seed` is needed (LOOCV is deterministic).
- **Slides:** Lab 4 slide 11 (LOOCV as the K = N special case; LOOCV is *not*
  random, unlike k-fold — see slide 11's Q5). Lecture 14 slides 12–14 (LOOCV),
  slide 15 (LOOCV is "not random"), slide 20 (LOOCV is k-fold with K = n).
- **Conclusion:** lowest LOOCV RMSPE is `lm_diamonds2` (≈ 2156.3), vs 2939.5 /
  2175.4 / 2212.0 → prefer `lm_diamonds2` (agrees with Exercise 6).

### Exercise 8 — course feedback

- Free-response feedback question; no statistical content. A brief, sincere
  written reply was provided.

---

## Summary Table

| Item | Code | Lab 4 tutorial analog | Slide reference (concept) |
|---|---|---|---|
| Demo 1 | `vif(lm_salary3)` | `vif_example` | Lab4 s5; Lec10 s40–42 |
| Tutorial LRT Q | nested-model reasoning | `LRT_example` | Lab4 s7; Lec13 s12–14, 26 |
| Demo 2 | 5-fold CV on `lm_salary2` | `cv_5fold_example` | Lab4 s11; Lec14 s4,18,19 |
| Ex 1 | `lm`+`summary`+`vif`+`cor` (mtcars) | `overparameterization_example`, `vif_example`, `correlation_example` | Lab4 s5; Lec10 s13,15,41,44 |
| Ex 2 | adj R^2 via `summary` (Jurors) | (summary; adj R^2 note) | Lab4 s6; Lec13 s4–5,8,9 |
| Ex 3 | `AIC(lm_jurors2, lm_jurors3)` | `AIC_example` | Lab4 s8; Lec13 s28,30,31 |
| Ex 4 | `anova(..., test="LRT")` (Kids198) | `LRT_example` | Lab4 s7; Lec13 s12,16–19,24–25 |
| Ex 5 | leverage vs Cook's distance plot | `plot_of_leverage_vs_cooks_distance_example` | Lab4 s9; Lec11 s14,17,21 |
| Ex 6 | 5-fold CV R=100 (diamonds) | `cv_5fold_example` | Lab4 s11; Lec14 s4,5,19 |
| Ex 7 | LOOCV (diamonds) | `LOOCV` | Lab4 s11; Lec14 s12–15,20 |
| Ex 8 | written feedback | — | — |

*Abbreviations:* `Lab4 sN` = `Lab4_slides.pptx` slide N; `LecX sN` = Lecture X
ANNOTATED PDF, slide/page N (in `2_slides/`).
