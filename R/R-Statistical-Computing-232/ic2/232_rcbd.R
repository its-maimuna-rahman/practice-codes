# 4 varieties (treatments) x 5 fertility blocks, yield in Mg/ha
treat <- rep(c("V1", "V2", "V3", "V4"), times = 5)
block <- rep(c("B1", "B2", "B3", "B4", "B5"), each = 4)
yield <- c(3.30, 3.95, 4.25, 3.80,    # B1
           3.85, 4.10, 4.80, 3.95,    # B2
           4.20, 4.80, 4.95, 4.30,    # B3
           4.35, 5.05, 5.40, 4.60,    # B4
           4.90, 5.00, 5.60, 4.85)    # B5

wheat <- data.frame(treat = factor(treat),
                    block = factor(block),
                    yield)


# anova table
a <- 4
b <- 5
N <- a*b

CF <- sum(wheat$yield)^2 / N
SST <- sum(wheat$yield^2) - CF

sum_trt <- tapply(wheat$yield, wheat$treat, sum)
sum_bl <- tapply(wheat$yield, wheat$block, sum)

SS_trt <- sum(sum_trt^2) / b - CF
SS_bl <- sum(sum_bl^2) / a - CF

SSE <- SST - SS_trt - SS_bl

df_trt <- a-1
df_bl <- b-1
df_error <- (a-1) * (b-1)

MS_trt <- SS_trt / df_trt
MS_bl <- SS_bl / df_bl
MSE <- SSE / df_error

F_calc_trt <- MS_trt / MSE
F_calc_bl <- MS_bl / MSE

F_table_trt <- qf(0.95, df_trt, df_error)
F_table_bl <- qf(0.95, df_bl, df_error)

c(SS_treat = SS_trt,
  SS_block = SS_bl,
  SSE = SSE,
  F_calc_trt = F_calc_trt,
  F_table_trt = F_table_trt,
  F_calc_bl = F_calc_bl,
  F_table_bl = F_table_bl)

# aov() function
model <- aov(yield ~ treat + block, data = wheat)
summary(model)

# Estimating Treatment and Block Effects
grand_mean <- mean(wheat$yield)
trt_mean <- tapply(wheat$yield, wheat$treat, mean)
bl_mean <- tapply(wheat$yield, wheat$block, mean)

tau_hat <- trt_mean - grand_mean
beta_hat <- bl_mean - grand_mean

cbind(trt_mean = trt_mean,
      tau_hat = tau_hat)

cbind(bl_mean = bl_mean,
      beta_hat = beta_hat)

sum(tau_hat)
sum(beta_hat)

# model adequecy checks
res <- residuals(model)
fit <- fitted(model)

# normality check - QQ plot
qqnorm(res, col = "maroon", pch = 16,
       main = "Normal QQ Plot of Residuals")
qqline(res, col = "pink", lwd = 2)

# equal variance
plot(fit, res,
     pch = 19,
     col = "maroon",
     xlab = "Fitted values", ylab = "Residuals",
     main = "Residuals vs Fitted")
abline(h = 0, lyd = 2, col = "pink")

# independence
plot(seq_along(res), res,
     pch = 19,
     col = "maroon",
     xlab = "Run Order", ylab = "Residuals",
     main = "Residuals vs Run Order")
abline(h = 0, lyd = 2, col = "pink")

# tukey hsd
TukeyHSD(model, "treat", conf.level = 0.95)
TukeyHSD(model, "block", conf.level = 0.95)

