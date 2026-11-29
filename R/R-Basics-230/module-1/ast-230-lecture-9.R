set.seed(123)

# Select 10 numbers from 0 to 100
sample(x = 0:100, size = 10, replace = F) # replace=FALSE
sample(x = 0:100, size = 10, replace = T) # replace=TRUE

# Select students’ grades randomly
sample(x = LETTERS[1:4], size = 10, replace = T)

# Tossing a fair coin 10 times
sample(x = c("H", "T"), size = 10, replace = T)

# Tossing a biased coin 10 times
sample(x = c("H", "T"), size = 10, replace = T, prob = c(0.7, 0.25))

# Density Function (d)	Cumulative Distribution (p)	Quantile (q)	Random Variates (r)

# binomial
dbinom(x = 8, size = 10, prob = 0.75)
pbinom(q = 8, size = 10, prob = 0.75)
qbinom(p = .75, size = 10, prob = 0.75)
rbinom(n = 8, size = 10, prob = 0.75)

# normal
dnorm(x = 5, mean = 0, sd = 1)       # dist value
pnorm(q = 2, mean = 0, sd = 1)       # F(x)
qnorm(p = 0.99, mean = 0, sd = 1)    # z score
rnorm(n = 10, mean = 100, sd = 3)    # random number of normal dist

# Think of them as mathematical inverses of each other: pnorm takes a value (q)
# and tells you its percentile (p), while qnorm takes a percentile (p) and tells
# you its corresponding value (q).

# ==============================================================================

# What n means: The number of independent simulations
# • Example Output: [6, 5, 7, 6, 4] (Each number represents how many Heads you
# got out of 8 flips in that specific experiment).
rbinom(n = 5, prob = 0.75, size = 8)

# • What x means: The exact number of successes you want to evaluate.
# What it does: Calculates the Probability Mass Function (PMF). It gives you
# the exact probability of getting exactly 5 successes out of 8 trials.
dbinom(x = 5, prob = 0.75, size = 8)

# • What q means: The maximum value cutoff on the x-axis.
# • What it does: Calculates the Cumulative Distribution Function (CDF).  (0 to 5)
pbinom(q = 5, prob = 0.75, size = 8)

# • What p means: A target cumulative probability (percentile) between 0 and 1.
# What it does: The Inverse CDF (Quantile function). It tells you the smallest
# integer number of successes required to reach or exceed that cumulative probability p.
qbinom(p = .75, prob = 0.75, size = 8)
