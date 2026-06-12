# ============================================================
# Lab 05 - standalone computation script
# Computes every value needed for the written answers, using the
# EXACT same code (and set.seed placement) the Rmd will use.
# ============================================================
library(glmnet)
library(effects)

setwd("/Users/ctl/Documents/3_SP26/2_stats413/3_lab/1_lab_assmt/stats413_lab05")

cat("=============== DATASET STRUCTURES ===============\n")
data(mtcars)
str(mtcars)

cat("\n=============== TUTORIAL: backward elimination (template chunk) ===============\n")
be_model <- step(object = lm(mpg ~ ., data = mtcars),
                 scope = mpg ~ 1,
                 direction = "backward",
                 trace = FALSE)
print(summary(be_model))

cat("\n=============== DEMO 1: stepwise, full -> null, mtcars ===============\n")
sw_model <- step(object = lm(mpg ~ ., data = mtcars),
                 scope = mpg ~ 1,
                 direction = "both",
                 trace = FALSE)
print(summary(sw_model))
cat("\nDemo1 selected:", paste(names(coef(sw_model))[-1], collapse = ", "), "\n")
cat("BE   selected:", paste(names(coef(be_model))[-1], collapse = ", "), "\n")

cat("\n=============== DEMO 2: lasso on mtcars (hp response) ===============\n")
y <- mtcars$hp
x <- model.matrix(lm(hp ~ ., data = mtcars))
lasso_model <- glmnet(x, y, alpha = 1)

# demo2b: set.seed(1234) is the first line of the chunk in the template
set.seed(1234)
cv_lasso <- cv.glmnet(x, y, alpha = 1)
# (plot(cv_lasso) in the Rmd)

# demo2c
optimal_lasso_lambda <- cv_lasso$lambda.min
cat("optimal_lasso_lambda =", optimal_lasso_lambda, "\n")
print(coef(lasso_model, optimal_lasso_lambda))

cat("\n=============== DEMO 3: WLS rateprof ===============\n")
rateprof <- read.csv("rateprof.csv")
wls_rateprof <- lm(quality ~ easiness + raterInterest, data = rateprof,
                   weights = numRaters)
print(summary(wls_rateprof))

cat("\n=============== DEMO 4: logistic chol + age ===============\n")
diabetes <- read.csv("diabetes.csv")
logistic_chol <- glm(diabetic ~ chol, data = diabetes, family = "binomial")
logistic_diabetes <- glm(diabetic ~ chol + age, data = diabetes, family = "binomial")
print(summary(logistic_diabetes))
cat("\n--- tutorial anova chunk (chol vs chol+age) ---\n")
print(anova(logistic_chol, logistic_diabetes, test = "LRT"))
cat("\n--- tutorial fitted_value chunk ---\n")
print(predict(logistic_diabetes, data.frame(chol = 350, age = 40), type = "response"))

cat("\n=============== EXERCISE 1: swiss stepwise null -> full ===============\n")
swiss <- read.csv("swiss.csv", row.names = 1)
str(swiss)
swiss_sw1 <- step(object = lm(Fertility ~ 1, data = swiss),
                  scope = Fertility ~ Agriculture + Examination + Education + Catholic + Infant.Mortality,
                  direction = "both",
                  trace = FALSE)
print(summary(swiss_sw1))
cat("\nEx1 selected:", paste(names(coef(swiss_sw1))[-1], collapse = ", "), "\n")

cat("\n=============== EXERCISE 2: swiss stepwise full -> null ===============\n")
swiss_sw2 <- step(object = lm(Fertility ~ ., data = swiss),
                  scope = Fertility ~ 1,
                  direction = "both",
                  trace = FALSE)
print(summary(swiss_sw2))
cat("\nEx2 selected:", paste(names(coef(swiss_sw2))[-1], collapse = ", "), "\n")

cat("\n=============== EXERCISE 3: swiss lasso, lambda where all slopes -> 0 ===============\n")
y_swiss <- swiss$Fertility
x_swiss <- model.matrix(lm(Fertility ~ ., data = swiss))
swiss_lasso <- glmnet(x_swiss, y_swiss, alpha = 1)
print(coef(swiss_lasso, c(1, 5, 10, 15, 20)))
cat("\n--- fine scan: smallest integer lambda with ALL slopes = 0 ---\n")
for (lam in 1:20) {
  cf <- as.matrix(coef(swiss_lasso, lam))
  nz <- sum(cf[-1, 1] != 0)  # count nonzero slopes (excluding intercept rows)
  cat("lambda =", lam, " nonzero slopes =", nz, "\n")
}
cat("max lambda in glmnet path:", max(swiss_lasso$lambda), "\n")

cat("\n=============== EXERCISE 4: swiss lasso optimal lambda ===============\n")
set.seed(1234)
cv_swiss_lasso <- cv.glmnet(x_swiss, y_swiss, alpha = 1)
optimal_swiss_lambda <- cv_swiss_lasso$lambda.min
cat("optimal lambda =", optimal_swiss_lambda, "\n")
print(coef(swiss_lasso, optimal_swiss_lambda))

cat("\n=============== EXERCISE 5: stopping WLS ===============\n")
stopping <- read.csv("stopping.csv")
ols_stopping <- lm(distance ~ speed + I(speed^2), data = stopping)
print(summary(ols_stopping))
wls_stopping <- lm(distance ~ speed + I(speed^2), data = stopping,
                   weights = 1/speed)
print(summary(wls_stopping))
cat("\nOLS SEs:", summary(ols_stopping)$coefficients[, 2], "\n")
cat("WLS SEs:", summary(wls_stopping)$coefficients[, 2], "\n")

cat("\n=============== EXERCISE 6: challenger logistic temp ===============\n")
challenger <- read.csv("challenger.csv", row.names = 1)
str(challenger)
logistic_temp <- glm(failed ~ temp, data = challenger, family = "binomial")
print(summary(logistic_temp))
cat("\npredicted P(failure) at temp = 31:\n")
print(predict(logistic_temp, data.frame(temp = 31), type = "response"))

cat("\n=============== EXERCISE 7: challenger temp + pres, LRT ===============\n")
logistic_challenger <- glm(failed ~ temp + pres, data = challenger, family = "binomial")
print(summary(logistic_challenger))
print(anova(logistic_temp, logistic_challenger, test = "LRT"))

cat("\n=============== EXERCISE 8: predictorEffects (numbers only) ===============\n")
# plot itself is visual; record the pres p-value used in the answer
cat("pres coefficient p-value (Wald, from summary above):",
    summary(logistic_challenger)$coefficients["pres", 4], "\n")

cat("\n=============== DONE ===============\n")
