library(ggplot2)

edu <- read.csv("edu.csv")

# Q3.1: Scatterplot and simple linear regression (Analysis I)
png("q3_1_scatterplot.png", width = 600, height = 450)
ggplot(data = edu, aes(x = Education, y = Income)) +
  geom_point(color = "darkblue") +
  labs(title = "Scatterplot of Income vs Education",
       subtitle = "by Tianlang Chen",
       x = "Education (in years)",
       y = "Income (in thousands USD)") +
  theme_bw()
dev.off()

lm1 <- lm(Income ~ Education, data = edu)
cat("=== Analysis I: Simple Linear Regression ===\n")
print(summary(lm1))

# Q3.2: One-sided t-test and 90% CI
s1 <- summary(lm1)
b1 <- coef(s1)["Education", "Estimate"]
se1 <- coef(s1)["Education", "Std. Error"]
t_stat <- (b1 - (-0.1)) / se1
df_res <- s1$df[2]
p_val <- pt(t_stat, df_res)
cat("\n=== Q3.2: One-sided test H0: beta1 = -0.1 vs Ha: beta1 < -0.1 ===\n")
cat("t =", t_stat, "\n")
cat("df =", df_res, "\n")
cat("p-value =", p_val, "\n")

cat("\n90% CI for beta1:\n")
print(confint(lm1, "Education", level = 0.90))

# Q3.3: Interaction model (Analysis II)
lm2 <- lm(Income ~ Education * Millenial, data = edu)
cat("\n=== Analysis II: Interaction Model ===\n")
print(summary(lm2))

# Q3.4: 90% CI for interaction term
cat("\n90% CI for all coefficients:\n")
print(confint(lm2, level = 0.90))

cat("\nDone.\n")
