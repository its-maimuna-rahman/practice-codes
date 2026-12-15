# ----------------- Discrete Codes: Standalone Chapter Concepts & Book Appendices -----------------
# Contains all R code outside the 3 core projects:
#   Part I  - Standalone R concept demos from Chapters 1-10
#   Part II - Appendices B, C, D, and E (Packages, Data I/O, Debugging)


# ----------------- PART I: STANDALONE CONCEPTS FROM PROJECT CHAPTERS -----------------


# ----------------- Chapter 1: The Very Basics (Standalone Concepts) -----------------

# R as a calculator

1 + 1
100:130

2 * 3
4 - 1
6 / (4 - 1)
1:6

# start with any number, add 2, multiply by 3, subtract 6,
# divide by 3. Do you get the number you started with?

10 + 2
12 * 3
36 - 6
30 / 3

# Objects & naming

a <- 1
a
a + 2

Name <- 1
name <- 0
Name + 1

my_number <- 1
my_number <- 999
my_number

ls()

# Element-wise execution, vector recycling & matrix multiplication

die <- 1:6

die - 1
die / 2
die * die

die + 1:2
die + 1:4

die %*% die
die %o% die

# Built-in functions & empty function constructor

round(3.1415)
factorial(3)
mean(1:6)
mean(die)
median(die)
sd(die)
round(mean(die))

sample(x = 1:4, size = 2)

args(round)
round(3.1415, digits = 2)

my_function <- function() {}


# ----------------- Chapter 2: Packages and Help Pages (Standalone Concepts) -----------------

library("ggplot2")

# Scatterplot with two vectors

x <- c(-1, -0.8, -0.6, -0.4, -0.2, 0, 0.2, 0.4, 0.6, 0.8, 1)
x

y <- x^3
y

qplot(x, y)

# Histograms with a single vector

x <- c(1, 2, 2, 2, 3, 3)
qplot(x, binwidth = 1)

x2 <- c(1, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 4)
qplot(x2, binwidth = 1)

# how many bars will x3 have, where will they appear,
# and how high will each be?

x3 <- c(0, 1, 1, 2, 2, 2, 3, 3, 4)
qplot(x3, binwidth = 1)

# Replicate & help pages

replicate(3, 1 + 1)

?sqrt
?log10
?sample
??log


# ----------------- Chapter 3: R Objects (Standalone Concepts) -----------------

# Atomic vectors

die <- c(1, 2, 3, 4, 5, 6)
die
is.vector(die)

five <- 5
is.vector(five)
length(five)
length(die)

int <- c(1L, 5L)
num <- c(1, 5)
sum(num)

# Doubles & integers

typeof(die)

int <- c(-1L, 2L, 4L)
int
typeof(int)

sqrt(2)^2 - 2

# Characters

text <- c("Hello", "World")
text
typeof(text)
typeof("Hello")

# which of these are character strings and which are numbers?

typeof(1)
typeof("1")
typeof("one")

# Logicals

3 > 4

logic <- c(TRUE, FALSE, TRUE)
logic
typeof(logic)
typeof(F)

# Complex and raw

comp <- c(1 + 1i, 1 + 2i, 1 + 3i)
comp
typeof(comp)

raw(3)
typeof(raw(3))

# Attributes, names & dim

attributes(die)

names(die)
names(die) <- c("one", "two", "three", "four", "five", "six")
names(die)
attributes(die)

die
die + 1

names(die) <- c("uno", "dos", "tres", "quatro", "cinco", "seis")
names(die)
names(die) <- NULL
names(die)
die

dim(die) <- c(2, 3)
die

dim(die) <- c(3, 2)
die

dim(die) <- c(1, 2, 3)
die

# Matrices & arrays

m <- matrix(die, nrow = 2)
m

m <- matrix(die, nrow = 2, byrow = TRUE)
m

ar <- array(c(11:14, 21:24, 31:34), dim = c(2, 2, 3))
ar

# Class

dim(die) <- c(2, 3)
die
typeof(die)
class(die)
attributes(die)

class("Hello")
class(5)

# Dates and times

now <- Sys.time()
now
typeof(now)
class(now)
unclass(now)

mil <- 1000000
mil
class(mil) <- c("POSIXct", "POSIXt")
mil

# Factors

gender <- factor(c("male", "female", "female", "male"))
typeof(gender)
attributes(gender)
unclass(gender)
gender
as.character(gender)

# Coercion

sum(c(TRUE, TRUE, FALSE, FALSE))
as.character(1)
as.logical(1)
as.numeric(FALSE)

# Lists

list1 <- list(100:130, "R", list(TRUE, FALSE))
list1


# ----------------- Chapter 4: R Notation (Standalone Concepts) -----------------

vec <- c(6, 1, 3, 6, 10, 5)
vec[1:3]

lst <- list(numbers = c(1, 2), logical = TRUE, strings = c("a", "b", "c"))
lst[1]

lst$numbers
sum(lst$numbers)

lst[[1]]
lst["numbers"]
lst[["numbers"]]


# ----------------- Chapter 5: Modifying Values (Standalone Concepts) -----------------

# Changing values in place & logical subsetting

vec <- c(0, 0, 0, 0, 0, 0)
vec[1] <- 1000
vec

vec[c(1, 3, 5)] <- c(1, 1, 1)
vec[4:6] <- vec[4:6] + 1
vec[7] <- 0
vec

vec[c(FALSE, FALSE, FALSE, FALSE, TRUE, FALSE, FALSE)]

# Logical tests

1 > 2
1 > c(0, 1, 2)
c(1, 2, 3) == c(3, 2, 1)

1 %in% c(3, 4, 5)
c(1, 2, 3, 4) %in% c(3, 4, 5)

# Boolean operators

a <- c(1, 2, 3)
b <- c(1, 2, 3)
c <- c(1, 2, 4)
a == b & b == c

# write tests for: is w positive? is x between 10 and 20?
# is y the word February? is every value in z a day of the week?

w <- c(-1, 0, 1)
x <- c(5, 15)
y <- "February"
z <- c("Monday", "Tuesday", "Friday")

w > 0
x > 10 & x < 20
y == "February"
all(z %in% c("Monday", "Tuesday", "Wednesday", "Thursday",
             "Friday", "Saturday", "Sunday"))

# Missing information & is.na

1 + NA
NA == 1
mean(c(NA, 1:50))
mean(c(NA, 1:50), na.rm = TRUE)

NA == NA
c(1, 2, 3, NA) == NA

is.na(NA)
vec <- c(1, 2, 3, NA)
is.na(vec)


# ----------------- Chapter 6: Environments (Standalone Concepts) -----------------

library(rlang)
env_parents(last = empty_env())

# Working with environments

as.environment("package:stats")
globalenv()
baseenv()
emptyenv()

parent.env(globalenv())

ls(emptyenv())
ls(globalenv())

assign("new", "Hello Global", envir = globalenv())
globalenv()$new

# The active environment & assignment

environment()

new
new <- "Hello Active"
new

# Evaluation

show_env <- function() {
  a <- 1; b <- 2; c <- 3
  list(ran.in = environment(),
       parent = parent.env(environment()),
       objects = ls.str(environment()))
}

show_env()
environment(show_env)

foo <- "take me to your runtime"
show_env <- function(x = foo) {
  list(ran.in = environment(),
       parent = parent.env(environment()),
       objects = ls.str(environment()))
}

show_env()


# ----------------- Chapter 10: Speed (Standalone Vectorization Exercise) -----------------

change_symbols <- function(vec) {
  for (i in 1:length(vec)) {
    if (vec[i] == "DD") vec[i] <- "joker"
    else if (vec[i] == "C") vec[i] <- "ace"
    else if (vec[i] == "7") vec[i] <- "king"
    else if (vec[i] == "B") vec[i] <- "queen"
    else if (vec[i] == "BB") vec[i] <- "jack"
    else if (vec[i] == "BBB") vec[i] <- "ten"
    else vec[i] <- "nine"
  }
  vec
}

vec <- c("DD", "C", "7", "B", "BB", "BBB", "0")
many <- rep(vec, 1000000)

system.time(change_symbols(many))

# vectorize change_symbols() with logical subsetting

change_vec <- function(vec) {
  vec[vec == "DD"] <- "joker"
  vec[vec == "C"] <- "ace"
  vec[vec == "7"] <- "king"
  vec[vec == "B"] <- "queen"
  vec[vec == "BB"] <- "jack"
  vec[vec == "BBB"] <- "ten"
  vec[vec == "0"] <- "nine"
  vec
}

system.time(change_vec(many))

# vectorize it with a lookup table instead

change_vec2 <- function(vec) {
  tb <- c("DD" = "joker", "C" = "ace", "7" = "king", "B" = "queen",
          "BB" = "jack", "BBB" = "ten", "0" = "nine")
  unname(tb[vec])
}

system.time(change_vec2(many))


# ----------------- PART II: BOOK APPENDICES (B, C, D, E) -----------------


# ----------------- Appendices B & C: Installing, Loading, and Updating Packages -----------------

# install.packages("ggplot2")
# install.packages(c("ggplot2", "reshape2", "dplyr"))

# devtools::install_github("username/repo")

library(ggplot2)

library()

# update.packages(c("ggplot2", "reshape2", "dplyr"))


# ----------------- Appendix D: Loading and Saving Data in R -----------------

# Data sets in base R

help(package = "datasets")

iris
head(iris)

# Working directory

getwd()
list.files()

dir.create("data", showWarnings = FALSE)

# Reading plain-text files

poker <- data.frame(
  card = c("ace", "king", "queen", "jack"),
  suit = c("spades", "spades", "spades", "spades"),
  value = c(14, 13, 12, 11)
)

write.csv(poker, file = "data/poker.csv", row.names = FALSE)

poker <- read.table("data/poker.csv", sep = ",", header = TRUE)

poker <- read.table("data/poker.csv", sep = ",", header = TRUE, skip = 3, nrow = 5)

poker <- read.table("data/poker.csv", sep = ",", header = TRUE,
                    stringsAsFactors = FALSE)

options(stringsAsFactors = FALSE)

poker <- read.csv("data/poker.csv")

# Fixed-width files

writeLines(sprintf("%-10s%-7s%6s",
                   c("ace", "king", "queen", "jack"),
                   "spades",
                   c("14", "13", "12", "11")),
           "data/poker.fwf")

poker <- read.fwf("data/poker.fwf", widths = c(10, 7, 6),
                  col.names = c("card", "suit", "value"), strip.white = TRUE)

# Saving plain-text files

write.csv(poker, "data/poker.csv", row.names = FALSE)

# Compressing files

write.csv(poker, file = bzfile("data/poker.csv.bz2"), row.names = FALSE)
read.csv("data/poker.csv.bz2")

# R files

a <- 1
b <- 2
c <- 3

save(a, b, c, file = "data/stuff.RData")
load("data/stuff.RData")
(load("data/stuff.RData"))

saveRDS(a, file = "data/stuff.RDS")
a <- readRDS("data/stuff.RDS")


# ----------------- Appendix E: Debugging R Code -----------------

# debug

debug(sample)
isdebugged(sample)
undebug(sample)
isdebugged(sample)

debugonce(sample)

# trace

trace(sample, browser)
untrace(sample)

trace(print)
head(iris)
untrace(print)

# recover

options(error = recover)
options(error = NULL)
