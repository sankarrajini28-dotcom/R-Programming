x <- 100

class(x)       # Returns class
typeof(x)      # Returns internal data type
mode(x)        # Returns storage mode

a <- 100
b <- 10.5
c <- "Hello"
d <- TRUE
e <- 2+3i

class(a)  # numeric
class(b)  # numeric
class(c)  # character
class(d)  # logical
class(e)  # complex

is.numeric(a)
is.character(c)
is.logical(d)
is.integer(a)
is.factor(a)
is.list(a)
is.data.frame(a)

x <- "100"

as.numeric(x)
as.integer(x)
as.character(x)
as.logical(x)


data <- data.frame(
  Name = c("Ram", "Sam"),
  Age = c(25, 30),
  Salary = c(25000, 35000),
  Married = c(TRUE, FALSE)
)

str(data)        # Structure and data types
class(data)      # Overall object class
sapply(data, class)  # Each column's class


numbers <- c(10, 20, 30, 40, 50)

print(numbers)
class(numbers)
length(numbers)

numbers[1]   # First value
numbers[3]   # Third value
numbers[2:4] # Values from 2 to 4

student <- list(
  name = "Arun",
  age = 25,
  marks = 85.5,
  passed = TRUE
)

print(student)

student$name
student$age


m <- matrix(
  c(10, 20, 30, 40, 50, 60),
  nrow = 2,
  ncol = 3
)

print(m)

m[1, 2]  # First row, second column
m[2, 3]  # Second row, third column


a <- array(
  1:12,
  dim = c(2, 3, 2)
)

print(a)

gender <- factor(
  c("Male", "Female", "Male", "Female")
)

print(gender)
levels(gender)

students <- data.frame(
  Name = c("Arun", "Kumar", "Ravi"),
  Age = c(22, 25, 24),
  Marks = c(85, 90, 78)
)

print(students)
str(students)
summary(students)


#Arithmetic Operators
a <- 10
b <- 3

a + b
a - b
a * b
a / b
a %% b
a %/% b
a ^ b