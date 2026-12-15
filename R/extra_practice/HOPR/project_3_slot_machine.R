# ----------------- Project 3: Slot Machine -----------------


# ----------------- Chapter 7: Programs -----------------

# Slot symbols

get_symbols <- function() {
  wheel <- c("DD", "7", "BBB", "BB", "B", "C", "0")
  sample(wheel, size = 3, replace = TRUE,
         prob = c(0.03, 0.03, 0.06, 0.1, 0.25, 0.01, 0.52))
}

get_symbols()
get_symbols()

# Building blocks for score()

# write a test that is TRUE only when all three symbols match

symbols <- c("7", "7", "7")
symbols[1] == symbols[2] & symbols[2] == symbols[3]
symbols[1] == symbols[2] && symbols[2] == symbols[3]
all(symbols == symbols[1])
length(unique(symbols)) == 1

# write a test that is TRUE when symbols contains only bars

symbols <- c("B", "BBB", "BB")
all(symbols %in% c("B", "BB", "BBB"))

# Lookup tables

payouts <- c("DD" = 100, "7" = 80, "BBB" = 40, "BB" = 25,
             "B" = 10, "C" = 10, "0" = 0)
payouts["DD"]
unname(payouts["DD"])

symbols <- c("7", "7", "7")
unname(payouts[symbols[1]])

cherries <- 1
c(0, 2, 5)[cherries + 1]

# which elements of symbols are cherries?

symbols <- c("C", "DD", "C")
symbols == "C"

# count the cherries and the diamonds

sum(symbols == "C")
sum(symbols == "DD")

# make every diamond double the prize

diamonds <- sum(symbols == "DD")
prize <- 5
prize * 2 ^ diamonds

# score()

score <- function(symbols) {
  same <- symbols[1] == symbols[2] && symbols[2] == symbols[3]
  bars <- symbols %in% c("B", "BB", "BBB")

  if (same) {
    payouts <- c("DD" = 100, "7" = 80, "BBB" = 40, "BB" = 25,
                 "B" = 10, "C" = 10, "0" = 0)
    prize <- unname(payouts[symbols[1]])
  } else if (all(bars)) {
    prize <- 5
  } else {
    cherries <- sum(symbols == "C")
    prize <- c(0, 2, 5)[cherries + 1]
  }

  diamonds <- sum(symbols == "DD")
  prize * 2 ^ diamonds
}

# play()

play <- function() {
  symbols <- get_symbols()
  print(symbols)
  score(symbols)
}

play()


# ----------------- Chapter 8: S3 -----------------

one_play <- play()
attributes(one_play)
attr(one_play, "symbols") <- c("B", "0", "B")
attr(one_play, "symbols")
one_play + 1

# slot_display()

slot_display <- function(prize) {
  symbols <- attr(prize, "symbols")
  symbols <- paste(symbols, collapse = " ")
  string <- paste(symbols, prize, sep = "\n$")
  cat(string)
}

slot_display(one_play)

# change play() so it returns the prize with a "symbols" attribute
# and does not print the symbols

play <- function() {
  symbols <- get_symbols()
  prize <- score(symbols)
  attr(prize, "symbols") <- symbols
  prize
}

play <- function() {
  symbols <- get_symbols()
  structure(score(symbols), symbols = symbols)
}

two_play <- play()
two_play
slot_display(play())

# Method dispatch

class(one_play) <- "slots"
args(print)

print.slots <- function(x, ...) {
  cat("I'm using the print.slots method")
}

print(one_play)
one_play
rm(print.slots)

# write a print method for class "slots" that calls slot_display()

print.slots <- function(x, ...) {
  slot_display(x)
}

one_play

# make every result of play() have class "slots"

play <- function() {
  symbols <- get_symbols()
  structure(score(symbols), symbols = symbols, class = "slots")
}

class(play())
play()

play1 <- play()
play2 <- play()

c(play1, play2)
play1[1]


# ----------------- Chapter 9: Loops -----------------

# Expected value of the slot machine

# generate all 343 slot combinations

wheel <- c("DD", "7", "BBB", "BB", "B", "C", "0")
combos <- expand.grid(wheel, wheel, wheel, stringsAsFactors = FALSE)
head(combos, 3)

# turn the probabilities from get_symbols() into a named lookup vector

prob <- c("DD" = 0.03, "7" = 0.03, "BBB" = 0.06,
          "BB" = 0.1, "B" = 0.25, "C" = 0.01, "0" = 0.52)

combos$prob1 <- prob[combos$Var1]
combos$prob2 <- prob[combos$Var2]
combos$prob3 <- prob[combos$Var3]
head(combos, 3)

combos$prob <- combos$prob1 * combos$prob2 * combos$prob3
head(combos, 3)
sum(combos$prob)

# score all 343 combinations with a for loop, then
# compute the expected payout

combos$prize <- NA

for (i in 1:nrow(combos)) {
  symbols <- c(combos[i, 1], combos[i, 2], combos[i, 3])
  combos$prize[i] <- score(symbols)
}
head(combos, 3)
sum(combos$prize * combos$prob)

# let "DD" act as a wild card while still doubling the prize
# for each diamond

score <- function(symbols) {
  diamonds <- sum(symbols == "DD")
  cherries <- sum(symbols == "C")

  slots <- symbols[symbols != "DD"]
  same <- length(unique(slots)) == 1
  bars <- slots %in% c("B", "BB", "BBB")

  if (diamonds == 3) {
    prize <- 100
  } else if (same) {
    payouts <- c("7" = 80, "BBB" = 40, "BB" = 25,
                 "B" = 10, "C" = 10, "0" = 0)
    prize <- unname(payouts[slots[1]])
  } else if (all(bars)) {
    prize <- 5
  } else if (cherries > 0) {
    prize <- c(0, 2, 5)[cherries + diamonds + 1]
  } else {
    prize <- 0
  }

  prize * 2^diamonds
}

# recalculate combos$prize and find the true expected value

for (i in 1:nrow(combos)) {
  symbols <- c(combos[i, 1], combos[i, 2], combos[i, 3])
  combos$prize[i] <- score(symbols)
}
sum(combos$prize * combos$prob)

# while and repeat loops

plays_till_broke <- function(start_with) {
  cash <- start_with
  n <- 0
  while (cash > 0) {
    cash <- cash - 1 + play()
    n <- n + 1
  }
  n
}

plays_till_broke(100)

plays_till_broke <- function(start_with) {
  cash <- start_with
  n <- 0
  repeat {
    cash <- cash - 1 + play()
    n <- n + 1
    if (cash <= 0) {
      break
    }
  }
  n
}

plays_till_broke(100)


# ----------------- Chapter 10: Speed -----------------

# Vectorized slot machine in practice

winnings <- vector(length = 1000000)
system.time(for (i in 1:1000000) {
  winnings[i] <- play()
})
mean(winnings)

get_many_symbols <- function(n) {
  wheel <- c("DD", "7", "BBB", "BB", "B", "C", "0")
  vec <- sample(wheel, size = 3 * n, replace = TRUE,
                prob = c(0.03, 0.03, 0.06, 0.1, 0.25, 0.01, 0.52))
  matrix(vec, ncol = 3)
}

get_many_symbols(5)

# follow score_many() step by step on this 6-row test matrix

symbols <- matrix(
  c("DD", "DD", "DD",
    "C",  "DD", "0",
    "B",  "B",  "B",
    "B",  "BB", "BBB",
    "C",  "C",  "0",
    "7",  "DD", "DD"),
  nrow = 6, byrow = TRUE
)

# write a fully vectorized score_many() for an n x 3 matrix

score_many <- function(symbols) {
  cherries <- rowSums(symbols == "C")
  diamonds <- rowSums(symbols == "DD")

  prize <- c(0, 2, 5)[cherries + diamonds + 1]
  prize[!cherries] <- 0

  same <- symbols[, 1] == symbols[, 2] & symbols[, 2] == symbols[, 3]
  payouts <- c("DD" = 100, "7" = 80, "BBB" = 40,
               "BB" = 25, "B" = 10, "C" = 10, "0" = 0)
  prize[same] <- payouts[symbols[same, 1]]

  bars <- symbols == "B" | symbols == "BB" | symbols == "BBB"
  all_bars <- bars[, 1] & bars[, 2] & bars[, 3] & !same
  prize[all_bars] <- 5

  two_wilds <- diamonds == 2
  one <- two_wilds & symbols[, 1] != symbols[, 2] & symbols[, 2] == symbols[, 3]
  two <- two_wilds & symbols[, 1] != symbols[, 2] & symbols[, 1] == symbols[, 3]
  three <- two_wilds & symbols[, 1] == symbols[, 2] & symbols[, 2] != symbols[, 3]
  prize[one] <- payouts[symbols[one, 1]]
  prize[two] <- payouts[symbols[two, 2]]
  prize[three] <- payouts[symbols[three, 3]]

  one_wild <- diamonds == 1
  wild_bars <- one_wild & (rowSums(bars) == 2)
  prize[wild_bars] <- 5

  one <- one_wild & symbols[, 1] == symbols[, 2]
  two <- one_wild & symbols[, 2] == symbols[, 3]
  three <- one_wild & symbols[, 3] == symbols[, 1]
  prize[one] <- payouts[symbols[one, 1]]
  prize[two] <- payouts[symbols[two, 2]]
  prize[three] <- payouts[symbols[three, 3]]

  unname(prize * 2^diamonds)
}

score_many(symbols)

play_many <- function(n) {
  symb_mat <- get_many_symbols(n = n)
  data.frame(w1 = symb_mat[, 1], w2 = symb_mat[, 2],
             w3 = symb_mat[, 3], prize = score_many(symb_mat))
}

system.time(play_many(10000000))
