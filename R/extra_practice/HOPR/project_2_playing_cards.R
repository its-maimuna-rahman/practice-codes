# ----------------- Project 2: Playing Cards -----------------


# ----------------- Chapter 3: R Objects -----------------

# Card vectors

text <- c("ace", "hearts")

# store the face names of a royal flush in an atomic vector.
# Which type should the vector be?

hand <- c("ace", "king", "queen", "jack", "ten")
hand
typeof(hand)

# Royal flush matrix

# build a 5 x 2 character matrix of a royal flush
# (five face names, all "spades")

hand1 <- c("ace", "king", "queen", "jack", "ten",
           "spades", "spades", "spades", "spades", "spades")
matrix(hand1, nrow = 5)
matrix(hand1, ncol = 2)
dim(hand1) <- c(5, 2)

hand2 <- c("ace", "spades", "king", "spades", "queen", "spades",
           "jack", "spades", "ten", "spades")
matrix(hand2, nrow = 5, byrow = TRUE)
matrix(hand2, ncol = 2, byrow = TRUE)

# Card coercion vs. list

# combine "ace", "hearts" and 1 into one atomic vector.
# What type of vector comes out?

card <- c("ace", "hearts", 1)
card
typeof(card)

# store the ace of hearts and its value of 1 in a list,
# without turning 1 into a string

card <- list("ace", "hearts", 1)
card

# Data frames & building the deck

list(face = "ace", suit = "hearts", value = 1)
c(face = "ace", suit = "hearts", value = "one")

df <- data.frame(face = c("ace", "two", "six"),
                 suit = c("clubs", "clubs", "clubs"),
                 value = c(1, 2, 3))
df

typeof(df)
class(df)
str(df)

df <- data.frame(face = c("ace", "two", "six"),
                 suit = c("clubs", "clubs", "clubs"),
                 value = c(1, 2, 3),
                 stringsAsFactors = FALSE)

deck <- data.frame(
  face = rep(c("king", "queen", "jack", "ten", "nine", "eight", "seven",
               "six", "five", "four", "three", "two", "ace"), times = 4),
  suit = rep(c("spades", "clubs", "diamonds", "hearts"), each = 13),
  value = rep(c(13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1), times = 4)
)
deck

# Inspecting & saving the deck

head(deck)
head(deck, 10)

write.csv(deck, file = "deck.csv", row.names = FALSE)


# ----------------- Chapter 4: R Notation -----------------

# Positive integers

deck[1, 1]
deck[1, c(1, 2, 3)]

new <- deck[1, c(1, 2, 3)]
new

deck[c(1, 1), c(1, 2, 3)]

deck[1:2, 1:2]
deck[1:2, 1]
deck[1:2, 1, drop = FALSE]

# Negative integers

deck[-(2:52), 1:3]

# Zero

deck[0, 0]

# Blank spaces

deck[1, ]
deck[, 1]

# Logical values

deck[1, c(TRUE, TRUE, FALSE)]

rows <- c(TRUE, rep(FALSE, 51))
deck[rows, ]

# Names

deck[1, c("face", "suit", "value")]
deck[, "value"]

# Deal a card

# finish deal() so it returns the first row of a data frame

deal <- function(cards) {
  cards[1, ]
}

deal(deck)
deal(deck)

# Shuffle the deck

deck2 <- deck[1:52, ]
deck3 <- deck[c(2, 1, 3:52), ]
head(deck3)

set.seed(007)
random <- sample(1:52, size = 52)
deck4 <- deck[random, ]
head(deck4)

# write shuffle(cards) that returns a randomly shuffled copy

shuffle <- function(cards) {
  random <- sample(1:52, size = 52)
  cards[random, ]
}

deal(deck)
deck2 <- shuffle(deck)
deal(deck2)

# Dollar sign access on deck

mean(deck$value)
median(deck$value)


# ----------------- Chapter 5: Modifying Values -----------------

# War: changing ace values in place

deck2 <- deck

deck2$new <- 1:52
deck2$new <- NULL

deck2[c(13, 26, 39, 52), ]

deck2$value[c(13, 26, 39, 52)] <- c(14, 14, 14, 14)
deck2$value[c(13, 26, 39, 52)] <- 14
head(deck2, 13)

# War (shuffled): logical subsetting

deck3 <- shuffle(deck)
deck3$value[deck3$face == "ace"] <- 14
deck3

# extract the face column of deck2, test for aces, and count them

deck2$face == "ace"
sum(deck2$face == "ace")

# Hearts: scoring hearts & queen of spades

deck4 <- deck
deck4$value <- 0
deck4

# in hearts every card of the suit "hearts" is worth 1

deck4$value[deck4$suit == "hearts"] <- 1
deck4

queenOfSpades <- deck4$face == "queen" & deck4$suit == "spades"
deck4$value[queenOfSpades] <- 13
deck4[queenOfSpades, ]

# Blackjack: face cards and NA aces

deck5 <- deck
facecard <- deck5$face %in% c("king", "queen", "jack")
deck5$value[facecard] <- 10
head(deck5, 13)

deck5$value[deck5$face == "ace"] <- NA
head(deck5, 13)


# ----------------- Chapter 6: Environments -----------------

head(globalenv()$deck, 3)

DECK <- deck
deal <- function() {
  card <- deck[1, ]
  deck <- deck[-1, ]
  card
}

# if deal() is redefined at the command line, will R find deck?

deal <- function() {
  deck[1, ]
}

environment(deal)
deal()

# rewrite deal() so the dealt card is removed from the global deck

deal <- function() {
  card <- deck[1, ]
  assign("deck", deck[-1, ], envir = globalenv())
  card
}

deal()
deal()

# rewrite shuffle() so it replaces the global deck with
# a fresh shuffle of the backup DECK

shuffle <- function() {
  random <- sample(1:52, size = 52)
  assign("deck", DECK[random, ], envir = globalenv())
}

shuffle()
deal()

# Closures: encapsulating deck state

setup <- function(deck) {
  DECK <- deck

  DEAL <- function() {
    card <- deck[1, ]
    assign("deck", deck[-1, ], envir = parent.env(environment()))
    card
  }

  SHUFFLE <- function() {
    random <- sample(1:52, size = 52)
    assign("deck", DECK[random, ], envir = parent.env(environment()))
  }

  list(deal = DEAL, shuffle = SHUFFLE)
}

cards <- setup(deck)
deal <- cards$deal
shuffle <- cards$shuffle

rm(deck)
shuffle()
deal()
deal()
