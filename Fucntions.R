# Function to read a number and print its square
square_input <- function() {
  num <- as.numeric(readline(prompt = "Enter a number: "))
  cat("Square is:", num ^ 2, "\n")
}

# Run the function
square_input()
