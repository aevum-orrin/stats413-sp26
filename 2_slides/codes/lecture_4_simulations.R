
# Code for simulating various regression assumption violations


# Linear model with reasonably met error assumptions
# Model is linear
# Errors have constant variance
# And are sampled from a normal distribution

sim_1 = function(sample_size = 500) {
  
  # Change min and max to set predictor range
  x = runif(n = sample_size, min = 0, max = 10)
  
  # Change slope, intercept, or variability of errors
  y = 3 + 5 * x + rnorm(n = sample_size, mean = 0, sd = 5)
  
  # Create data frame
  df <- data.frame(x, y)
  
  # Create scatterplot and residual plot for the simulated data
  par(mfrow = c(1,2))
  plot(y ~ x, data = df, 
       xlab = "X", 
       ylab = "Y", 
       main = "Scatterplot of Y vs X")
  lm_sim_data_1 <- lm(y ~ x, data = df)
  plot(lm_sim_data_1, 
       which = 1, 
       id.n = 0, 
       add.smooth = FALSE, 
       caption = NULL, 
       main = "Residual vs Fitted Values Plot")
  par(mfrow = c(1,1))
  
}

sim_1(sample_size = 100)



#############################################################################



# Non-linear model with reasonably met error assumptions
# Model is *not* linear
# But the errors have constant variance
# And are sampled from a normal distribution


sim_2 = function(sample_size = 500) {
  
  # Change min and max to set predictor range
  x = runif(n = sample_size, min = 0, max = 10)
  
  # Change slope, intercept, or variability of errors
  y = 3 + 5 * x^2 + rnorm(n = sample_size, mean = 0, sd = 20)
  
  # Create data frame
  df <- data.frame(x, y)
  
  # Create scatterplot and residual plot for the simulated data
  par(mfrow = c(1,2))
  plot(y ~ x, data = df, 
       xlab = "X", 
       ylab = "Y", 
       main = "Scatterplot of Y vs X")
  lm_sim_data_1 <- lm(y ~ x, data = df)
  plot(lm_sim_data_1, 
       which = 1, 
       id.n = 0, 
       add.smooth = FALSE, 
       caption = NULL, 
       main = "Residual vs Fitted Values Plot")
  par(mfrow = c(1,1))
  
}

sim_2(sample_size = 100)



#############################################################################



# Linear model with reasonably met error assumptions
# Model *is* linear
# The errors have non-constant variance
# But are still sampled from a normal distribution


sim_3 = function(sample_size = 500) {
  
  # Change min and max to set predictor range
  x = runif(n = sample_size, min = 0, max = 10)
  
  # Change slope, intercept, or variability of errors
  y = 3 + 5 * x + rnorm(n = sample_size, mean = 0, sd = x)
  
  # Create data frame
  df <- data.frame(x, y)
  
  # Create scatterplot and residual plot for the simulated data
  par(mfrow = c(1,2))
  plot(y ~ x, data = df, 
       xlab = "X", 
       ylab = "Y", 
       main = "Scatterplot of Y vs X")
  lm_sim_data_1 <- lm(y ~ x, data = df)
  plot(lm_sim_data_1, 
       which = 1, 
       id.n = 0, 
       add.smooth = FALSE, 
       caption = NULL, 
       main = "Residual vs Fitted Values Plot")
  par(mfrow = c(1,1))
  
}

sim_3(sample_size = 100)



#############################################################################



# QQ Plots
# Errors drawn from a normal distribution

par(mfrow = c(1, 3))

x1 <- rnorm(10); x2 <- rnorm(25); x3 <- rnorm(100)
qqnorm(x1, main = "Normal Distribution\nSample Size of 10"); qqline(x1)
qqnorm(x2, main = "Normal Distribution\nSample Size of 25"); qqline(x2)
qqnorm(x3, main = "Normal Distribution\nSample Size of 100"); qqline(x3)

par(mfrow = c(1, 1))



#############################################################################



# QQ Plots 
# Errors drawn from a t-distribution (df = 4)

par(mfrow = c(1, 3))

x1 <- rt(10, df = 4); x2 <- rt(25, df = 4); x3 <- rt(100, df = 4)
qqnorm(x1, main = "t(4) Distribution\nSample Size of 10"); qqline(x1)
qqnorm(x2, main = "t(4) Distribution\nSample Size of 25"); qqline(x2)
qqnorm(x3, main = "t(4) Distribution\nSample Size of 100"); qqline(x3)

par(mfrow = c(1, 1))



#############################################################################



# QQ Plots
# Errors drawn from an exponential distribution

par(mfrow = c(1, 3))

x1 <- rexp(10); x2 <- rexp(25); x3 <- rexp(100)
qqnorm(x1, main = "Exponential Distribution\nSample Size of 10"); qqline(x1)
qqnorm(x2, main = "Exponential Distribution\nSample Size of 25"); qqline(x2)
qqnorm(x3, main = "Exponential Distribution\nSample Size of 100"); qqline(x3)

par(mfrow = c(1, 1))




