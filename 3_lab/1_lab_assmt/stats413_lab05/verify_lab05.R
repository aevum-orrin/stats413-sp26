# ============================================================
# Lab 05 - independent verification script
# Re-computes every value cited in the written answers and
# checks that the knitted PDF contains those exact values.
# ============================================================
suppressMessages({
  library(glmnet)
  library(effects)
})
setwd("/Users/ctl/Documents/3_SP26/2_stats413/3_lab/1_lab_assmt/stats413_lab05")

pass <- function(name, cond) cat(sprintf("%-38s %s\n", name, ifelse(cond, "PASS", "FAIL")))

cat("========== PART A: independent re-computation ==========\n")

# Demo 1 / tutorial: stepwise (full -> null) equals backward elimination
data(mtcars)
be_model <- step(lm(mpg ~ ., data = mtcars), scope = mpg ~ 1,
                 direction = "backward", trace = FALSE)
sw_model <- step(lm(mpg ~ ., data = mtcars), scope = mpg ~ 1,
                 direction = "both", trace = FALSE)
pass("A1 demo1 stepwise = wt,qsec,am",
     setequal(names(coef(sw_model))[-1], c("wt", "qsec", "am")))
pass("A2 demo1 same model as backward elim",
     setequal(names(coef(sw_model)), names(coef(be_model))))

# Demo 2: lasso on mtcars, seeded CV
y <- mtcars$hp
x <- model.matrix(lm(hp ~ ., data = mtcars))
lasso_model <- glmnet(x, y, alpha = 1)
set.seed(1234)
cv_lasso <- cv.glmnet(x, y, alpha = 1)
optimal_lasso_lambda <- cv_lasso$lambda.min
pass("A3 demo2 optimal lambda = 3.446914",
     abs(optimal_lasso_lambda - 3.446914) < 1e-5)

# Demo 3: WLS rateprof
rateprof <- read.csv("rateprof.csv")
wls_rateprof <- lm(quality ~ easiness + raterInterest, data = rateprof,
                   weights = numRaters)
ce <- summary(wls_rateprof)$coefficients
pass("A4 demo3 easiness 0.51952 / raterInterest 0.62269",
     abs(ce["easiness", 1] - 0.51952) < 1e-4 &&
     abs(ce["raterInterest", 1] - 0.62269) < 1e-4)

# Demo 4: logistic chol + age, both significant
diabetes <- read.csv("diabetes.csv")
logistic_chol <- glm(diabetic ~ chol, data = diabetes, family = "binomial")
logistic_diabetes <- glm(diabetic ~ chol + age, data = diabetes,
                         family = "binomial")
cd <- summary(logistic_diabetes)$coefficients
pass("A5 demo4 chol 0.016310 / age 0.054101",
     abs(cd["chol", 1] - 0.016310) < 1e-5 && abs(cd["age", 1] - 0.054101) < 1e-5)
an <- anova(logistic_chol, logistic_diabetes, test = "LRT")
pass("A6 tutorial anova p = 0.001351 (significant)",
     abs(an$"Pr(>Chi)"[2] - 0.001351) < 1e-5)

# Ex 1 / Ex 2: swiss stepwise both directions -> same 4 variables
swiss <- read.csv("swiss.csv", row.names = 1)
sw1 <- step(lm(Fertility ~ 1, data = swiss),
            scope = Fertility ~ Agriculture + Examination + Education +
              Catholic + Infant.Mortality,
            direction = "both", trace = FALSE)
sw2 <- step(lm(Fertility ~ ., data = swiss), scope = Fertility ~ 1,
            direction = "both", trace = FALSE)
sel <- c("Agriculture", "Education", "Catholic", "Infant.Mortality")
pass("A7 ex1 selects the 4 vars (no Examination)",
     setequal(names(coef(sw1))[-1], sel))
pass("A8 ex2 same 4 vars, adj R2 = 0.6707",
     setequal(names(coef(sw2))[-1], sel) &&
     abs(summary(sw2)$adj.r.squared - 0.6707) < 1e-4)

# Ex 3: all slopes 0 at lambda = 9 (Education last survivor at 8)
y_swiss <- swiss$Fertility
x_swiss <- model.matrix(lm(Fertility ~ ., data = swiss))
swiss_lasso <- glmnet(x_swiss, y_swiss, alpha = 1)
cf8 <- as.matrix(coef(swiss_lasso, 8))
cf9 <- as.matrix(coef(swiss_lasso, 9))
nz8 <- rownames(cf8)[-(1:2)][cf8[-(1:2), 1] != 0]
pass("A9 ex3 at lambda=8 only Education nonzero",
     identical(nz8, "Education"))
pass("A10 ex3 at lambda=9 all slopes zero", all(cf9[-(1:2), 1] == 0))

# Ex 4: optimal lambda 0.1035122, all 5 slopes nonzero
set.seed(1234)
cv_swiss_lasso <- cv.glmnet(x_swiss, y_swiss, alpha = 1)
opt <- cv_swiss_lasso$lambda.min
cfo <- as.matrix(coef(swiss_lasso, opt))
pass("A11 ex4 optimal lambda = 0.1035122", abs(opt - 0.1035122) < 1e-5)
pass("A12 ex4 no variable removed (5 nonzero slopes)",
     sum(cfo[-(1:2), 1] != 0) == 5)

# Ex 5: WLS SEs all smaller than OLS SEs
stopping <- read.csv("stopping.csv")
ols_stopping <- lm(distance ~ speed + I(speed^2), data = stopping)
wls_stopping <- lm(distance ~ speed + I(speed^2), data = stopping,
                   weights = 1/speed)
se_ols <- summary(ols_stopping)$coefficients[, 2]
se_wls <- summary(wls_stopping)$coefficients[, 2]
pass("A13 ex5 WLS SEs (3.0990, 0.4206, 0.0112)",
     all(abs(se_wls - c(3.098984, 0.4206497, 0.01121552)) < 1e-4))
pass("A14 ex5 all WLS SEs < OLS SEs", all(se_wls < se_ols))

# Ex 6: P(failure | temp = 31) = 0.9996088
challenger <- read.csv("challenger.csv", row.names = 1)
logistic_temp <- glm(failed ~ temp, data = challenger, family = "binomial")
p31 <- predict(logistic_temp, data.frame(temp = 31), type = "response")
pass("A15 ex6 predicted prob at 31F = 0.9996088", abs(p31 - 0.9996088) < 1e-6)

# Ex 7: LRT deviance 1.3436, p 0.2464 (not significant)
logistic_challenger <- glm(failed ~ temp + pres, data = challenger,
                           family = "binomial")
an2 <- anova(logistic_temp, logistic_challenger, test = "LRT")
pass("A16 ex7 deviance 1.3436 / p 0.2464",
     abs(an2$Deviance[2] - 1.3436) < 1e-3 &&
     abs(an2$"Pr(>Chi)"[2] - 0.2464) < 1e-3)

# Ex 8: pres Wald p-value = 0.2733 (not significant)
pp <- summary(logistic_challenger)$coefficients["pres", 4]
pass("A17 ex8 pres Wald p = 0.2733 > 0.05", abs(pp - 0.2733116) < 1e-4 && pp > 0.05)

cat("\n========== PART B: knitted PDF content checks ==========\n")
txt <- pdftools::pdf_text("stats413_lab05_report.pdf")
all_txt <- paste(txt, collapse = "\n")
cat("PDF pages:", length(txt), "\n")
pass("B1 author is Tianlang Chen", grepl("Tianlang Chen", all_txt))
pass("B2 no chunk errors in PDF", !grepl("## Error", all_txt))
pass("B3 no Chinese characters", !grepl("[一-鿿]", all_txt))
pass("B4 no leftover placeholders", !grepl("Replace this text", all_txt))
pass("B5 demo1 model wt+qsec+am shown",
     grepl("mpg ~ wt + qsec + am", all_txt, fixed = TRUE))
pass("B6 demo2 lambda 3.446914 shown", grepl("3.446914", all_txt))
pass("B7 demo3 easiness 0.51952 shown", grepl("0.51952", all_txt))
pass("B8 demo4 chol 0.016310 shown", grepl("0.016310", all_txt))
pass("B9 ex1/2 adj R2 0.6707 shown", grepl("0.6707", all_txt))
pass("B10 ex3 Education -0.02135743 at lambda=8 shown",
     grepl("0.02135743", all_txt))
pass("B11 ex4 optimal lambda 0.1035122 shown", grepl("0.1035122", all_txt))
pass("B12 ex5 WLS SEs shown",
     grepl("3.09898", all_txt) && grepl("0.42065", all_txt))
pass("B13 ex6 prob 0.9996088 shown", grepl("0.9996088", all_txt))
pass("B14 ex7 LRT 1.3436 / 0.2464 shown",
     grepl("1.3436", all_txt) && grepl("0.2464", all_txt))

cat("\nDONE\n")
