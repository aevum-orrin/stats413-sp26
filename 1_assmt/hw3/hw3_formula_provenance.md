# HW3 公式溯源 (Formula Provenance)

本文件记录 `stats413_hw3.tex` 中每道题用到的公式 / 知识点 / 变量命名的出处，精确到
**Lecture 第几讲 + 第几页 slide**。所有内容均来自课程 `2_slides/` 里的 ANNOTATED 讲义，
未自行编造。页码为该 PDF 的 slide 编号（右下角）。

---

## Question 1 — Fitted value / Residual / Leverage / Influence（散点图判断）

判断对象：图中三点 **1（绿，x≈30, y≈28）**、**2（红，x≈44, y≈22）**、**3（蓝，x≈47, y≈1）**；
回归线为**负斜率**；竖虚线 = x̄（≈30），横虚线 = ȳ（≈20）。

| 概念 | 公式 / 判据 | 出处 |
|------|------------|------|
| Fitted value | `ŷᵢ = β̂₀ + β̂₁xᵢ`（点落在回归线上；负斜率 ⇒ x 越小 ŷ 越大） | **Lec 1, sl. 24–27**（SLR fitted value）；**Lec 2, sl. 20–21**（estimated model / fitted value） |
| Residual | `ε̂ᵢ = yᵢ − ŷᵢ`（点到回归线的竖直距离） | **Lec 1, sl. 27**；**Lec 2, sl. 21** |
| Leverage | "how *extreme* an observation is in terms of X"；离 x̄ 越远杠杆越大 | **Lec 11, sl. 6**；`hᵢᵢ` = hat matrix `H=X(XᵀX)⁻¹Xᵀ` 的对角元 **Lec 11, sl. 7** |
| Hat 对角性质 | `1/n ≤ hᵢᵢ ≤ 1`，`Σhᵢᵢ = p+1`，平均杠杆 `h̄ = (p+1)/n` | **Lec 11, sl. 8** |
| Leverage 直觉 | `Var(ε̂ᵢ|X)=σ²(1−hᵢᵢ)`；hᵢᵢ→1 ⇒ 残差→0（高杠杆点把线"拉"向自己） | **Lec 11, sl. 9** |
| Influence | 删除该点后斜率/拟合值改变多少；高杠杆+大残差才"有影响" | **Lec 11, sl. 10–15** |
| Cook's distance | `D_k = Σ(ŷᵢ−ŷᵢ⁽ᵏ⁾)² / [(p+1)σ̂²] = [ε̂ₖ²/((p+1)σ̂²)]·[hₖₖ/(1−hₖₖ)²]`；`D>0.5` 高、`D>1` 有问题 | **Lec 11, sl. 16–17** |

**结论逻辑：**
- 最大 fitted value → **点 1**（x 最小，负斜率下回归线在此最高）。
- 最大 residual（绝对值）→ **点 2**（远在线上方）。
- 最大 leverage → **点 3**（x 离 x̄ 最远）。
- 最大 influence → **点 2**（高杠杆 + 大残差 ⇒ Cook's D 最大）。点 3 虽杠杆最高但残差≈0（Lec11 sl.9），故影响小。

---

## Question 2 — Design matrix / VIF / Overparameterization / Overfitting

### Q2.1 设计矩阵维数
- **Lec 2, sl. 12**：`X: n×(p+1)`，`Y: n×1`，`Xᵀ: (p+1)×n`，`β̂=(XᵀX)⁻¹XᵀY: (p+1)×1`（手写明确标注维数）。
- **Lec 10, sl. 11**：`model.matrix()` 例子——design matrix 第一列是 (Intercept)，其余为各预测变量列。
- 本题模型 `GPA ~ HSGPA+SATV+SATM+HU+SS`：p=5，列数 = p+1 = 6；residual df = n−(p+1) = 213 ⇒ n = 219。**X 为 219×6**。

### Q2.2 VIF ↔ R² 与 predictor sub-model
- **Lec 10, sl. 40**：`VIFᵢ = 1/(1−Rᵢ²)`，其中 `Rᵢ²` 是用**所有其它预测变量**预测 `Xᵢ` 的 predictor sub-model 的 R²。
- **Lec 10, sl. 32–34**：predictor sub-model 定义 = "model each individual predictor using all the other predictors"。
- 验证：`R²_SATV = 1 − 1/1.44 = 0.3056` ✓（与题目一致）。子模型 CMF：`E(SATV|X)=α₀+α₁HSGPA+α₂SATM+α₃HU+α₄SS`。

### Q2.3 Overparameterization
- **Lec 10, sl. 2**：定义 = "one or more predictors has an *exact linear relationship* with others" ⇒ X（及 XᵀX）列线性相关。
- **Lec 10, sl. 4**：`XᵀX` 不可逆 ⇒ `β̂=(XᵀX)⁻¹XᵀY` 无法求解。
- **Lec 10, sl. 13, 15**：R 的表现是系数显示 `NA`（"1 not defined because of singularities"）。
- 本题 output 全部系数都有估计值（无 NA）⇒ **无 overparameterization 证据**。

### Q2.4 Overfitting
- **Lec 10, sl. 49**：定义 = "fits too well… great for the sample but not generalizable to the population"。
- **Lec 10, sl. 50**：来自 high-order polynomial / 太多预测变量相对样本量；正式检测靠 **cross-validation, bootstrapping**（亦见 **Lec 14**）。
- 单凭一份 in-sample summary 无法判断 overfitting；本题 n=219 ≫ p=5，R²=0.3185 ≈ adj R²=0.3025（差距小）⇒ **无 overfitting 证据**。

---

## Question 3 — MLE of σ² 与 OLS 估计成比例（核心推导）

- **Lec 12, sl. 11**：响应分布 `yᵢ|X=xᵢ ~ N(β₀+β₁xᵢ, σ²)`，对应 PDF。
- **Lec 12, sl. 12**：likelihood 与 log-likelihood
  `ℓ = Σlog(1/√(2π)) − (1/2)Σlog(σ̂²) − (1/(2σ̂²))·RSS = −(n/2)log(2π) − (n/2)log(σ̂²) − RSS/(2σ̂²)`。
- **Lec 12, sl. 13**：对 β 求导 ⇒ 与 OLS 相同（`β̂_OLS = β̂_MLE`）。
- **Lec 12, sl. 14**：明示 "MLE of σ² is *proportional, but not equal to* the OLS estimate"，但推导被标注 "Skip!" —— **本题就是补完这个推导**。
- 题目提示：把 RSS 当常数；对 `σ̂²`（不是 `σ̂`）求导；`d/dx log(x)=1/x`，`d/dx(1/x)=−1/x²`。

**推导结果：** `dℓ/dσ̂² = −n/(2σ̂²) + RSS/(2σ̂⁴) = 0 ⇒ σ̂²_MLE = RSS/n`。
OLS 估计（SLR, p=1）：`σ̂²_OLS = RSS/(n−2)`（residual standard error 的平方，见 R output / Lec 3）。
故 `σ̂²_MLE = (n−2)/n · σ̂²_OLS` —— 成比例（比例常数 `(n−2)/n`），但不相等。

---

## Question 4 — 指示变量模型 ⟺ 哪种统计检验

- **Lec 6, sl. 4–5**：indicator I∈{0,1}；`E(Y|I=0)=β₀`，`E(Y|I=1)=β₀+β₁`。
- **Lec 6, sl. 7**：`β̂₁` = "the estimated difference in the response between the two groups"。
- 模型 `E(Y|X)=β₀+β₁I`（无连续 X）：β₀ = 第 0 组均值，β₀+β₁ = 第 1 组均值，**β₁ = 两组均值之差**。
- 检验 `H₀: β₁=0` ⟺ 两组**均值是否相等** ⟺ **difference in two means**。
- OLS 假设常数方差 σ²（**Lec 1** `Var(Y|X)=σ²`；**Lec 4** constant variance）⇒ 两组共享方差 ⇒ **pooled（合并方差）** 版本，而非 unpooled/Welch。
- **答案：a pooled test for a difference in two means.**（非 one mean：有两组；非 one proportion：响应是数量型；非 unpooled：回归假设等方差；两组的 ANOVA 在代数上等价 `F=t²`，但 t 统计量/p 值形式即 pooled two-sample t-test。）

---

## Question 5 — Nested models（嵌套判断）

- **Lec 13, sl. 12**：嵌套定义 = "One model is nested inside another if its predictors are *all present* in the larger model"。
- **Lec 13, sl. 13**：必须"完全包含"；只共享部分预测变量不算嵌套。
- **Lec 13, sl. 14**：**变量顺序无关**；但**变换过的变量算不同变量**（`X₂` 与 `log(X₂)` ⇒ 不嵌套）。

原模型项集：`{1, I_male, X_chol, X_chol², X_bmi, I_male·X_bmi}`。

| 子题 | 候选模型项 | 判定 | 理由 |
|------|-----------|------|------|
| 5.1 | …+ `log(X_bmi)` | **不嵌套** | `log(X_bmi)` 是变换变量，原模型只有 `X_bmi`（Lec13 sl.14） |
| 5.2 | `I_TypeI, I_TypeII, X_chol, X_chol²` | **不嵌套** | 糖尿病指示变量不在原模型中（原模型无任何 diabetes 项） |
| 5.3 | `I_male, X_bmi, I_male·X_bmi` | **嵌套** | 三项都在原模型；令 `β_chol=β_chol²=0` 即得 |
| 5.4 | `I_male, X_chol, X_bmi` | **嵌套** | 三项都在原模型；令 `β_chol²=β_interaction=0` 即得 |

---

## Question 6 — Fuel usage（R 诊断分析；数值已用 Python/statsmodels 复现，与 R 一致）

**数据加载更新**：原网址已失效，教授改发 `fuel2001.rda`（已放在 hw3 文件夹）。该 `.rda`
载入后是数据框 `fuel2001`，**行名已是州缩写**（没有 `X` 列），所以加载代码改为
`load("fuel2001.rda"); datafuel <- fuel2001`，并删掉原 prompt 里的 `row.names(datafuel) <- datafuel$X` 一行。
已用教授的 `fuel2001.rda` 重新核验：与原数据**逐值相同**（排序后各列完全一致），
所有结果不变（R²=0.5105、DC 杠杆 0.4149、Cook's D=0.1408、AK 最大 0.585、VIF 全≈1）。

**R 代码风格**：诊断/杠杆/Cook's/VIF 的写法对照 lab 文件
（`3_lab/.../stats413_lab02`、`stats413_lab04`）——
`plot(lm, which=1, id.n=0, add.smooth=FALSE)`、`plot(lm, which=2, id.n=0)`、
`hatvalues()`、`cooks.distance()`、`vif()`、`cor(data[, c(...)])`，
以及 lab04 的「leverage(y) vs Cook's distance(x) + geom_text(label=row.names)」散点图。

模型：`Fuel ~ Tax + Dlic + Income + log(Miles)`，n=51（50 州 + DC），p=4。
关键结果：R²=0.5105，adj R²=0.468，F=11.99 (df 4,46)，p=9.33e-7；
系数 Int=154.19, Tax=−4.228, Dlic=0.472, Income=−0.00611, logMiles=26.76。

| 子题 | 知识点 / 判据 | 出处 |
|------|--------------|------|
| 6.1 | 诊断图：residuals-vs-fitted 看线性 & 等方差；Normal Q–Q 看正态性 | **Lec 4, sl. 3–4, 6–8, 10–12** |
| 6.2 | leverage = `hᵢᵢ`（hat 对角元）；平均 `(p+1)/n=5/51=0.098`，经验线 `2(p+1)/n=0.196`、`3(p+1)/n=0.294` | **Lec 11, sl. 6–8** |
| 6.2 结果 | **最高杠杆 = DC，h=0.4149**（远超阈值）。原因：Miles 最小（1534 ⇒ logMiles=7.34，远低于均值≈10.9）、Dlic 最低（700）、Income 偏高（37383）⇒ 在预测变量空间极端 | （由数据计算 + Lec 11, sl. 6） |
| 6.3 | residuals-vs-leverage 图 + Cook's distance；`D>0.5` 高、`>1` 有问题 | **Lec 11, sl. 16–17** |
| 6.3 结果 | DC 的 **Cook's D = 0.141**；标准化残差 ≈ −1.0（非离群，\|r\|<2）⇒ 虽高杠杆但**不是 influential point**（残差小，Lec11 sl.9：高杠杆点把线拉向自己） | （计算 + Lec 11 sl. 9, 16–17） |
| 6.4 | VIF = `1/(1−Rᵢ²)`，经验阈值 VIF>5；pairwise 相关 \|r\|>0.9 才疑似多重共线 | **Lec 10, sl. 40, 43–44** |
| 6.4 结果 | VIF 全部 ≈1（Tax 1.01, Dlic 1.04, Income 1.13, logMiles 1.10）；最大相关 Income–logMiles = −0.296 ⇒ **无多重共线性担忧** | （计算 + Lec 10 sl. 40–44） |

---

## 总结表

| 题号 | 主要公式 / 结论 | Lecture · Slide |
|------|----------------|-----------------|
| Q1 | fitted/residual/leverage/influence(Cook's D) 判断 | Lec1 sl.24–27; Lec2 sl.20–21; **Lec11 sl.6–9, 16–17** |
| Q2.1 | design matrix `X: n×(p+1)` = 219×6 | **Lec2 sl.12**; Lec10 sl.11 |
| Q2.2 | `VIF=1/(1−R²)`；sub-model `E(SATV|·)=α₀+α₁HSGPA+α₂SATM+α₃HU+α₄SS` | **Lec10 sl.40, 32–34** |
| Q2.3 | overparameterization ⇒ 系数 NA；本题无 | **Lec10 sl.2–4, 13, 15** |
| Q2.4 | overfitting 需 CV 判断；本题无证据 | **Lec10 sl.49–50**; Lec14 |
| Q3 | `σ̂²_MLE=RSS/n = (n−2)/n·σ̂²_OLS` | **Lec12 sl.11–14** |
| Q4 | pooled two-sample test for difference in two means | **Lec6 sl.4–7**; Lec1/Lec4 等方差 |
| Q5 | nested 判断（变换变量/新变量 ⇒ 不嵌套） | **Lec13 sl.12–14** |
| Q6 | 诊断/leverage(DC)/Cook's D/VIF/相关 | **Lec4 sl.3–12; Lec11 sl.6–9,16–17; Lec10 sl.40–44** |
