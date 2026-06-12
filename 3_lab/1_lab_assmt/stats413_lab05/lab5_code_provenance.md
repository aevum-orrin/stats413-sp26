# Lab 05 Code Provenance

This document maps **every** filled-in code chunk and written answer in
`stats413_lab05_report.Rmd` to its source, so a reviewer can confirm nothing
was invented. Sources are: (a) another chunk in this lab's own tutorial,
(b) the Lab 5 discussion slides (`3_lab/2_lab_slides/Lab5_slides.pptx`,
15 slides), and (c) the lecture slide decks (`2_slides/Lecture NN - ...
ANNOTATED.pdf`; page numbers are PDF page indices).

Relevant lecture decks for this lab:

| Deck | Pages | Topics used here |
|---|---|---|
| Lecture 15 - Variable Selection | 18 | forward/backward/stepwise, `step()` |
| Lecture 16 - Shrinkage Methods | 20 | ridge, lasso, `glmnet`, `cv.glmnet`, lambda |
| Lecture 17 - Variance Violations | 33 | WLS, weights, `lm(, weights = )` |
| Lecture 18 - Logistic Regression I | 38 | `glm(family="binomial")`, odds, `predict` |
| Lecture 13 - Model Comparison | — | LRT requires nested models (cited in Lab 4 provenance, pp. 13–14) |

---

## Tutorial section

### Author field
- **Change**: `author: "Instructional Team"` → `author: "Tianlang Chen"`.
- **Source**: required by the Wrap-Up instructions ("Update the `author`
  field"); same convention as Labs 1–4.

### Demo #1 (`demo1`) — stepwise regression, full model → null model
```r
sw_model <- step(object = lm(mpg ~ ., data = mtcars),
                 scope = mpg ~ 1,
                 direction = "both",
                 trace = FALSE)
summary(sw_model)
```
- **Tutorial analog**: the `step_backward_elimination` chunk in this lab
  (identical `object`/`scope` for a full-model start; only `direction` changed
  from `"backward"` to `"both"`, exactly as the tutorial text instructs: "To
  run stepwise regression, we would simply change the `direction` argument to
  'both'").
- **Lecture source**: Lecture 15 p16 — "Stepwise Regression (Or Bi-directional
  Selection) ... Allows for forward and backward steps"; Lecture 15 p12 —
  backward start ("Start with the full model"). `step()` arguments: Lab 5
  slides, slide 4.
- **Comparison comment** (same model as backward elimination,
  `mpg ~ wt + qsec + am`): verified by computation (`verify_lab05.R` checks
  A1–A2); the possibility of agreement/disagreement is from Lecture 15 p17
  ("These methods often do not agree with each other") and Lab 5 slides,
  slide 7 ("they don't necessarily agree with each other").

### Demo #2a (`demo2a`) — lasso model
```r
lasso_model <- glmnet(x, y, alpha = 1)
```
- **Tutorial analog**: the `ridge_regression_model` chunk
  (`glmnet(x, y, alpha = 0)`), with `alpha = 1` for lasso.
- **Lecture source**: Lecture 16 p18 — `glmnet(model.matrix(...), mtcars$hp,
  alpha = 1)`; Lecture 16 p20 and Lab 5 slides, slide 8 — "alpha: 0 is ridge
  regression – L2 penalty; 1 is lasso regression – L1 penalty".

### Demo #2b (`demo2b`) — cross validation + plot
```r
set.seed(1234)        # already present in the template
cv_lasso <- cv.glmnet(x, y, alpha = 1)
plot(cv_lasso)
```
- **Tutorial analog**: the `ridge_regression_cross_validation` chunk
  (`cv.glmnet` + `plot`), with `alpha = 1`.
- **Lecture source**: Lecture 16 p19 — `cv.glmnet(...)$lambda.min`; Lab 5
  slides, slide 9 — "k-fold cross validation is random, therefore, we need to
  set.seed() to ensure the reproducibility".

### Demo #2c (`demo2c`) — optimal lambda + coefficients
```r
optimal_lasso_lambda <- cv_lasso$lambda.min
optimal_lasso_lambda
coef(lasso_model, optimal_lasso_lambda)
```
- **Tutorial analog**: the `optimal_lambda` and
  `optimal_coefficients_for_ridge_regression` chunks.
- **Lecture source**: Lecture 16 p19 shows this exact workflow on the same
  data and even the same value — `cv.glmnet(model.matrix(hp ~ ., data =
  mtcars), mtcars$hp, alpha = 1)$lambda.min` returns **3.446914**, then
  `coef(lasso.mod, 3.446914)` with `drat, wt, vs, am, gear` shrunk to `.`
  (exact zeros). Our knit reproduces 3.446914 and the same zeroed set.
- **Sparsity remark** (template text after the chunk): Lecture 16 p15 —
  lasso "Provides shrinkage and variable selection - Is most appropriate when
  we believe the effects are sparse".

### Demo #3 (`demo3`) — WLS for rateprof
```r
wls_rateprof <- lm(quality ~ easiness + raterInterest, data = rateprof,
                   weights = numRaters)
summary(wls_rateprof)
```
- **Tutorial analog**: the `wls_peas` chunk (`lm(..., weights = 1/SD^2)`),
  with the weight replaced by `numRaters` as the demo instructs.
- **Lecture source**: Lecture 17 p12 — the slide shows this **identical**
  model: `wls_prof <- lm(quality ~ easiness + raterInterest, data = Rateprof,
  weights = numRaters)` with the same estimates (easiness 0.51952,
  raterInterest 0.62269). Rationale (more raters → average is more precise →
  more information): Lecture 17 p11 and Lab 5 slides, slide 10.

### Demo #4 (`demo4`) — logistic regression with two predictors
```r
logistic_diabetes <- glm(diabetic ~ chol + age, data = diabetes,
                         family = "binomial")
summary(logistic_diabetes)
```
- **Tutorial analog**: the `logistic_regression_cholesterol` chunk
  (`glm(diabetic ~ chol, ...)`), with `+ age` added as instructed ("just use
  the `+` operator").
- **Lecture source**: Lecture 18 p27 — `glm(Result ~ Yards, data = SampleFG,
  family = "binomial")` + `summary()`; Lab 5 slides, slide 11.
- This definition also makes the template's three `error = T` chunks
  (`anova`, `logistic_regression_plot`, `fitted_value`) run cleanly
  (LRT p = 0.001351; predicted probability 0.5095578).

---

## Lab Assignment

### Exercise 1 — swiss, stepwise null → full
```r
swiss_stepwise1 <- step(object = lm(Fertility ~ 1, data = swiss),
                        scope = Fertility ~ Agriculture + Examination +
                          Education + Catholic + Infant.Mortality,
                        direction = "both",
                        trace = FALSE)
summary(swiss_stepwise1)
```
- **Tutorial analog**: `object_forward_selection` /
  `scope_forward_selection` / `step_forward_selection` chunks (null start,
  full-formula scope), with `direction = "both"` per Lecture 15 p16.
- **Answer** ("selects `Education`, `Catholic`, `Infant.Mortality`,
  `Agriculture`; `Examination` not chosen"): read directly from the
  `summary()` output; verified independently (check A7).

### Exercise 2 — swiss, stepwise full → null
```r
swiss_stepwise2 <- step(object = lm(Fertility ~ ., data = swiss),
                        scope = Fertility ~ 1,
                        direction = "both",
                        trace = FALSE)
summary(swiss_stepwise2)
```
- **Tutorial analog**: `step_backward_elimination` chunk (full start via
  `~ .`, null scope), with `direction = "both"` — i.e. the same construction
  as Demo #1 applied to `swiss`.
- **Answer** ("removes `Examination`; same final model as Ex 1, adjusted
  R-squared 0.6707; agreement not guaranteed in general — greedy
  algorithms"): model and adjusted R^2 read from the output (check A8);
  the greedy/no-guarantee caveat is Lecture 15 p4 & p17 ("These methods can
  disagree with one another ... do not guarantee the best model") and Lab 5
  slides, slide 7 ("They are all greedy algorithms and search for local
  optima").

### Exercise 3 — swiss lasso; lambda at which all slopes are 0
```r
y_swiss <- swiss$Fertility
x_swiss <- model.matrix(lm(Fertility ~ ., data = swiss))
swiss_lasso <- glmnet(x_swiss, y_swiss, alpha = 1)
coef(swiss_lasso, c(0.1, 1, 5, 8, 9, 10))
```
- **Tutorial analog**: `ridge_regression_data` chunk (`y <- ...; x <-
  model.matrix(...)`), `ridge_regression_coefficients` chunk (`coef(model,
  c(...))` over a vector of lambdas — the "test out various values"
  instruction), with `alpha = 1`.
- **Lecture source**: Lecture 16 p18 — `coef(lasso_model, c(0, 0.1, 1, 10,
  100))` with dots meaning "this beta_hat was shrunk to zero"; Lab 5 slides,
  slide 8 ("You can specify a vector of lambda values").
- **Answer** ("at approximately $\lambda = 9$ all slopes are 0; at
  $\lambda = 8$ only `Education` is still nonzero"): read from the printed
  coefficient matrix; verified by an integer scan (checks A9–A10; the lasso
  path's largest lambda is 8.203).

### Exercise 4 — swiss lasso, optimal lambda
```r
set.seed(1234)        # already present in the template
cv_swiss_lasso <- cv.glmnet(x_swiss, y_swiss, alpha = 1)
optimal_swiss_lambda <- cv_swiss_lasso$lambda.min
optimal_swiss_lambda
coef(swiss_lasso, optimal_swiss_lambda)
```
- **Tutorial analog**: Demo #2b/2c pattern (`cv.glmnet` → `$lambda.min` →
  `coef`), itself from the `ridge_regression_cross_validation` /
  `optimal_lambda` / `optimal_coefficients_for_ridge_regression` chunks.
- **Lecture source**: Lecture 16 p19 (`$lambda.min`, `coef(model, lambda)`);
  Lecture 16 p7 ("choose whichever minimizes RMSPE" — CV picks lambda);
  Lab 5 slides, slide 9.
- **Answer** ("optimal $\lambda \approx 0.1035$; no variables removed — all
  five slopes nonzero, values quoted from the output"): verified checks
  A11–A12.

### Exercise 5 — stopping, WLS quadratic model
```r
wls_stopping <- lm(distance ~ speed + I(speed^2), data = stopping,
                   weights = 1/speed)
summary(wls_stopping)
```
- **Tutorial analog**: `wls_peas` chunk (`lm(..., weights = ...)`); the
  quadratic mean function `distance ~ speed + I(speed^2)` is given by the
  template's own `OLS_model` chunk.
- **Weight derivation**: the tutorial states
  $Var(\varepsilon_i|X=x_i) = \sigma^2 / w_i$ (also Lecture 17 p3). The
  exercise assumes $Var(distance|speed) = speed \cdot \sigma^2$, so
  $\sigma^2/w_i = speed \cdot \sigma^2 \Rightarrow w_i = 1/speed_i$. (Note:
  Lecture 17 has no Var-proportional-to-x worked example; its worked weight
  choices are $1/[s.d.(y_i)]^2$, p8–9, and `numRaters`, p11–12 — the
  derivation here follows directly from the p3 formula.)
- **Answer** (all three WLS SEs smaller than OLS: 3.0990 vs 5.1027, 0.4206 vs
  0.5564, 0.0112 vs 0.0130): read from the two `summary()` outputs; verified
  checks A13–A14. The OLS-vs-WLS SE comparison format follows Lecture 17 p10
  (peas example compares the two summaries side by side).

### Exercise 6 — challenger, logistic on temp + prediction at 31 F
```r
logistic_temp <- glm(failed ~ temp, data = challenger, family = "binomial")
summary(logistic_temp)
```
```r
predict(logistic_temp, data.frame(temp = 31), type = "response")
```
- **Tutorial analog**: `logistic_regression_cholesterol` chunk (single
  continuous predictor) and `compute_a_fitted_value` chunk
  (`predict(model, data.frame(...), type = "response")`).
- **Lecture source**: Lecture 18 p27 (`glm(..., family = "binomial")`),
  Lecture 18 p33 (`predict(logistic_fg, data.frame(Yards = 40), type =
  "response")` → "Probability"); Lab 5 slides, slide 11.
- Output: predicted P(failure at 31 F) = 0.9996088 (check A15). No written
  answer is required by the template for this exercise.

### Exercise 7 — challenger, temp + pres, LRT
```r
logistic_challenger <- glm(failed ~ temp + pres, data = challenger,
                           family = "binomial")
anova(logistic_temp, logistic_challenger, test = "LRT")
```
- **Tutorial analog**: Demo #4 (two-predictor `glm`) and the tutorial's
  `anova` chunk (`anova(logistic_chol, logistic_diabetes, test = "LRT")` —
  "Because the second logistic regression model is nested within the first
  model, we can test the deviance").
- **Lecture source**: LRT for nested models — Lecture 13 (Model Comparison)
  pp. 13–14, as documented in the Lab 4 provenance; the models here are
  nested (`temp` ⊂ `temp + pres`), so the LRT is appropriate.
- **Answer** ("not a significant improvement: deviance 1.3436, p = 0.2464 >
  0.05; prefer `logistic_temp`"): read from the anova table (check A16). The
  "smaller model preferred when LRT is not significant" convention matches
  Lab 4 Exercise 4 phrasing.

### Exercise 8 — challenger, predictorEffects plot
```r
plot(predictorEffects(logistic_challenger), rescale.axis = FALSE, grid = TRUE)
```
- **Tutorial analog**: the `logistic_regression_plot` chunk
  (`plot(predictorEffects(logistic_diabetes), rescale.axis = FALSE,
  grid = TRUE)`) — identical call on the Exercise 7 model. The
  `rescale.axis = FALSE` argument is required by the exercise text.
- **Lecture source**: Lab 5 slides, slide 12 ("Multiple predictors: hold
  other predictors constant — predictorEffects(logistic_model)"). (Lecture 18
  itself contains no predictorEffects example; the function comes from this
  lab and its slides.)
- **Answer** ("`pres` does not seem significant: wide confidence band easily
  containing a flat line; consistent with the Exercise 7 LRT p = 0.2464;
  `temp` shows a clear decreasing relationship"): the plot is in the PDF; the
  supporting numbers are the Ex 7 LRT (check A16) and the Wald p-value for
  `pres` (0.2733 > 0.05, check A17).

---

## Summary table

| Item | Filled content | Tutorial analog (this lab) | Slide source |
|---|---|---|---|
| author | Tianlang Chen | Wrap-Up instructions | — |
| Demo 1 | `step(full, ~1, "both")` | `step_backward_elimination` | Lec15 p12, p16; Lab5 s4, s7 |
| Demo 2a | `glmnet(x, y, alpha = 1)` | `ridge_regression_model` | Lec16 p18, p20; Lab5 s8 |
| Demo 2b | seeded `cv.glmnet` + plot | `ridge_regression_cross_validation` | Lec16 p19; Lab5 s9 |
| Demo 2c | `lambda.min` (3.446914) + `coef` | `optimal_lambda`, `optimal_coefficients_...` | Lec16 p19 (same value); Lab5 s9 |
| Demo 3 | WLS `weights = numRaters` | `wls_peas` | Lec17 p11–12 (identical model); Lab5 s10 |
| Demo 4 | `glm(diabetic ~ chol + age, binomial)` | `logistic_regression_cholesterol` | Lec18 p27; Lab5 s11 |
| Ex 1 | stepwise null→full, swiss | `step_forward_selection` chunks | Lec15 p7, p16 |
| Ex 2 | stepwise full→null, swiss | `step_backward_elimination`, Demo 1 | Lec15 p4, p16–17; Lab5 s7 |
| Ex 3 | `swiss_lasso`, `coef` at λ grid | `ridge_regression_data`/`_coefficients` | Lec16 p15, p18; Lab5 s8 |
| Ex 4 | seeded CV, `lambda.min` = 0.1035 | Demo 2b/2c pattern | Lec16 p7, p19; Lab5 s9 |
| Ex 5 | WLS `weights = 1/speed` | `wls_peas` + template `OLS_model` | Lec17 p3 (formula), p10 (SE comparison) |
| Ex 6 | `logistic_temp` + `predict` at 31 F | `logistic_regression_cholesterol`, `compute_a_fitted_value` | Lec18 p27, p33; Lab5 s11 |
| Ex 7 | `logistic_challenger` + LRT | Demo 4 + tutorial `anova` chunk | Lec13 pp13–14 (nested LRT); Lec18 p27 |
| Ex 8 | `predictorEffects` plot | `logistic_regression_plot` | Lab5 s12 |

Every numeric value quoted in an answer was independently re-computed by
`verify_lab05.R` and recorded in `test_output.txt` (17/17 PASS), and its
presence in the knitted PDF was confirmed (14/14 PASS).
