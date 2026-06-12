# HW2 公式溯源 (Formula Provenance)

本文件详细记录 `stats413_hw2.tex` 中每道题每个公式的出处，精确到第几个 Lecture slides 的第几页(slide number)。所有公式均来自课程 slides，未自行编造。

---

## Question 1 — NHL (Categorical Predictors + Interactions)

### Q1.1: Overall CMF with indicators and interactions

**用到的公式：**
$$E(Y \mid X) = \beta_0 + \beta_1 X_1 + \beta_2 X_2 + \beta_3 I_D + \beta_4 I_{LW} + \beta_5 I_{RW} + \beta_6 X_2 I_D + \beta_7 X_2 I_{LW} + \beta_8 X_2 I_{RW}$$

**出处：**
- **Lecture 6 (Categorical Predictors), Slide 6-7**: 定义了 indicator variable（指标变量）的概念：$I = 1$ if condition, $I = 0$ otherwise。Slide 7 给出了 CMF 加入 indicator 的形式：$E(Y|X) = \beta_0 + \beta_1 X + \beta_2 I$。
- **Lecture 6, Slide 9-10**: Reference category 的概念——R output 中不显示 reference group 的 indicator，其他 group 相对于 reference 显示。
- **Lecture 7 (Interactions), Slide 3-5**: Interaction term 的定义：$E(Y|X) = \beta_0 + \beta_1 X + \beta_2 I + \beta_3 (X \cdot I)$。Slide 5 展示了 interaction model 如何让不同 group 有不同 slopes。
- **Lecture 7, Slide 8-10**: 将 interaction 扩展到多 group 的情况（多个 indicator × 连续变量），即本题模型 `lm(G ~ Age + GP * Pos)` 的结构。

**Slides 原文对应：**
- Lec6 Slide 7: $E(Y|X) = \beta_0 + \beta_1 X + \beta_2 I$ (equal slopes / parallel lines model)
- Lec7 Slide 3: $E(Y|X) = \beta_0 + \beta_1 X + \beta_2 I + \beta_3 (X \cdot I)$ (interaction / different slopes model)

### Q1.1 各 position 的 CMF（代入 indicator 值）

**出处：**
- **Lecture 7, Slide 5-6**: 展示了如何将 indicator 代入 0/1 得到各 group 的 separate CMF。例如 Group 0: $E(Y) = \beta_0 + \beta_1 X$；Group 1: $E(Y) = (\beta_0 + \beta_2) + (\beta_1 + \beta_3) X$。
- **Lecture 6, Slide 8**: parallel lines model 下各 group 的 CMF 推导。

### Q1.2: $R^2$ 的定义

**用到的公式：**
$$R^2 = \frac{SS_{Model}}{SS_{Total}}$$

**出处：**
- **Lecture 5 (Model Fit), Slide 6-7**: 定义 $R^2 = SS_{Model}/SS_{Total} = 1 - SS_{Error}/SS_{Total}$。Slide 7 给出 $R^2$ 的含义："the proportion of variance in Y explained by the model"。

### Q1.3: Reference Category

**出处：**
- **Lecture 6, Slide 9-10**: Reference category 是 R output 中未出现 indicator 的那个 group。alphabetically first by default。

### Q1.4: Interaction coefficient 的 hypothesis test

**用到的公式：**
$$H_0: \beta_8 = 0 \quad \text{vs.} \quad H_a: \beta_8 \neq 0$$

**出处：**
- **Lecture 3 (Regression Inference), Slide 5-6**: Individual predictor t-test: $H_0: \beta_j = 0$ vs $H_a: \beta_j \neq 0$，$t = \hat{\beta}_j / SE(\hat{\beta}_j)$。
- **Lecture 7, Slide 11-12**: Testing $H_0: \beta_3 = 0$ (interaction coefficient = 0) 等价于 testing 两 group 的 slopes 是否相同。

**Slides 原文对应：**
- Lec3 Slide 5: $t = \frac{\hat{\beta}_j - \beta_{j,0}}{SE(\hat{\beta}_j)}$（general form, here $\beta_{j,0} = 0$）
- Lec7 Slide 11: "Testing $H_0: \beta_3 = 0$ vs $H_a: \beta_3 \neq 0$. If we reject, the slopes are different."

### Q1.5: Individual predictor t-test for Age

**用到的公式：**
$$H_0: \beta_1 = 0 \quad \text{vs.} \quad H_a: \beta_1 \neq 0$$

**出处：**
- **Lecture 3, Slide 5-6**: 同上，individual predictor two-sided t-test。

### Q1.6: Testing interaction for D vs C

**出处：**
- **Lecture 7, Slide 11-12**: $\beta_6$ (GP:PosD coefficient) tests whether the slope for D differs from the slope for the reference (C)。

### Q1.7: Testing a linear combination $\beta_2 + \beta_6 = 0$

**用到的公式：**
$$H_0: \beta_2 + \beta_6 = 0 \quad \text{vs.} \quad H_a: \beta_2 + \beta_6 \neq 0$$

**出处：**
- **Lecture 3, Slide 14-16**: Testing linear combinations of coefficients. Slide 14 引入 $H_0: c_0\beta_0 + c_1\beta_1 + \ldots = d$ 的 general form。Slide 15-16 给出 $t = \frac{\hat{L} - d}{SE(\hat{L})}$ 以及如何从 vcov matrix 计算 SE。
- **Lecture 7, Slide 13**: 在 interaction model 下，testing 某个 group 的 slope = 0 需要 test linear combination（如 $\beta_2 + \beta_6 = 0$），不能直接从 output 读出。

**Slides 原文对应：**
- Lec3 Slide 14: $H_0: L = d$ where $L = c_0\beta_0 + c_1\beta_1 + \ldots + c_p\beta_p$
- Lec3 Slide 15: $t = \frac{\hat{L} - d}{SE(\hat{L})}$

### Q1.8: Estimated slopes for each position

**出处：**
- **Lecture 7, Slide 5-6**: 各 group 的 slope = reference slope + interaction coefficient。即 slope for D = $\hat{\beta}_2 + \hat{\beta}_6$, slope for LW = $\hat{\beta}_2 + \hat{\beta}_7$, etc.

### Q1.9: Setting two CMFs equal → linear constraint

**用到的推导：**
$$E(G|C, GP=60) = E(G|D, GP=80) \implies \beta_3 + 20\beta_2 + 80\beta_6 = 0$$

**出处：**
- **Lecture 7, Slide 5-6**: 写出各 group 的 CMF，然后代入具体 X 值。
- **Lecture 3, Slide 14**: 通过设 CMF 相等来推导 null hypothesis 的 linear combination form。

### Q1.10: Fitted value calculation

**用到的公式：**
$$\hat{y}_i = \hat{\beta}_0 + \hat{\beta}_1 x_{i1} + \hat{\beta}_2 x_{i2} + \ldots$$

**出处：**
- **Lecture 1 (SLR), Slide 24**: Fitted value $\hat{y}_i = \hat{\beta}_0 + \hat{\beta}_1 x_i$ (SLR case)
- **Lecture 2 (MLR), Slide 14**: Fitted value $\hat{y}_i = \hat{\beta}_0 + \hat{\beta}_1 x_{i1} + \hat{\beta}_2 x_{i2} + \ldots + \hat{\beta}_p x_{ip}$ (MLR case)

**Slides 原文对应：**
- Lec1 Slide 27: True Model: $E(Y|X=x) = \beta_0 + \beta_1 x$; Fitted Value: $\hat{y}_i = \hat{\beta}_0 + \hat{\beta}_1 x_i$; Residual: $\hat{\varepsilon}_i = y_i - \hat{y}_i$
- Lec2 Slide 14: CMF: $E(Y|X) = \beta_0 + \beta_1 X_1 + \beta_2 X_2 + \ldots + \beta_p X_p$; Fitted Value: $\hat{y}_i = \hat{\beta}_0 + \hat{\beta}_1 x_{i1} + \ldots + \hat{\beta}_p x_{ip}$

---

## Question 2 — Diagnostic Plots

### Q2.1 & Q2.2: Residual plot + Q-Q plot interpretation

**出处：**
- **Lecture 4 (Assumptions and Diagnostics), Slide 3-4**: 四大假设: (1) Linearity, (2) Independence, (3) Constant Variance (Homoscedasticity), (4) Normality。
- **Lecture 4, Slide 6-8**: Residuals vs Fitted plot 的解读方法。Slide 7: random scatter → assumptions met; fan shape → non-constant variance; curve → non-linearity。
- **Lecture 4, Slide 10-12**: Q-Q plot 的解读方法。Slide 11: points on diagonal → normality met; tail deviations → heavy/light tails; systematic curve → skewness。
- **补充 (Lecture 9, Slide 5)**: Q2.2 的 "fan shape" 现象在 Lecture 9 中被专门讨论——"When the residuals versus fitted values plot exhibits a pattern that 'fans out', then a log transformation may be helpful." 虽然 Q2 只要求描述假设是否满足，但 fan shape 的解决方案（log transformation）来自 Lecture 9。

**Slides 原文对应：**
- Lec4 Slide 3: "Linearity: $E(Y|X) = X\beta$"; "Independence"; "Constant Variance: $Var(\varepsilon_i | X) = \sigma^2$"; "Normality: $\varepsilon | X \sim N(0, \sigma^2 I)$"
- Lec4 Slide 7: Residual plot — "Look for patterns. A good residual plot shows random scatter."
- Lec4 Slide 11: Q-Q plot — "If the points fall along the diagonal line, normality is reasonable."

---

## Question 3 — Predicting Income

### Q3.1: SLR model $\widehat{Income} = \hat{\beta}_0 + \hat{\beta}_1 \cdot Education$

**用到的公式：**
$$E(Y | X = x) = \beta_0 + \beta_1 x$$
$$\hat{y} = \hat{\beta}_0 + \hat{\beta}_1 x$$

**出处：**
- **Lecture 1, Slide 11**: CMF for SLR: $E(Y|X=x) = \mu_{Y|X} = \beta_0 + \beta_1 X$
- **Lecture 1, Slide 13**: SLR model summary: $E(Y|X=x) = \beta_0 + \beta_1 x$, $Var(Y|X=x) = \sigma^2$
- **Lecture 1, Slide 24**: Fitted model: $\hat{y} = \hat{\beta}_0 + \hat{\beta}_1 X$

**Slides 原文对应：**
- Lec1 Slide 11: $E(Y|X=x) = \mu_{Y|X} = \beta_0 + \beta_1 X$ (handwritten: $\beta_0$ is y-intercept, $\beta_1$ is slope)
- Lec1 Slide 13: $E(Y|X=x) = \beta_0 + \beta_1 x$ (CENTER), $Var(Y|X=x) = \sigma^2$ (SPREAD)

### Q3.2: One-sided t-test and 90% CI

**用到的公式：**

1. t-statistic:
$$t = \frac{\hat{\beta}_1 - \beta_{1,0}}{SE(\hat{\beta}_1)}$$

2. p-value (left-tailed):
$$p = P(t_{n-2} \leq t_{obs})$$

3. Confidence interval:
$$\hat{\beta}_1 \pm t^* \cdot SE(\hat{\beta}_1)$$

**出处：**
- **Lecture 3, Slide 5**: General t-test formula: $t = \frac{\hat{\beta}_j - \beta_{j,0}}{SE(\hat{\beta}_j)}$
- **Lecture 3, Slide 8-9**: One-sided test procedures. Slide 8: Left-tailed test ($H_a: \beta_j < \beta_{j,0}$): p-value = $P(T < t)$ = area to the left. Slide 9: summary table of one-sided and two-sided p-value calculations.
- **Lecture 3, Slide 11-12**: Confidence interval formula: $\hat{\beta}_j \pm t^* \cdot SE(\hat{\beta}_j)$ where $t^*$ is the critical value from $t_{n-(p+1)}$ for the desired confidence level.

**Slides 原文对应：**
- Lec3 Slide 5: $t = \frac{\hat{\beta}_j - \beta_{j,0}}{SE(\hat{\beta}_j)}$ with $t \sim t_{n-(p+1)}$ under $H_0$
- Lec3 Slide 8: Left-tailed: $H_a: \beta_j < \beta_{j,0}$, p-value = $P(T \leq t)$
- Lec3 Slide 12: CI: $\hat{\beta}_j \pm t^*_{n-(p+1)} \cdot SE(\hat{\beta}_j)$

### Q3.3: Interaction model with indicator variable

**用到的公式：**
$$E(Y|X) = \beta_0 + \beta_1 X_{Edu} + \beta_2 I_{Mill} + \beta_3 X_{Edu} \cdot I_{Mill}$$

Non-Millennials ($I_{Mill} = 0$): $E(Y) = \beta_0 + \beta_1 X_{Edu}$

Millennials ($I_{Mill} = 1$): $E(Y) = (\beta_0 + \beta_2) + (\beta_1 + \beta_3) X_{Edu}$

**出处：**
- **Lecture 7, Slide 3**: $E(Y|X) = \beta_0 + \beta_1 X + \beta_2 I + \beta_3 (X \cdot I)$
- **Lecture 7, Slide 5-6**: 代入 $I=0$ 和 $I=1$ 得到两个 group 的 separate CMF。Group 0: $E(Y) = \beta_0 + \beta_1 X$; Group 1: $E(Y) = (\beta_0 + \beta_2) + (\beta_1 + \beta_3) X$。

**Slides 原文对应：**
- Lec7 Slide 3: $E(Y|X) = \beta_0 + \beta_1 X + \beta_2 I + \beta_3 (X \cdot I)$
- Lec7 Slide 5: Group 0 (I=0): slope = $\beta_1$; Group 1 (I=1): slope = $\beta_1 + \beta_3$

### Q3.4: 90% CI for interaction coefficient

**用到的公式：**
$$\hat{\beta}_3 \pm t^*_{n-(p+1), 0.05} \cdot SE(\hat{\beta}_3)$$

**出处：**
- **Lecture 3, Slide 12**: CI formula $\hat{\beta}_j \pm t^* \cdot SE(\hat{\beta}_j)$
- **Lecture 7, Slide 11**: $\beta_3 = 0$ implies equal slopes; CI containing 0 → fail to reject equal slopes.

### Q3.5: Simpson's Paradox

**出处：**
- **Lecture 7, Slide 15-17**: Simpson's paradox — the direction of an association can reverse when a confounding variable is accounted for. Slide 16-17 给出了 Simpson's paradox 的具体例子和解释。

**Slides 原文对应：**
- Lec7 Slide 15: "Simpson's Paradox: The direction (or strength) of an association can change when controlling for a third variable."

---

## Question 4 — $R^2$ and $F$ Equivalency Proof

**用到的公式：**

Given:
$$R^2 = \frac{SS_{Model}}{SS_{Total}}, \quad F = \frac{MS_{Model}}{MS_{Error}} = \frac{SS_{Model}/p}{SS_{Error}/(n-(p+1))}$$

Prove:
$$F = \frac{R^2}{1-R^2} \cdot \frac{n-(p+1)}{p}$$

**出处：**
- **Lecture 5, Slide 3-5**: $SS_{Total} = SS_{Model} + SS_{Error}$. Slide 4: $SS_{Total} = \sum(y_i - \bar{y})^2$, $SS_{Model} = \sum(\hat{y}_i - \bar{y})^2$, $SS_{Error} = \sum(y_i - \hat{y}_i)^2$.
- **Lecture 5, Slide 6-7**: $R^2 = SS_{Model}/SS_{Total}$; also $R^2 = 1 - SS_{Error}/SS_{Total}$.
- **Lecture 5, Slide 12-13**: F-test formula. Slide 12: ANOVA table with $MS_{Model} = SS_{Model}/p$, $MS_{Error} = SS_{Error}/(n-(p+1))$. Slide 13: $F = MS_{Model}/MS_{Error}$.
- **Lecture 5, Slide 15**: 直接给出 equivalency: $F = \frac{R^2/p}{(1-R^2)/(n-(p+1))}$

**Slides 原文对应：**
- Lec5 Slide 4: $SS_{Total} = SS_{Model} + SS_{Error}$
- Lec5 Slide 6: $R^2 = SS_{Model} / SS_{Total}$
- Lec5 Slide 12: ANOVA table: $F = \frac{SS_{Model}/p}{SS_{Error}/(n-p-1)}$
- Lec5 Slide 15: $F = \frac{R^2/p}{(1-R^2)/(n-p-1)}$

**证明步骤逻辑：**
从 $R^2 = SS_{Model}/SS_{Total}$ 出发 → $SS_{Model} = R^2 \cdot SS_{Total}$, $SS_{Error} = (1-R^2) \cdot SS_{Total}$ → 代入 $F$ 公式中 $SS_{Model}/SS_{Error}$ 得到 $R^2/(1-R^2)$ → 乘以 $(n-(p+1))/p$ 完成证明。全部步骤均为 Lecture 5 slides 中 $R^2$ 和 $F$ 定义的代数推导。

---

## Question 5 — Blood Pressure (CMF Selection + $I^2 = I$)

### Q5.1: Selecting the correct CMF

**用到的公式：**
$$E(Y_{bp} \mid X) = \beta_0 + \beta_1 X_{age} + \beta_2 X_{BMI} + \beta_3 X_{BMI}^2 + \beta_4 I_{TypeI} + \beta_5 I_{TypeII}$$

**出处：**
- **Lecture 6, Slide 6-7**: Indicator variable for categorical predictor with multiple groups — k groups need k-1 indicators. Diabetes has 3 groups (None, Type I, Type II) → 2 indicators.
- **Lecture 6, Slide 8**: Adding indicators as main effects (no interaction) → parallel lines / equal slopes model.
- **Lecture 7, Slide 3**: 如果 diabetes 不影响 slopes → 不需要 interaction terms → 只用 main effects。
- **Lecture 8 (Polynomials), Slide 7-8**: ⚠️ **更正** — Quadratic fit 公式的正确出处！Slide 7: "Include a quadratic term for the predictor variable" — $E(Y|X) = \beta_0 + \beta_1 X_1 + \beta_2 X_2$ (where $X_2 = X_1^2$)。Slide 8: 完整公式 $E(Y|X) = \beta_0 + \beta_1 X + \beta_2 X^2$，以及 testing $H_0: \beta_2 = 0$ vs $H_a: \beta_2 \neq 0$。
- **Lecture 8, Slide 10**: "If the p-value of the quadratic term is significant, we will keep the intercept term ($\beta_0$) and the linear term ($\beta_1$) in the model — *Regardless* of whether they are statistically significant."

**Slides 原文对应：**
- Lec8 Slide 7: $E(Y|X) = \beta_0 + \beta_1 X_1 + \beta_2 X_2$ (quadratic fit, still linear in $\beta_j$ coefficients)
- Lec8 Slide 8: $E(Y|X) = \beta_0 + \beta_1 X + \beta_2 X^2$; $H_0: \beta_2 = 0$ vs $H_a: \beta_2 \neq 0$

**逻辑：**
- Age → linear relationship → $\beta_1 X_{age}$ (Lec1 Slide 11: SLR model)
- BMI → curved relationship → $\beta_2 X_{BMI} + \beta_3 X_{BMI}^2$ (Lec8 Slide 7-8: quadratic fit)
- Diabetes → 3 groups, no interaction → $\beta_4 I_{TypeI} + \beta_5 I_{TypeII}$ (Lec6 Slide 6-8: indicators as main effects)

### Q5.2: Indicator squared equals indicator ($I^2 = I$)

**用到的公式：**
$$I^2 = I \quad \text{because } 0^2 = 0, \; 1^2 = 1$$

**出处：**
- **Lecture 7, Slide 18-19**: 直接讨论了 $I^2 = I$ 的性质。Slide 18: "What happens when we include $I^2$ in the model?" Slide 19: "$I$ takes values 0 or 1. $0^2 = 0$ and $1^2 = 1$. So $I^2 = I$. The squared term is identical to the original indicator — perfectly collinear."

**Slides 原文对应：**
- Lec7 Slide 18-19: $I \in \{0, 1\}$ → $I^2 = I$ → perfect collinearity → no new information

---

## Question 6 — mtcars (Log Transformation of Predictor)

### Q6.1: Interpreting log-transformed predictor for 10% increase

**用到的公式：**

Model: $E(Y|X) = \beta_0 + \beta_1 \log(X)$

For a $k\%$ increase in $X$:
$$\Delta \hat{Y} = \hat{\beta}_1 \cdot \log\!\left(1 + \frac{k}{100}\right)$$

For 10% increase: $\Delta \hat{Y} = \hat{\beta}_1 \cdot \log(1.10)$

**出处：**
- **Lecture 9 (Log Transformations), Slide 16**: "Log Transforming a Predictor" — Model: $E(Y|X) = \beta_0 + \beta_1 \log(X)$。Original interpretation: "For a 1-unit increase in $\log(X)$, we would estimate an average increase of $\hat{\beta}_1$ in $Y$." 然后问 "Can we interpret this as a change in $X$ (instead of $\log(X)$)?"
- **Lecture 9, Slide 17**: 给出 log properties: $\log(xy) = \log(x) + \log(y)$, $\log(x/y) = \log(x) - \log(y)$, $\exp(a) = e^a$, $\log(e^a) = a$。
- **Lecture 9, Slide 18-19**: 推导 formal interpretation。Slide 19 给出：
  - For a 1% increase in $X$ → $\hat{\beta}_1 \cdot \log(1.01)$
  - For a 10% increase in $X$ → $\hat{\beta}_1 \cdot \log(1.10)$
  - For a 100% increase in $X$ → $\hat{\beta}_1 \cdot \log(2)$
- **Lecture 9, Slide 20-21**: Taylor series approximation — $\log(1 + k/100) \approx k/100$ when $k$ is small.

**Slides 原文对应：**
- Lec9 Slide 16: $E(Y|X) = \beta_0 + \beta_1 \log(X)$
- Lec9 Slide 19: For a $k\%$ increase in $X$: $\Delta \hat{Y} = \hat{\beta}_1 \cdot \log(1 + k/100)$

**计算过程：**
$\Delta \hat{Y} = (-10.764) \cdot \log(1.10) = (-10.764)(0.09531) = -1.026 \approx -1.03$

### Q6.2: How to determine if log transformations are needed

**出处：**
- **Lecture 9, Slide 5**: "When the residuals versus fitted values plot exhibits a pattern that 'fans out', then a log transformation may be helpful."
- **Lecture 9, Slide 11**: Log transformations 适用于 "non-constant variance (or the distribution of a variable shows a heavy *right* skew)"。
- **Lecture 9, Slide 32**: Purpose slide — 正确答案是 C: "The regression assumptions for the updated model are reasonably met."
- **Lecture 9, Slide 33**: "Reasonably meeting the regression assumptions should be the highest priority when choosing a model." 并且注意 RMSE 在 response 被 log 变换后单位改变，不能直接比较。
- **Lecture 9, Slide 39-40**: Summary — "Recognize the need for log transformations through plots (scatterplots, histograms, and the residual plot)"。

**Slides 原文对应：**
- Lec9 Slide 32: Answer = C: "The regression assumptions for the updated model are reasonably met"
- Lec9 Slide 33: "Reasonably meeting the regression assumptions should be the highest priority"
- Lec9 Slide 39: "Recognize the need for log transformations through plots"

---

## Question 7 — Log Base 10 Transformation

### Q7: Interpreting slope with $\log_{10}$ transformed response

**用到的公式：**

Model: $E[\log_{10}(Y)|X] = \beta_0 + \beta_1 X$

Given approximation: $E[\log_{10}(Y)|X] \approx \log_{10}[E(Y|X)]$

推导：
$$\log_{10}[E(Y|X=x+1)] - \log_{10}[E(Y|X=x)] = \beta_1$$
$$\log_{10}\!\left[\frac{E(Y|X=x+1)}{E(Y|X=x)}\right] = \beta_1$$
$$\frac{E(Y|X=x+1)}{E(Y|X=x)} = 10^{\beta_1}$$

Interpretation: Y is multiplied by $10^{\hat{\beta}_1}$, percentage change = $(10^{\hat{\beta}_1} - 1) \times 100\%$

**出处：**
- **Lecture 9, Slide 22-25**: "Log Transforming the Response" — 完整推导了 natural log 版本。Slide 22: model $E(\log(Y)|X) = \beta_0 + \beta_1 X$, approximation $E(\log(Y)|X) \approx \log[E(Y|X)]$。Slide 24: formal interpretation "$Y$ is multiplied by $e^{\hat{\beta}_1}$"。Slide 25: for k-unit increase → multiplied by $e^{k\hat{\beta}_1}$。
- Q7 的推导逻辑完全平行于 Lecture 9 Slide 22-25，只是将 $e$ (natural log) 替换为 $10$ (log base 10)。
- **Lecture 9, Slide 12**: "Note: when you use the log() function in R, this is a natural log" — 强调了 R 中 log 默认是自然对数，本题特意换成 log base 10。
- **Lecture 9, Slide 17**: Log/exponent properties (对任何 base 都适用)。

**Slides 原文对应：**
- Lec9 Slide 22: $E(\log(Y)|X) = \beta_0 + \beta_1 X$; approximation: $\approx \log[E(Y|X)]$
- Lec9 Slide 24: "For a 1-unit increase in X, Y is multiplied by $e^{\hat{\beta}_1}$" (natural log version)
- Q7 将此推广到 log base 10: Y is multiplied by $10^{\hat{\beta}_1}$

---

## 总结表

| 题号 | 主要公式 | Lecture | Slide # |
|------|--------|---------|---------|
| Q1.1 | CMF with indicators + interactions | Lec6 Sl.6-8, Lec7 Sl.3-6 | |
| Q1.2 | $R^2 = SS_{Model}/SS_{Total}$ | Lec5 Sl.6-7 | |
| Q1.3 | Reference category concept | Lec6 Sl.9-10 | |
| Q1.4 | $H_0: \beta_j = 0$ (interaction test) | Lec3 Sl.5-6, Lec7 Sl.11 | |
| Q1.5 | Individual predictor t-test | Lec3 Sl.5-6 | |
| Q1.6 | Interaction coeff = slope difference | Lec7 Sl.11-12 | |
| Q1.7 | Linear combination test | Lec3 Sl.14-16, Lec7 Sl.13 | |
| Q1.8 | Group slopes = ref slope + interaction | Lec7 Sl.5-6 | |
| Q1.9 | Setting CMFs equal → constraint | Lec7 Sl.5-6, Lec3 Sl.14 | |
| Q1.10 | Fitted value formula | Lec1 Sl.24,27, Lec2 Sl.14 | |
| Q2.1-2 | Residual plot + QQ plot interpretation | Lec4 Sl.3-4, 6-8, 10-12 | |
| Q3.1 | SLR CMF | Lec1 Sl.11, 13, 24 | |
| Q3.2 | One-sided t-test + CI | Lec3 Sl.5, 8-9, 11-12 | |
| Q3.3 | Interaction model | Lec7 Sl.3, 5-6 | |
| Q3.4 | CI for $\beta_3$ | Lec3 Sl.12, Lec7 Sl.11 | |
| Q3.5 | Simpson's paradox | Lec7 Sl.15-17 | |
| Q4 | $R^2$, $F$, $SS$ definitions + proof | Lec5 Sl.3-7, 12-13, 15 | |
| Q5.1 | CMF selection (indicator + quadratic) | Lec6 Sl.6-8, Lec7 Sl.3, **Lec8 Sl.7-8** | |
| Q5.2 | $I^2 = I$ property | Lec7 Sl.18-19 | |
| Q6.1 | Log predictor: $\Delta Y = \hat{\beta}_1 \log(1+k/100)$ | **Lec9 Sl.16, 18-19** | |
| Q6.2 | When to use log transformations | **Lec9 Sl.5, 32-33, 39** | |
| Q7 | Log₁₀ response: $Y$ multiplied by $10^{\hat{\beta}_1}$ | **Lec9 Sl.22-25** | |
