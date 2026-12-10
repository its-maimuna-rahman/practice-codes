# =============== improved monte carlo ==============================
set.seed(007)

mc_integral <- function(ftn, a, b, n) {
  u <- runif(n, a, b)
  x <- sapply(u, ftn)
  return(mean(x) * (b-a))
}

f <- function(x) x^3 - 7*x^2 + 1
mc_integral(f, 0, 1, 10000)

# ================= importance sampling =============================
 
# =========== Rare Event in Standard Normal P(Z > 5) ================= 
set.seed(123)
n <- 1e5

# crude monte carlo
z <- rnorm(n)
est_crude <- mean(z > 5)
est_crude                     # ans 0

# Importance sampling using N(5, 1)
y <- rnorm(n, 5, 1)
f <- dnorm(y, 0, 1)
g <- dnorm(y, 5, 1)
w <- f / g

est_IS <- mean((y > 5) * w)
est_IS                         # ans 2.860238e-07

c(Crude_MC = est_crude,
  Importance_Sampling = est_IS,
  True_value = 1 - pnorm(5))

# ====================== exponential distribution ======================
set.seed(2025)
n <- 1e5
true_value <- 2

# Crude MC
z <- rexp(n)
est_crude_exp <- mean(z^2)
var_crude_exp <- var(z^2) / n

# Importance Sampling
set.seed(2025)
lambda = 0.5

y <- rexp(n, rate = lambda)
f <- dexp(y, 1)
g <- dexp(y, lambda)  
w <- f / g

est_IS_exp <- mean((y^2) * w)
var_IS_exp <- var((y^2) * w) / n

c(true_value = true_value,
  Crude_estimation = est_crude_exp,
  Crude_variance = var_crude_exp,
  IS_estimation = est_IS_exp,
  IS_variance = var_IS_exp)

# true_value     Crude_estimation   Crude_variance   IS_estimation  IS_variance 
# 2.000000e+00   2.002522e+00       1.942041e-04     1.990560e+00   2.318563e-05 

# ======================= example 3 ================================

set.seed(777)
n <- 100000
h <- function(x) 1 / (1+exp(-x))

# crude mc
z <- rnorm(n, 0, 1)
est_crude3 <- mean(h(z))
var_crude3 <- var(h(z)) / n

# IS
set.seed(777)

y <- rnorm(n, 2, 1)
f <- dnorm(y, 0, 1)
g <- dnorm(y, 2, 1)
w <- f/g

est_IS3 <- mean(h(y) * w)
var_IS3 <- var(h(y) * w) / n

c(Crude_estimation = est_crude3,
  Crude_variance = var_crude3,
  IS_estimation = est_IS3,
  IS_variance = var_IS3)

# Crude_estimation   Crude_variance    IS_estimation    IS_variance 
# 5.002870e-01       4.330366e-07      4.997005e-01     1.977160e-05

# ================== antithetic - integration of 1-x^2 =================================

g <- function(x) 1-x^2

N <- 5000 # num of estimates
n <- 50   # num of sample size per est

# std MC
u_std <- matrix(runif(2*n*N), ncol = N)
theta_std <- colMeans(g(u_std))

# antithetic
u_anti <- matrix(runif(n*N), ncol = N)
theta_anti <- 0.5 * (colMeans(g(u_anti)) + 
                     colMeans(g(1- u_anti)))

c(std_var = var(theta_std),
  anti_var = var(theta_anti),
  reduction = (var(theta_std) - var(theta_anti)) / var(theta_std) * 100)

# =============== antithetic beta dist ====================================

beta_antithetic <- function(z, w, n = 1000, N = 1000) {
  ftn <- function(x) x^(z-1) * (1-x)^(w-1)
  
  u_std <- runif(n*N)
  theta_std <- colMeans(matrix(ftn(u_std), ncol = N))
  
  u_anti <- runif(n * (N/2))
  theta_1 <- colMeans(matrix(ftn(u_anti), ncol = N/2))
  theta_2 <- colMeans(matrix(ftn(1 - u_anti), ncol = N/2))
  theta_anti <- 0.5 * (theta_1 + theta_2)
  
  # Results
  list(
    standard   = c(mean = mean(theta_std),  var = var(theta_std)),
    antithetic = c(mean = mean(theta_anti), var = var(theta_anti)),
    reduction  = 100 * (var(theta_std) - var(theta_anti)) / var(theta_std)
  )
}
result <- beta_antithetic(0.5, 2)
print(result)

# ====================== antithetic normal dist ================================
set.seed(007)
antithetic_normal <- function(n=1000, mu=0, sigma=1) {
  
  U <- runif(n/2)
  X1 <- qnorm(U, mu, sigma)
  X2 <- qnorm(1-U, mu, sigma)
  
  c(X1, X2)
}

n <- 10000
std_norm <- rnorm(n)
anti_norm <- antithetic_normal(n)

c(standard_variance = var(std_norm),
  antithetic_variance = var(anti_norm),
  standard_mean = mean(std_norm),
  antithetic_mean = mean(anti_norm))

# Check correlation between antithetic pairs
V <- runif(n/2)
pairs <- cbind(qnorm(V), qnorm(1-V))
cat ("Correlation between antithetic pairs:", cor(pairs[ ,1], pairs[ ,2]), "\n")