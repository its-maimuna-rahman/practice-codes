# Sylhet tea Latin Square 2024 (illustrative figures)
row <- factor(rep(1:4, each = 4))
col <- factor(rep(1:4, times = 4))

trt <- matrix(c("A", "B", "C", "D",
                "B", "C", "D", "A",
                "C", "D", "A", "B",
                "D", "A", "B", "C"))

yield <- c(3.80, 4.95, 5.15, 4.30,
           4.75, 5.55, 4.50, 4.85,
           5.45, 5.10, 4.95, 5.30,
           4.65, 5.10, 5.60, 5.95)

tea <- data.frame(row, col, trt, yield)
tea

# anova
p <- 4
N <- p^2

CF <- sum(tea$yield)^2 / N
SST <- sum(tea$yield^2) - CF

trt_sum <- tapply(tea$yield, tea$trt, sum)
row_sum <- tapply(tea$yield, tea$row, sum)
col_sum <- tapply(tea$yield, tea$col, sum)   

SS_trt <- sum(trt_sum^2) / p - CF 
SS_row <- sum(row_sum^2) / p - CF 
SS_col <- sum(col_sum^2) / p - CF 
 
SSE <- SST - SS_trt - SS_row - SS_col

df_trt <- p-1
df_row <- p-1
df_col <- p-1
df_error <- (p-1) * (p-2)

MS_trt <- SS_trt / df_trt
MS_row <- SS_row / df_row
MS_col <- SS_col / df_col
MSE <- SSE / df_error

F_calc_trt <- MS_trt / MSE
F_calc_row <- MS_row / MSE
F_calc_col <- MS_col / MSE

F_tab_trt <- qf(0.95, df_trt, df_error)
F_tab_row <- qf(0.95, df_row, df_error)
F_tab_col <- qf(0.95, df_col, df_error)

c(SS_trt = SS_trt,
  SS_row = SS_row,
  SS_col = SS_col,
  SSE = SSE,
  MS_trt = MS_trt,
  MS_row = MS_row,
  MS_col = MS_col,
  MSE = MSE)

c(F_calc_trt = F_calc_trt,
  F_tab_trt = F_tab_trt,
  F_calc_row = F_calc_row,
  F_tab_row = F_tab_row,
  F_calc_col = F_calc_col,
  F_tab_col = F_tab_col)

# aov()
model <- aov(yield ~ trt + row + col, data = tea)
summary(model)

# estimated effect
grand_mean <- mean(tea$yield)

trt_mean <- tapply(tea$yield, tea$trt, mean)
row_mean <- tapply(tea$yield, tea$row, mean)
col_mean <- tapply(tea$yield, tea$col, mean)

tau_hat   <- trt_mean - grand_mean
alpha_hat <- row_mean - grand_mean
beta_hat  <- col_mean - grand_mean

cbind(trt_mean, tau_hat)
cbind(row_mean, alpha_hat)
cbind(col_mean, beta_hat)

# model adequacy
res <- residuals(model)
fit <- fitted(model)

# normality
qqnorm(res, pch = 16, col = "maroon")
qqline(res, lwd = 2, col = "pink")

# constant variance
plot(fit, res,
     pch = 16,
     col = "maroon",
     xlab = "Fitted",
     ylab = "Residuals")
abline(h = 0, lty = 2, col = "pink")

# independence
plot(seq_along(res), res,
     pch = 16,
     type = "b",             # ***************************
     col = "maroon",
     xlab = "Run Order",
     ylab = "Residuals")
abline(h = 0, lty = 2, col = "pink")

# Tukey HSD
TukeyHSD(model, "trt", conf.level = 0.95)
