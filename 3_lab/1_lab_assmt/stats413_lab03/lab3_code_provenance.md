# Lab3 代码溯源 (Code Provenance)

本文件详细记录 `stats413_lab03_report.Rmd` 中每个填写的代码块（Demo + Exercise + Challenge）的出处，精确到参考了 Lab3 Tutorial 的哪个代码块，或者哪个 Lab/Lecture 的什么内容。所有代码均有据可查，未自行编造。

---

## Demo 代码块

### Demo #1 (line 130): `relevel()`

```r
penguins$island <- relevel(penguins$island, "Dream")
```

**参考来源：** Lab3 Tutorial — `relevel_penguins` 代码块 (line 118)
```r
penguins$species <- relevel(penguins$species, "Chinstrap")
```

**对应关系：**
- Tutorial 用 `relevel(penguins$species, "Chinstrap")` 将 species 的 reference 改为 Chinstrap
- Demo 1 用 `relevel(penguins$island, "Dream")` 将 island 的 reference 改为 Dream
- 完全一样的函数调用，只是换了变量名和 level 名

---

### Demo #2 (lines 227-240): 按性别分组的散点图

```r
ggplot(data = penguins, aes(x = flipper_length_mm,
                            y = body_mass_g,
                            color = sex,
                            shape = sex)) +
  geom_point() +
  labs(title = "Scatterplot of Body Mass vs Flipper Length by Sex",
       subtitle = "by Tianlang Chen",
       x = "Flipper Length (in mm)",
       y = "Body Mass (in grams)") +
  theme_bw()
```

**参考来源：** Lab3 Tutorial — `scatterplot_with_color` 代码块 (lines 181-194)
```r
ggplot(data = penguins, aes(x = bill_depth_mm, 
                            y = bill_length_mm, 
                            color = species, 
                            shape = species)) +
  geom_point() +
  labs(title = "Scatterplot of Bill Length vs Bill Depth by Species",
       subtitle = "by Stats 413 Instructional Team",
       x = "Bill Depth (in mm)",
       y = "Bill Length (in mm)") +
  theme_bw()
```

**对应关系：**
- Tutorial: `x = bill_depth_mm, y = bill_length_mm, color/shape = species` → Demo: `x = flipper_length_mm, y = body_mass_g, color/shape = sex`
- 结构完全一致，只换了 x/y 变量和分组变量
- 没有使用 `scale_color_manual` / `scale_shape_manual`（题目说 "feel free to use the default colors"）

---

### Demo #3 (lines 389-391): Quadratic fit for stopping distance

```r
lm_stopping <- lm(distance ~ speed + I(speed^2), data = stopping)
summary(lm_stopping)
```

**参考来源：** Lab3 Tutorial — `quadratic_fit_example` 代码块 (lines 356-359)
```r
lm_diamonds <- lm(Price ~ Carat + I(Carat^2), data = diamonds)
summary(lm_diamonds)
```

**对应关系：**
- Tutorial: `lm(Price ~ Carat + I(Carat^2), data = diamonds)` → Demo: `lm(distance ~ speed + I(speed^2), data = stopping)`
- 公式结构完全一致 `Y ~ X + I(X^2)`，只换了变量名和数据集
- `I()` 函数是 Tutorial 中 "Quadratic Fit" 小节讲解的（line 353-361），称为 "inhibit" function
- **额外理论参考：Lecture 8 (Polynomials), Slide 7-9**: Quadratic fit $E(Y|X) = \beta_0 + \beta_1 X + \beta_2 X^2$。Slide 9: R code `lm(distance ~ speed + I(speed^2), data = stopping)`。Slide 18: 不使用 centering 时用 `I()` 函数: `lm(y ~ x + I(x^2) + I(x^3))`。

---

### Demo #4 (lines 546-552): log(body) 的直方图

```r
ggplot(data = weights, aes(x = log(body))) +
  geom_histogram(bins = 10, color = "black", fill = "grey80") +
  labs(title = "Histogram of log(Body Weights)",
       x = "log(Body Weights)",
       y = "Frequency")
```

**参考来源：** Lab3 Tutorial — `histogram_of_log_of_brain_weight` 代码块 (lines 532-539)
```r
ggplot(data = weights, aes(x = log(brain))) + 
  geom_histogram(bins = 10, color = "black", fill = "grey80") + 
  labs(title = "Histogram of log(Brain Weights)",
       x = "log(Brain Weights)",
       y = "Frequency")
```

**对应关系：**
- Tutorial: `x = log(brain)` → Demo: `x = log(body)`
- bins = 10, color = "black", fill = "grey80" 完全相同
- 只换了变量名 brain → body 和对应的 title/label

---

### Demo #5 (lines 573-575): log-log regression model

```r
lm_weights <- lm(log(brain) ~ log(body), data = weights)
summary(lm_weights)
```

**参考来源：** Lab3 Tutorial — `log_model_example` 代码块 (lines 473-476)
```r
lm_salary <- lm(log(MaxSalary) ~ Score, data = salarygov)
summary(lm_salary)
```

**以及** Tutorial 中 `scatterplot_with_log_transformation` 代码块 (lines 557-566) 展示了 `log(body)` 和 `log(brain)` 的关系，暗示了 log-log model。

**对应关系：**
- Tutorial 的 `lm(log(MaxSalary) ~ Score)` 是 log(Y) ~ X 的形式
- Demo 5 的 `lm(log(brain) ~ log(body))` 是 log(Y) ~ log(X) 的形式
- Tutorial 先展示了如何在 `lm()` 中使用 `log()` 函数，Demo 在两侧都用了 log
- **额外参考：Lecture 9 (Log Transformations), Slide 11**: ⚠️ **更正** — log transformation 的各种形式（$E(\log(Y)|X) = \beta_0 + \beta_1 X_1 + \beta_2 X_2$, $E(Y|X) = \beta_0 + \beta_1 \log(X_1) + \beta_2 X_2$, $E(\log(Y)|X) = \beta_0 + \beta_1 \log(X_1) + \beta_2 X_2$）来自 Lecture 9 Slide 11，而非 Lecture 5。Lecture 5 讲的是 Model Fit (R², F-test)，不含 log transformations。

---

## Exercise 代码块

### Exercise 1 (lines 606-621): 分组散点图 + geom_smooth

```r
ggplot(data = fish, aes(x = length,
                        y = height,
                        color = species,
                        shape = species)) +
  geom_point() +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE) +
  labs(title = "Scatterplot of Height vs Length by Species",
       subtitle = "by Tianlang Chen",
       x = "Length (in cm)",
       y = "Height (in cm)") +
  theme_bw()
```

**参考来源 (结构)：** Lab3 Tutorial — `scatterplot_with_interaction` 代码块 (lines 307-322)
```r
ggplot(data = penguins, aes(x = bill_depth_mm, 
                            y = bill_length_mm, 
                            color = species, 
                            shape = species)) +
  geom_point() +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE) +
  labs(...) +
  theme_bw()
```

**以及** Lab2 Tutorial — `scatterplot_example` 代码块 (lines 144-157) 首次展示 `geom_smooth(method = "lm")`：
```r
geom_smooth(method = "lm", formula = y ~ x, se = FALSE, color = "black")
```

**对应关系：**
- Lab3 Tutorial `scatterplot_with_interaction` 展示了 color + shape 分组 + geom_smooth 的完整模式
- Exercise 1 直接套用此模式，换了 data = fish, x = length, y = height
- `geom_smooth` 的参数完全一致

---

### Exercise 2 (lines 630-632): Interaction model for fish height

```r
lm_height <- lm(height ~ species * length, data = fish)
summary(lm_height)
```

**参考来源：** Lab3 Tutorial — `interactionTerm` 代码块 (lines 299-302)
```r
lm_interaction <- lm(bill_length_mm ~ species * bill_depth_mm, data = penguins)
summary(lm_interaction)
```

**对应关系：**
- Tutorial: `lm(bill_length_mm ~ species * bill_depth_mm, data = penguins)` → Exercise: `lm(height ~ species * length, data = fish)`
- `*` 操作符用于 interaction，在 Tutorial 的 "Interactions" 小节 (line 296) 中讲解
- slopes 的计算方法：reference slope = $\hat{\beta}_{length}$，其他 group slope = reference + interaction coefficient（参考 Lecture 7 Slide 5-6）

---

### Exercise 3 (lines 654-664): Perch 的散点图

```r
ggplot(data = perch, aes(x = length, y = weight)) +
  geom_point() +
  labs(title = "Scatterplot of Weight vs Length for Perch",
       subtitle = "by Tianlang Chen",
       x = "Length (in cm)",
       y = "Weight (in grams)") +
  theme_bw()
```

**参考来源：** Lab3 Tutorial — `plot_diamonds` 代码块 (lines 341-351)
```r
ggplot(data = diamonds, aes(x = Carat, y = Price)) + 
  geom_point() + 
  labs(title = "Scatterplot of Price vs Carat",
       subtitle = "by Stats 413 Instructional Team",
       x = "Weight (in carats)",
       y = "Price (in dollars)") + 
  theme_bw()
```

**以及** Lab1/Lab2 的基础散点图结构（`ggplot + geom_point + labs + theme_bw`）。

**对应关系：**
- 基础散点图，无分组，无 geom_smooth
- 直接套用 Tutorial 的 diamonds scatterplot 模板，换了 data/variables

---

### Exercise 4 (lines 671-675): Quadratic fit for perch weight

```r
lm_weight <- lm(weight ~ length + I(length^2), data = perch)
summary(lm_weight)
```

**参考来源：** Lab3 Tutorial — `quadratic_fit_example` 代码块 (lines 356-359) 和 Demo #3 (line 389)
```r
lm_diamonds <- lm(Price ~ Carat + I(Carat^2), data = diamonds)
```

**对应关系：**
- 完全相同的 `Y ~ X + I(X^2)` 公式结构
- Tutorial: `lm(Price ~ Carat + I(Carat^2))` → Exercise: `lm(weight ~ length + I(length^2))`
- `I()` 函数的用法在 Tutorial "Quadratic Fit" 小节中讲解
- **额外理论参考：Lecture 8 (Polynomials), Slide 7-9**: 与 Demo 3 相同的理论基础，$E(Y|X) = \beta_0 + \beta_1 X + \beta_2 X^2$；Slide 10 明确说明即使截距项和线性项不显著，也必须保留（hierarchy principle）

---

### Exercise 5 (lines 710-730): 散点图 + 直方图

**散点图 (lines 710-720):**
```r
ggplot(data = other, aes(x = ppgdp, y = lifeExpF)) +
  geom_point() +
  labs(title = "Scatterplot of Female Life Expectancy vs Per Capita GDP",
       subtitle = "by Tianlang Chen",
       x = "Per Capita GDP (in US dollars)",
       y = "Female Life Expectancy (in years)") +
  theme_bw()
```

**参考来源：** Lab3 Tutorial — `scatterplot_weights` 代码块 (lines 489-497)
```r
ggplot(data = weights, aes(x = body, y = brain)) + 
  geom_point() + 
  labs(title = "Scatterplot of Brain Weight vs Body Weight", ...) 
```

**直方图 (lines 723-730):**
```r
ggplot(data = other, aes(x = ppgdp)) +
  geom_histogram(bins = 20, color = "black", fill = "grey80") +
  labs(title = "Histogram of Per Capita GDP",
       x = "Per Capita GDP (in US dollars)",
       y = "Frequency")
```

**参考来源：** Lab3 Tutorial — `histogram_of_body_weight` 代码块 (lines 520-527)
```r
ggplot(data = weights, aes(x = body)) + 
  geom_histogram(bins = 8, color = "black", fill = "grey80") + 
  labs(title = "Histogram of Body Weights", ...)
```

**对应关系：**
- 散点图：基础模板，换 data/variables
- 直方图：同 Tutorial 的 histogram 模板，参数 `bins = 20`（Tutorial 用 bins = 8，这里根据数据量调整为 20，与 Tutorial 中 `histogram_of_score` / `histogram_of_MaxSalary` 的 bins = 20 一致，见 lines 435-452）

---

### Exercise 6 (lines 739-759): Log 直方图 + Log 散点图

**Log 直方图 (lines 739-746):**
```r
ggplot(data = other, aes(x = log(ppgdp))) +
  geom_histogram(bins = 20, color = "black", fill = "grey80") +
  labs(title = "Histogram of log(Per Capita GDP)",
       x = "log(Per Capita GDP)",
       y = "Frequency")
```

**参考来源：** Lab3 Tutorial — `histogram_of_log_of_MaxSalary` 代码块 (lines 459-466)
```r
ggplot(data = salarygov, aes(x = log(MaxSalary))) + 
  geom_histogram(bins = 20, color = "black", fill = "grey80") + 
  labs(title = "Histogram of log(Max Salary)", ...)
```

**对应关系：**
- Tutorial 对 MaxSalary 取 log → Exercise 对 ppgdp 取 log
- bins, color, fill 参数与 Tutorial `histogram_of_log_of_MaxSalary` 完全一致 (bins = 20)

**Log 散点图 (lines 749-759):**
```r
ggplot(data = other, aes(x = log(ppgdp), y = lifeExpF)) +
  geom_point() +
  labs(title = "Scatterplot of Female Life Expectancy vs log(Per Capita GDP)",
       subtitle = "by Tianlang Chen",
       x = "log(Per Capita GDP)",
       y = "Female Life Expectancy (in years)") +
  theme_bw()
```

**参考来源：** Lab3 Tutorial — `scatterplot_with_log_transformation` 代码块 (lines 557-566)
```r
ggplot(data = weights, aes(x = log(body), y = log(brain))) + 
  geom_point() + 
  labs(title = "Scatterplot of log(Brain Weight) vs log(Body Weight)", ...)
```

**对应关系：**
- Tutorial: `x = log(body), y = log(brain)` → Exercise: `x = log(ppgdp), y = lifeExpF`
- 这里 y 没有取 log（因为题目只要求对 predictor 取 log），这与题意 Y ~ log(X) 模型一致

---

### Exercise 7 (lines 766-771): Log regression + interpretation

```r
lm_life <- lm(lifeExpF ~ log(ppgdp), data = other)
summary(lm_life)
coef(lm_life)["log(ppgdp)"] * log(1.10)
```

**参考来源：**
1. `lm()` 部分 — Lab3 Tutorial `log_model_example` 代码块 (lines 473-476)：
```r
lm_salary <- lm(log(MaxSalary) ~ Score, data = salarygov)
summary(lm_salary)
```
（展示了如何在 `lm()` 中使用 `log()` 函数）

2. `coef() * log(1.10)` 的计算 — ⚠️ **更正** — **Lecture 9 (Log Transformations), Slide 16, 18-19**: Y ~ log(X) 的 interpretation rule:
   - Slide 16: Model $E(Y|X) = \beta_0 + \beta_1 \log(X)$
   - Slide 19: "For a $k\%$ increase in $X$: $\Delta \hat{Y} = \hat{\beta}_1 \cdot \log(1 + k/100)$"
   - 这里 k = 10%，所以 change = $\hat{\beta}_1 \times \log(1.10)$
   - （之前错误标注为 Lecture 5 Slide 18-19。Lecture 5 讲的是 Model Fit/R²/F-test，不含 log transformation 的 interpretation。）

3. `coef()` 函数的使用 — Lab2 Tutorial 中未直接出现 `coef(model)["name"]` 这种写法，但 `summary()` output 中有 Coefficients table。HW2 R script (hw2_code.R, line 22) 中用了 `coef(s1)["Education", "Estimate"]`，这是同一种提取系数的方式。

**对应关系：**
- `lm(lifeExpF ~ log(ppgdp))` 是 Y ~ log(X) 形式，参考 Tutorial 的 log model 结构
- interpretation 公式来自 **Lecture 9 Slide 19**（⚠️ 已更正，原标注 Lecture 5 Slide 18 有误）: $\Delta \hat{Y} = \hat{\beta}_1 \times \log(1 + k/100)$（k = 10%）

---

### Exercise 8 (line 780): Residual plot

```r
plot(lm_life, which = 1, id.n = 0, add.smooth = FALSE)
```

**参考来源：** **Lab2 Tutorial** — `residual_plot_example` 代码块 (line 406)
```r
plot(lm_penguins, which = 1, id.n = 0, add.smooth = FALSE)
```

**以及** Lab2 Exercise 7 (line 550) 中自己做过的：
```r
plot(lm_cheddar, which = 1, id.n = 0, add.smooth = FALSE)
```

**对应关系：**
- 代码完全一致，只换了 model 名称
- `which = 1` 表示第一个诊断图（residuals vs fitted）
- `id.n = 0` 和 `add.smooth = FALSE` 参数在 Lab2 Tutorial line 409 中解释
- 题目也提示 "you may need to circle back to Lab 2 for this code"

**额外理论参考：** Lecture 4 Slide 6-8 关于 residual plot 的解读方法

---

## Challenge (line 813): `emtrends()` + `pairs()`

```r
pairs(emtrends(lm_height, specs = "species", var = "length"), adjust = "none")
```

**参考来源：**
1. `pairs(emmeans(...), adjust = "none")` — Lab3 Tutorial `emmeans_example` 代码块 (lines 273-274)：
```r
pairs(emmeans(lm_species, specs = "species"), adjust = "none")
```

2. `emtrends()` 函数 — Lab3 Tutorial Challenge 说明文字 (lines 808-810) 直接给出了函数签名和用法：
   > "The 'emmeans' package includes a function called `emtrends()` that is very similar to `emmeans()`. Instead of comparing the intercepts (or estimated means) it compares the slopes of different groups. It uses the same arguments as `emmeans()` (the stored regression model and the `specs` argument), but includes a third argument `var`."

**对应关系：**
- 外层 `pairs(..., adjust = "none")` 直接来自 Tutorial 的 `emmeans_example`
- 内层 `emtrends(lm_height, specs = "species", var = "length")` 是把 Tutorial 中的 `emmeans()` 替换为 `emtrends()`，并按照题目说明加上 `var = "length"` 参数
- model = `lm_height` 来自 Exercise 2 中创建的 interaction model

---

## 总结表

| 代码块 | Line # | 参考来源 | 参考代码块 Line # |
|--------|--------|---------|------------------|
| Demo 1 | 130 | Lab3 Tutorial `relevel_penguins` | 118 |
| Demo 2 | 227-240 | Lab3 Tutorial `scatterplot_with_color` | 181-194 |
| Demo 3 | 389-391 | Lab3 Tutorial `quadratic_fit_example` + **Lec8 Sl.7-9, 18** | 356-359 |
| Demo 4 | 546-552 | Lab3 Tutorial `histogram_of_log_of_brain_weight` | 532-539 |
| Demo 5 | 573-575 | Lab3 Tutorial `log_model_example` + **Lec9 Sl.11** | 473-476 |
| Exercise 1 | 606-621 | Lab3 Tutorial `scatterplot_with_interaction` | 307-322 |
| Exercise 2 | 630-632 | Lab3 Tutorial `interactionTerm` | 299-302 |
| Exercise 3 | 654-664 | Lab3 Tutorial `plot_diamonds` + 基础散点图模板 | 341-351 |
| Exercise 4 | 671-675 | Lab3 Tutorial `quadratic_fit_example` + **Lec8 Sl.7-9** | 356-359 |
| Exercise 5 | 710-730 | Lab3 Tutorial `scatterplot_weights` + histogram 模板 | 489-497, 520-527 |
| Exercise 6 | 739-759 | Lab3 Tutorial `histogram_of_log_of_MaxSalary` + `scatterplot_with_log_transformation` | 459-466, 557-566 |
| Exercise 7 | 766-771 | Lab3 Tutorial `log_model_example` + **Lec9 Sl.16, 18-19** | 473-476 |
| Exercise 8 | 780 | **Lab2** Tutorial `residual_plot_example` | Lab2 line 406 |
| Challenge | 813 | Lab3 Tutorial `emmeans_example` + Challenge 说明文字 | 273-274, 808-810 |
