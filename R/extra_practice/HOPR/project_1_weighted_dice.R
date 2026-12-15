# ----------------- Project 1: Weighted Dice -----------------


# ----------------- Chapter 1: The Very Basics -----------------

# Creating the die

die <- 1:6
die

# Sampling and rolling with replacement

sample(x = die, size = 1)
sample(die, size = 1)
sample(die, 1)
sample(size = 1, x = die)

sample(die, size = 2)
sample(die, size = 2, replace = TRUE)

dice <- sample(die, size = 2, replace = TRUE)
dice
sum(dice)
dice

# Writing roll()

roll <- function() {
  die <- 1:6
  dice <- sample(die, size = 2, replace = TRUE)
  sum(dice)
}

roll()
roll
roll()

# Arguments: roll2()

roll2 <- function(bones) {
  dice <- sample(bones, size = 2, replace = TRUE)
  sum(dice)
}

roll2(bones = 1:4)
roll2(bones = 1:6)
roll2(1:20)

roll2 <- function(bones = 1:6) {
  dice <- sample(bones, size = 2, replace = TRUE)
  sum(dice)
}

roll2()
roll2(bones = 1:4)
roll2(bones = 1:20)


# ----------------- Chapter 2: Packages and Help Pages -----------------

# Loading ggplot2

# install.packages("ggplot2")
library("ggplot2")

# Simulating fair dice rolls

replicate(10, roll())

rolls <- replicate(10000, roll())
qplot(rolls, binwidth = 1)

# Weighting the die

# rewrite roll() so 1-5 come up with probability 1/8
# and 6 with probability 3/8, then roll 10,000 times

roll <- function() {
  die <- 1:6
  dice <- sample(die, size = 2, replace = TRUE,
                 prob = c(1/8, 1/8, 1/8, 1/8, 1/8, 3/8))
  sum(dice)
}

rolls <- replicate(10000, roll())
qplot(rolls, binwidth = 1)
