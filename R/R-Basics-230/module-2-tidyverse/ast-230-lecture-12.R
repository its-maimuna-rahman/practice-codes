library(tidyverse)

# string

# 1 basic

# 1.1 Creating strings
cat("meow meow meow")
cat("it's good to say \"welcome!\"")
'I said, "meow meow meow"'
'I said, "Welcome to AST230!"'

a <- "R for Data science"
y <- 'AST230'

a
y
class(a)

# 1.2 Special characters
cat("it's first line.\nit's second line")
cat("Name\tRoll")
cat("C:\\Data\\AST230")

# 1.3 Character vectors and built-in constants
students <- c("Anika", "Rafi", "Nusrat")
students
length(students)

head(LETTERS)
head(letters)
head(month.name)
month.abb[1:4]

head(words)
head(fruit)
head(sentences)

# 3 Changing and measuring strings

# 3.1 Change the case
x <- "r for DATA science"
str_to_upper(x)
str_to_lower(x)
str_to_title(x)

names <- c("max verstappen", "CHARLES LECLERC", "kimi Antonelli")
str_to_title(names)

# 3.2 Count characters
length(x)
str_length(x)

str_length("")
str_length(" ")
str_length(c("R", "Python", "C++"))

# 3.3 Get substrings with str_sub()
course <- "AST230"

str_sub(course, 1, 3)
str_sub(course, 4, 6)
str_sub(course, -3, -1)
str_sub(course, 1, 20)

code <- "ast230"
str_sub(code, 1, 3) <- "AST"
code

# 3.4 Find location of match with str_locate()

p <- "welcome to AST230 lab"

position <- str_locate(p, "AST230")
position

str_sub(p, position[1, "start"], position[1, "end"])

# 3.5 Exercise 1: case, length, and extraction — Solution

# ans 1
institute <- "Institute of Applied Statistics and Data Science"
str_length(institute)

# ans 2
str_to_lower("uNIVERSITY OF dHAKA")
str_to_title("uNIVERSITY OF dHAKA")

# ans 3
str_sub("AST230", 1, 3)
str_sub("AST230", 4, 6)

# ans 4
str_sub("Bangladesh", -4, -1)

# ans 5
str_locate("R for Data Science", "Data")


# 4 Cleaning and formatting strings

# 4.1 Remove whitespace
city <- "    Dhaka    "

str_trim(city)
str_trim(city, side = "left")
str_trim(city, side = "right")

names2 <- c("  Anika  Rahman ", " Rafi   Ahmed ", "Nusrat Jahan")
str_trim(names2)
str_squish(names2)

names3 <- c("  anika  RAHMAN", "RAFI   ahmed ")

clean_names3 <- str_to_title(str_squish(names3))
clean_names3

# 4.2 Pad a string to minimum width
str_pad("R", width = 5)
str_pad("R", width = 5, side = "right")
str_pad("R", width = 5, side = "left")
str_pad("R", width = 9, side = "both", pad = "-")

roll <- c("7", "16", "105")
str_pad(roll, width = 3, side = "left", pad = "0")

str_pad("AST230", width = 3)

# 4.3 Duplicate a string

str_dup("R", 4)   # "RRRR"
rep("R", 4)       # "R" "R" "R" "R"

# 4.4 Exercise 2: cleaning student records
student_names <- c("  aNika   rahman ", "RAFI  ahmed", " nusrat JAHAN  ")
rolls <- c("3", "18", "102")


# ans 1. Remove unnecessary spaces
squished <- str_squish(student_names)

# ans 2. Title case
clean_student_names <- str_to_title(squished)
clean_student_names

# ans 3. Three Digit Roll
str_pad(rolls, width = 3, side = "left", pad = "0")

# ans 4. number of character in each student name
str_length(clean_student_names)

# 5 Combining and splitting strings

# 5.1 Combine strings with str_c()
str_c("AST", "230")
str_c("AST", "230", sep = "-")
str_c("R", "for", "Data", "Science", sep = " ")

first_name <- c("Anika", "Rafi", "Nusrat")
last_name <- c("Rahman", "Ahmed", "Jahan")

str_c(first_name, last_name, sep = " ")

courses  <- c("AST230", "CSE131", "MATH104")
str_c(courses, collapse = ", ")

str_c(letters[1:5], collapse = "-")

# 5.2 Split strings with str_split()

# str_split() returns a list of character vectors. For one input string,
# use [[1]] to get the vector inside the first list element.

course_label <- "AST_230_Lab_2026"
str_split(course_label, "_")

parts <- str_split(course_label, "_")[[1]]
parts
parts[1]
parts[3]

labels <- c("AST-230-Lab", "AST-305-Theory", "PSY-206-Lab")
str_split(labels, "-")

str_split("AST230", "") [[1]]  # "A" "S" "T" "2" "3" "0"

# 5.3 Extract words from a sentence
sentence <- "Institute of Applied Statistics and Data Science"

word(sentence, 1)
word(sentence, -2)
word(sentence, 3, -1)

# 5.4 Exercise 3: course labels
courses_name <- c("AST230", "AST305", "PSY206", "CSE331")
label_name <- "IASDS_University_of_Dhaka"
rolls <- c("3", "18", "102")

# ans 1
str_c(courses_name, collapse = "|")

# ans 2
parts <- str_split(label_name, "_")[[1]]
parts

# ans 3
parts[2]

# ans 4
str_c("Course: ", courses_name)

# ans 5
str_c("AST230", str_pad(rolls, width = 3, side = "left", pad = "0"), sep = "-")

# 6 Sorting and comparing strings

# 6.1 Sort a vector alphabetically
districts <- c("Sylhet", "Dhaka", "Rajshahi", "Barishal")

str_sort(districts)
str_sort(districts, decreasing = TRUE)

# 6.2 Comparing strings
"Dhaka" == "dhaka"
"Dhaka" == " Dhaka "
"DHAKA" == "DHAKA"

a <- "  DHAKA "
b <- "dhaka"
str_to_lower(str_trim(a)) == str_to_lower(str_trim(b))

# 7 Finding patterns in strings
courses_again <- c("AST230", "AST305", "PSY206", "CSE331")

str_detect(courses_again, "AST")
str_detect(courses_again, "230")

responses <- c("Agree", "agree", "DISAGREE", "Neutral")
str_detect(str_to_lower(responses), "agree")

# 7.2 Match the beginning or end
str_detect(courses_again, "^AST")
str_detect(courses_again, "230$")

# 7.3 Count matches
districts2 <- c("Dhaka", "Gazipur", "Dhaka", "Sylhet", "Dhaka")
matches <- str_detect(districts2, "^Dhaka$")
matches

sum(matches)   # Number of matching observations
mean(matches)  # Proportion of matching observations

str_count(c("mai", "meow", "meowmeow"), "m")
str_count(c("banana", "papaya", "apple"), "a")

x <- c("Dhaka", NA, "Gazipur")

str_detect(x, "a")
sum(str_detect(x, "a"), na.rm = TRUE)

# 7.4 Exercise 4: matching survey responses
responses2 <- c("Agree", "Disagree", "Neutral", "agree", "Strongly agree", "Agree")

# ans 1
contain_agree <- str_detect(str_to_lower(responses2), "agree")
contain_agree

# ans 2
exact_agree <- str_detect(str_to_lower(responses2), "^agree")
exact_agree

# ans 3
sum(exact_agree)
mean(exact_agree)

# ans 4
codes <- c("AST230", "PSY206", "AST305", "CSE331")
str_detect(codes, "^AST")
codes[str_detect(codes, "^AST")]

# 8 Replacing text

ng <- c("banana", "papaya", "apple")
str_replace(ng, "a", "-")

labels <- c("AST230_Lab", "AST305_Theory", "PSY206_Lab")

str_replace_all(labels, "_", "-")

labels <- str_replace_all(labels, "_", "-")
labels

# 8.1 Exercise 5: standardising text

items <- c("Data-Science", "R-Programming", "Statistical-Computing")

# ans 1
str_replace(items, "-", " ")

# ans 2
str_replace_all(items, "-", " ")

# ans 3
str_to_lower(str_replace_all(items, "-", " "))

# 9 Working with character columns
library(dplyr)
library(tibble)

students <- tibble(
  name = c("  anika RAHMAN", "RAFI  ahmed ", "nusrat jahan"),
  roll = c("7", "24", "105"),
  course = c("AST230", "AST230", "AST305")
)
students

students_clean <- students |>
  mutate(
    name = str_to_title(str_squish(name)),
    student_id = str_c(course, str_pad(roll, width = 3, side = "left", pad = "0"), sep = "-")
  )
students_clean

students_clean |>
  filter(str_detect(course, "^AST230$"))

# 9.1 Exercise 6: a small survey dataset

survey <- tibble::tibble(
  id = c("1", "2", "3", "4", "5"),
  district = c(" dhaka", "GAZIPUR", "Dhaka", " sylhet", "gazipur"),
  response = c("Agree", "agree ", "Disagree", "Nutral", "AGREE")
)
survey

# ans 1,2,3
survey_clean <- survey |>
  mutate(
    district_clean = str_to_title(str_squish(district)),
    response_clean = str_to_title(str_squish(response)),
    id_clean = str_c("S-", str_pad(id, width = 3, side = "left", pad = "0"))
  )
survey_clean  |>
  select(id_clean, district_clean, response_clean)

# ans 4
survey_clean |>
  filter(district_clean == "Dhaka")

# ans 5
survey_clean |>
  mutate (
    is_agree = str_detect(response_clean, "Agree")
  ) |>
  summarise(
    sum_agree = sum(is_agree),
    mean_agree = mean(is_agree)
  )