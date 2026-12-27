#conditional statements
a <- 8

if (a > 0) {
  print("It's a positive number")
  
  # Nested if-else inside the positive block
  if (a %% 2 == 0) {
    print("And it is even")
  } else {
    print("And it is odd")
  }
  
} else if (a == 0) {
  print("It's zero")
} else {
  print("It's a negative number")
}

#Loops
for (i in 1:5) {
  print(i)  # Prints 1, 2, 3, 4, 5
}

for (i in 5:1) {
  print(i)  # Prints 5, 4, 3, 2, 1
}

#for range
students <- c("Arun", "Priya", "Karthik", "Divya")

for (i in seq_along(students)) {
  print(paste(i, ".", students[i]))
}

#While loop
i <- 1  # 1. Initialization

while (i <= 5) {  # 2. Condition
  print(i)
  i <- i + 1      # 3. Update (prevents an infinite loop!)
}

#Break

students <- c("Arun", "Priya", "Karthik", "Divya")

for (s in students) {
  if (s == "Karthik") {
    print("Found Karthik! Stopping search.")
    break
  }
  print(paste("Checking:", s))
}

#next
scores <- c(85, -1, 92, 0, 78)  # -1 and 0 represent invalid/absent entries

for (score in scores) {
  if (score <= 0) {
    next  # Skip invalid scores
  }
  print(paste("Valid score:", score))
}

#Break ane next in numbers
for (num in 1:15) {
  if (num == 10) {
    print("Reached 10! Stopping the loop.")
    break         # Exits the loop completely
  }
  
  if (num %% 2 == 0) {
    next          # Skips even numbers
  }
  
  print(num)      # Prints only odd numbers before 10
}

#function
add_numbers <- function(a, b) {
  sum_val <- a + b
  return(sum_val)
}

check_even_odd <- function(num) {
  if (num %% 2 == 0) {
    return("Even")
  } else {
    return("Odd")
  }
}

check_even_odd(14)  # Output: "Even"
check_even_odd(9)   # Output: "Odd"


