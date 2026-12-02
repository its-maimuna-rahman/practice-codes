# Four fertilizer treatments, five replicates each
treat <- rep(c("Urea", "NPK", "Compost", "Mixed"), each = 5)
yield <- c(4.2, 4.8, 4.0, 4.5, 4.4,    # Urea
           5.3, 4.7, 5.1, 5.5, 4.9,    # NPK
           4.1, 3.8, 4.3, 3.9, 4.2,    # Compost
           5.4, 5.9, 5.3, 5.7, 5.6)    # Mixed

rice <- data.frame(treat = factor(treat), yield)
rice

tapply(rice$yield, rice$treat, mean)

# boxplot
boxplot(yield ~ treat, data = rice,
        main = "Bari Rice Trial 2024",
        xlab = "Fertilizer",
        ylab = "Rice yield (Mg/ha)",
        col = "pink",
        border = "maroon")

# ANOVA table construction
a <- 4
n <- 5
N <- a*n

CF <- sum(rice$yield)^2 / N
SST <- sum(rice$yield^2) - CF

trt_sum <- tapply(rice$yield, rice$treat, sum)
SS_trt <- sum(trt_sum^2) / n - CF

SSE <- SST - SS_trt

df_trt <- a-1
df_e <- N-a

MS_trt <- SS_trt / df_trt
MSE <- SSE / df_e

F_calc <- MS_trt / MSE
F_tab <- qf(0.95, df_trt, df_e)

c(SS_treat = SS_trt,
  SSE = SSE,
  MS_treat = MS_trt,
  MSE = MSE,
  F_calc = F_calc,
  F_tab = F_tab)

# ONE LINE ANOVE WITH aov()

model <- aov(yield ~ treat, data = rice)
summary(model)

# model adequecy test

# residuals and fitted values
res <- residuals(model)
fit <- fitted(model)

# normality : QQ plot
qqnorm(res, pch = 19, col = "maroon") # ***********************
qqline(res, lwd = 2, col = "pink")    # ***********************

# equal variance
plot(fit, res,
     pch = 19,
     col = "maroon",
     xlab = "residuals",
     ylab = "fitted values",
     main = "Residuals vs Fitted Value",
     )
abline(h = 0, lty = 2, col = "darkblue") # **********************

# independence
plot(seq_along(res), res,
     type = "b",         # **************************************
     ch = 16,
     col = "maroon",
     xlab = "residuals",
     ylab = "run order",
     main = "Residuals vs Run Order",
     )
abline(h = 0, lty = 2, col = "darkblue")

# 4 plots together with a buildin function
plot(model)

# confidence interval

# 95% one at a time CI for the NPK mean
y_npk <- mean(rice$yield[rice$treat == "NPK"])
se <- sqrt(MSE / N)
t_crit <- qt(0.975, df_e)

c(lower = y_npk - (t_crit * se),
  upper = y_npk + (t_crit * se))

# bonferroni simuntaneous CIs
r <- a
t_crit_bonf <- qt(1 - 0.05/(2*r), df_e)
means <- tapply(rice$yield, rice$treat, mean)

bonf_ci <- data.frame(
  treat = names(means),
  mean = means,
  lower = means - (t_crit_bonf * se),
  upper = means + (t_crit_bonf * se)
)
bonf_ci

# Tukey HSD
TukeyHSD(model, conf.level = 0.95)
