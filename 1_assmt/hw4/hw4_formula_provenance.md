# HW4 公式溯源 (Formula Provenance)

本文件记录 `stats413_hw4.tex` 中每道题用到的公式 / 知识点 / 变量命名 / 代码风格的出处,
精确到 **Lecture 第几讲 + 第几页 slide**(或 lab 文件)。所有内容均出自课程
`2_slides/` 的 ANNOTATED 讲义,未自行编造。**按你的要求,PDF 正文里不写引用,引用全部放在这里。**

> 注:更新后的讲义里,Lecture 2–15 在本机暂时是"未下载占位文件"(VM 读不到),
> 但可用主机端逐页读取;Lecture 16/17/18 是新加的,正常。下面页码为各 PDF 右下角 slide 号。

---

## Question 1 — LOOCV vs k-fold(要 fit 多少个模型才"穷尽"每个被排除的 chunk)

- **Lec 14, sl. 12**:LOOCV——testing set 只含 1 个观测,重复 n 次(每个观测当一次 test)。
- 题干已言:LOOCV 不随机,因为 fit 了"所有留一个观测在外"的 n 个模型 = $\binom{n}{1}=n$。
- **Lec 14, sl. 18**:k-fold——每个 fold 大小 $n/k$,留一个 fold 当 test。
- **Lec 14, sl. 20**:LOOCV 是 k-fold 的特例($k=n$,即 n-fold);单跑一次 k-fold 只 fit $k$ 个模型。
- **推理**:LOOCV 穷尽地留出所有"大小为 1"的子集 = $\binom{n}{1}$。要对 k-fold 同样穷尽地
  留出所有"大小为 $n/k$"的 chunk,需要 $\binom{n}{\,n/k\,}$ 个模型。
- **答案:`n choose n/k`**(第 3 个选项)。

---

## Question 2 — 用 $R^2_{adj}$ 表做变量选择(c=4 个候选 $X_1$–$X_4$,共 16 个模型)

- **Lec 15, sl. 4**:四种方法:All Possible Subsets / Forward / Backward / Stepwise。
- **Lec 15, sl. 5–6**:All Possible Subsets——列出所有 $2^c$ 个模型,选使准则($R^2_{adj}$)最优者。
- **Lec 15, sl. 7, 10**:Forward——从 null 开始,每步加一个最优预测变量;若加任何变量都不再提升则停。
  (课件例子:null→wt(.74)→{wt,cyl}(.82),三变量都没超 .82 → 保留两变量模型。)
- **Lec 15, sl. 12, 14**:Backward——从 full 开始,每步删一个使 $R^2_{adj}$ 最高的变量;若删任何变量都不再提升则停。
- **Lec 15, sl. 16**:Stepwise(= Bi-directional)——每步可加可删,选最优一步,直到没有任何加/删能提升。
  可从 null 起,也可从 full 起。
- **逐题路径**(在每个当前模型下,枚举"加一个/删一个"的所有一步,取 $R^2_{adj}$ 最大且优于当前者):
  - **2.1 All Subsets** → 全表最大 $R^2_{adj}=0.73$ → **{X1, X4}**。
  - **2.2 Forward** → null→X2(.22)→{X2,X3}(.55)→{X1,X2,X3}(.59);加 X4 得 .45<.59 停 → **{X1,X2,X3}** (.59)。
  - **2.3 Backward** → full(.45)→{X1,X3,X4}(.66,删X2)→{X1,X4}(.73,删X3);再删变差,停 → **{X1, X4}** (.73)。
  - **2.4 Stepwise(从 Null)** → null→X2(.22)→{X2,X3}(.55)→{X1,X2,X3}(.59)→**删 X2**→{X1,X3}(.69);无更优一步,停 → **{X1, X3}** (.69)。
  - **2.5 Stepwise(从 Full)** → full(.45)→{X1,X3,X4}(.66,删X2)→{X1,X4}(.73,删X3);无更优一步,停 → **{X1, X4}** (.73)。
- 教学点(**Lec 15, sl. 17**):这些方法不保证最优、彼此可能不一致——此处 Forward 卡在 .59,Stepwise(null) 到 .69,而 All-Subsets / Backward / Stepwise(full) 都到全局最优 .73。

---

## Question 3 — 证明 Ridge 的 $\hat\beta$ 是 $\beta$ 的有偏估计

- **Lec 16, sl. 3**:$PRSS_{Ridge}=RSS+\lambda\sum_{j=1}^p\hat\beta_j^2$(惩罚不含截距,$\lambda\ge0$)。
- **Lec 16, sl. 6**:$\hat\beta_{ridge}=(X^TX+\lambda I)^{-1}X^TY$($\lambda I$ 在 $X^TX$ 对角线上加"ridge")。
- **Lec 16, sl. 8**:课件明示 $\mathrm{Var}(\hat\beta^r)\le\mathrm{Var}(\hat\beta^{ols})$ 但 $E(\hat\beta^r\mid X)\ne\beta$ —— 本题即证此。
- **Lec 2(末尾,Gauss–Markov,sl. 33)**:OLS 估计是 **Unbiased + Linear**(BLUE),前提:线性模型成立、误差均值 0 且等方差 $\sigma^2$、误差不相关 —— 这就是题干 hint "review the end of Lecture 2" 指的内容。
- **Lec 2, sl. 11–12**:矩阵形式 $\hat\beta_{OLS}=(X^TX)^{-1}X^TY$,$X$ 是 $n\times(p+1)$。
- 模型:$Y=X\beta+\varepsilon$,$E(\varepsilon\mid X)=0\Rightarrow E(Y\mid X)=X\beta$。
- **证明**:$E(\hat\beta_{ridge}\mid X)=(X^TX+\lambda I)^{-1}X^T E(Y\mid X)=(X^TX+\lambda I)^{-1}X^TX\beta$
  $=(X^TX+\lambda I)^{-1}(X^TX+\lambda I-\lambda I)\beta=\big[I-\lambda(X^TX+\lambda I)^{-1}\big]\beta=\beta-\lambda(X^TX+\lambda I)^{-1}\beta$。
  故 $\mathrm{Bias}=E(\hat\beta_{ridge})-\beta=-\lambda(X^TX+\lambda I)^{-1}\beta\ne 0$($\lambda>0$)。对照 OLS:$E(\hat\beta_{OLS})=(X^TX)^{-1}X^TX\beta=\beta$(无偏)。

---

## Question 4 — 两个加权平方和恒等式

- **Lec 17, sl. 2–5**:WLS 设定——均值函数同 OLS,但 $\mathrm{Var}(\varepsilon_i)=\sigma^2/w_i$(权重 $w_i>0$ 已知);
  加权 RSS $=\sum w_i(y_i-\hat y_i)^2$;权重矩阵 $W$;$\hat\beta_{WLS}=(X^TWX)^{-1}X^TWY$。
- 加权均值定义(题给,亦见 Lec 17):$\bar x_w=\dfrac{\sum w_ix_i}{\sum w_i}$,$\bar y_w=\dfrac{\sum w_iy_i}{\sum w_i}$
  ⇒ 关键关系 $\sum w_ix_i=\bar x_w\sum w_i$,$\sum w_iy_i=\bar y_w\sum w_i$。
- 这两个恒等式是 OLS 里 $SS_{xy}=\sum x_iy_i-n\bar x\bar y$、$SS_{xx}=\sum x_i^2-n\bar x^2$ 的**加权版**(WLS 简单线性回归的斜率分子/分母)。
- **证明(纯代数,按 hint 展开)**:
  - 识1:$\sum w_i(x_i-\bar x_w)(y_i-\bar y_w)=\sum w_ix_iy_i-\bar y_w\sum w_ix_i-\bar x_w\sum w_iy_i+\bar x_w\bar y_w\sum w_i$
    $=\sum w_ix_iy_i-\bar x_w\bar y_w\sum w_i-\bar x_w\bar y_w\sum w_i+\bar x_w\bar y_w\sum w_i=\sum w_ix_iy_i-\bar y_w\bar x_w\sum w_i$。✓
  - 识2:$\sum w_i(x_i-\bar x_w)^2=\sum w_ix_i^2-2\bar x_w\sum w_ix_i+\bar x_w^2\sum w_i=\sum w_ix_i^2-2\bar x_w^2\sum w_i+\bar x_w^2\sum w_i=\sum w_ix_i^2-\bar x_w^2\sum w_i$。✓

---

## Question 5 — Hybrid cars:训练/测试 RMSPE 比较 11 个模型

- **Lec 14, sl. 3**:train(m 个)/test(n−m 个)划分。
- **Lec 14, sl. 4**:$\text{RMSPE}=\sqrt{\dfrac{1}{N_{test}}\sum_{i\in test}(y_i-\hat y_i)^2}$(testing 版 RMSE,"prediction")。
- **Lec 14, sl. 5, 8**:模型比较——在 training 上拟合,在 test 上算 RMSPE,选最小者;步骤(1)随机分组(2)在 train 拟合所有模型(3)对 test 算并比较 RMSPE。
- **Lec 14, sl. 6–9**:多项式阶数过高→过拟合(RMSPE 飙升);低阶 RMSPE 相近时按 **parsimony** 取简单者。
- **Lec 8**:多项式回归 $E(Y\mid X)=\beta_0+\beta_1 X+\dots+\beta_d X^d$;**Lec 9**:log 变换(lmsrp=log msrp,lmpg=log mpg)。
- **代码风格**对照 lab(`3_lab/.../stats413_lab02`、`lab03`):`read.csv()`、`lm()`、`predict(model, newdata=test)`、`subset`/逻辑索引;诊断/预测写法同 lab。
- **数值结果**(Python statsmodels/numpy ≡ R `lm`,三法交叉验证):
  - 可复现(各法一致、与 R 相符):lmsrp~lmpg = **0.434**;poly(mpg,1..7)= 0.449, 0.416, 0.417, 0.413, 0.403, **0.375**, 0.387。
  - **最小 = poly(mpg, 6) ≈ 0.375** → 估计未来预测误差最小的模型。
  - poly(mpg, 8–10):原始高次幂设计矩阵病态,RMSPE 数值不稳定、且明显过拟合(随软件不同,约 ≥0.5 并上升;R 可能报 singularities/NA)。结论稳健:高阶过拟合。

---

## 总表
| 题 | 结论 | 出处 |
|----|------|------|
| Q1 | `n choose n/k` | Lec 14 sl. 12, 18, 20 |
| 2.1 | {X1,X4} (0.73) | Lec 15 sl. 5–6 |
| 2.2 | {X1,X2,X3} (0.59) | Lec 15 sl. 7, 10 |
| 2.3 | {X1,X4} (0.73) | Lec 15 sl. 12, 14 |
| 2.4 | {X1,X3} (0.69) | Lec 15 sl. 16 |
| 2.5 | {X1,X4} (0.73) | Lec 15 sl. 16 |
| Q3 | Bias $=-\lambda(X^TX+\lambda I)^{-1}\beta\ne0$ | Lec 16 sl. 3,6,8 + Lec 2 sl. 11–12, 33 |
| Q4 | 两恒等式成立(展开化简) | Lec 17 sl. 2–5 |
| Q5 | poly deg 6 最小 (≈0.375);高阶过拟合 | Lec 14 sl. 3–9 (+ Lec 8, 9) |
