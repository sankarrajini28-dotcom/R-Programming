#Arithmetic Operators
a <- 10
b <- 3

print(a + b)
print(a - b)
print(a * b)
print(a / b) 
print(a %% b) 
print(a %/% b) 
print(a ^ b)  

#Relational Operators
x <- 10
y <- 5

print(x > y) 
print(x < y)   
print(x >= y)  
print(x <= y) 
print(x == y) 
print(x != y) 

#Logical Operators
a = c(TRUE, FALSE, TRUE, FALSE)
b = c(TRUE, TRUE, FALSE, FALSE)

print(a & b)  
print(a | b) 
print(!a)
print(!b) 
print(a && b)
print(a || b)
print(xor(a, b))

#Assignment Operators
#For assigning to Local variable is <
#For assigning to Global variable is <<
x <- 100
print(x)

200 -> y
print(y)

z = 300
print(z)

#Special Operators
seq(1:5)
rep(7,2)
d <- c(45, 50, 60, 90)
print(d)
d > 90

x <- c(10, 20, 30, 40)
print(20 %in% x)


A <- matrix(c(1, 2, 3, 4), nrow = 2)
B <- matrix(c(5, 6, 7, 8), nrow = 2)
print(A %*% B)

student <- list(name = "Arun", age = 25)
print(student$name)

numbers <- c(10, 20, 30)
print(numbers[1])

print(numbers[[2]])
marks <- c(78, 85, 91, 67)
marks[1]
#Matrix
# Create a 2x3 matrix (filled column-wise by default)
m <- matrix(c(10, 20, 30, 40, 50, 60), nrow = 2, ncol = 3)
print(m)

# Create a 2x3 matrix filled row-wise
m_row <- matrix(c(10, 20, 30, 40, 50, 60), nrow = 2, ncol = 3, byrow = TRUE)
print(m_row)

# Accessing elements: [row, column]
m[1, 2]     # Row 1, Column 2 -> 30
m[2, ]      # Entire 2nd row -> 20 40 60
m[, 3]      # Entire 3rd column -> 50 60


#Array
# Create a 3D array: 2 rows, 3 columns, 2 layers (matrices)
a <- array(1:12, dim = c(2, 3, 2))
print(a)

# Accessing elements: [row, column, layer]
a[1, 2, 2]  # Row 1, Column 2, Layer 2 -> 9
a[, , 1]    # Entire 1st layer (returns a 2x3 matrix)
a[2, , ]    # 2nd row across all layers


#List
# 1. Create a named list with mixed data types
student <- list(
  name = "Aarav",
  age = 20,
  marks = c(78, 85, 91),
  attendance = matrix(c(1, 1, 0, 1), nrow = 2),
  passed = TRUE
)

# 2. Inspect the list structure
print("--- Full List ---")
print(student)

print("--- Structure using str() ---")
str(student)

# 3. Access elements ($, [[ ]], and [ ])
print("--- Accessing Elements ---")
print(student$name)          # Access by name -> "Aarav"
print(student$marks[2])      # 2nd item in marks vector -> 85
print(student[[3]])          # Extract actual vector by index -> 78 85 91
print(student[1])            # Slice as a sub-list -> list(name = "Aarav")

# 4. Modify, add, and delete elements
student$age <- 21            # Update existing element
student$grade <- "A"         # Add new element
student$attendance <- NULL   # Delete an element

print("--- Modified List ---")
print(student)

# 5. Check length and names
print(paste("Number of items:", length(student)))
print(names(student))

#Factors
# 1. Create a basic (unordered) factor
gender <- factor(c("Male", "Female", "Female", "Male", "Other"))
print("--- Basic Factor ---")
print(gender)

# 2. Check the unique categories (levels)
print("--- Levels ---")
print(levels(gender))

# 3. Create an ordered factor (for ranked data like grades or sizes)
sizes <- factor(
  c("Medium", "Small", "Large", "Medium", "Small"),
  levels = c("Small", "Medium", "Large"),
  ordered = TRUE
)
print("--- Ordered Factor ---")
print(sizes)

# 4. Compare elements in an ordered factor
print("Is 1st item larger than 2nd?")
print(sizes[1] > sizes[2])  # Medium > Small -> TRUE

# 5. Summarize counts per category using table()
print("--- Frequency Count ---")
print(table(gender))

# 6. Modify an existing value (must be an existing level)
gender[1] <- "Female"
print("--- After Updating 1st Element ---")
print(gender)

#DataFrames
# 1. Create a data frame from vectors of equal length
students <- data.frame(
  id = c(101, 102, 103, 104),
  name = c("Aarav", "Priya", "Rohan", "Meera"),
  marks = c(78, 92, 65, 88),
  passed = c(TRUE, TRUE, FALSE, TRUE)
)

# 2. Inspect the data frame
print("--- Full Data Frame ---")
print(students)

print("--- Structure (str) and Summary ---")
str(students)
summary(students)

# 3. Access columns and rows
print("--- Accessing Data ---")
print(students$name)            # Extract 'name' column as a vector
print(students[2, 3])           # Row 2, Column 3 -> 92
print(students[1, ])            # Entire 1st row
print(students[, c("name", "marks")])  # Specific columns

# 4. Filter rows based on a condition
top_students <- students[students$marks > 80, ]
print("--- Students with Marks > 80 ---")
print(top_students)

# 5. Add a new column and a new row
students$grade <- c("B", "A", "C", "A")  # Add column

new_row <- data.frame(id = 105, name = "Kavya", marks = 95, passed = TRUE, grade = "A")
students <- rbind(students, new_row)     # Add row using rbind()

print("--- Updated Data Frame ---")
print(students)


# ==========================================
# 1. CREATION & TYPE CHECKING
# ==========================================
df <- data.frame(
  id = c(101, 102, 103, 104, 105),
  name = c("Aarav", "Priya", "Rohan", "Meera", "Kavya"),
  dept = c("CS", "IT", "CS", "ECE", "IT"),
  marks = c(78, 92, 65, 88, 95),
  passed = c(TRUE, TRUE, FALSE, TRUE, TRUE)
)

print(is.data.frame(df))          # Check if object is a data frame -> TRUE

# Convert a matrix or list into a data frame using as.data.frame()
mat <- matrix(1:4, nrow = 2)
df_from_mat <- as.data.frame(mat)


# ==========================================
# 2. INSPECTION & DIMENSIONS
# ==========================================
print(head(df, 3))                # First 3 rows (default is 6)
print(tail(df, 2))                # Last 2 rows (default is 6)
str(df)                           # Compact internal structure & column types
summary(df)                       # Statistical summary of every column

print(dim(df))                    # Dimensions: rows and columns -> 5 5
print(nrow(df))                   # Number of rows -> 5
print(ncol(df))                   # Number of columns -> 5
print(length(df))                 # Number of columns (since df is a list) -> 5

print(names(df))                  # Column names
print(colnames(df))               # Column names (same as names())
print(rownames(df))               # Row names ("1", "2", "3", "4", "5")
print(dimnames(df))               # List containing both row and column names


# ==========================================
# 3. SUBSETTING & FILTERING
# ==========================================
# subset(): Filter rows and select specific columns cleanly
top_cs <- subset(df, dept == "CS" & marks > 70, select = c(name, marks))
print(top_cs)


# ==========================================
# 4. ADDING, COMBINING & MODIFYING
# ==========================================
# cbind(): Add a new column
grade <- c("B", "A", "C", "A", "A")
df <- cbind(df, grade)

# rbind(): Add a new row
new_student <- data.frame(id = 106, name = "Vikram", dept = "ECE", marks = 81, passed = TRUE, grade = "B")
df <- rbind(df, new_student)

# transform(): Add or modify columns inside the data frame context
df <- transform(df, bonus_marks = marks + 5)

# within(): Modify multiple columns cleanly
df <- within(df, {
  percentage <- round((marks / 100) * 100, 1)
})


# ==========================================
# 5. SORTING & ORDERING
# ==========================================
# order(): Sort rows by marks in descending order
df_sorted <- df[order(-df$marks), ]
print(head(df_sorted, 3))


# ==========================================
# 6. AGGREGATION & ROW/COLUMN MATH
# ==========================================
# aggregate(): Group by 'dept' and calculate mean of 'marks'
dept_avg <- aggregate(marks ~ dept, data = df, FUN = mean)
print(dept_avg)

# colSums(), rowSums(), colMeans(), rowMeans() (works on numeric columns)
numeric_cols <- df[, c("marks", "bonus_marks")]
print(colMeans(numeric_cols))     # Average of each numeric column
print(rowSums(numeric_cols))      # Sum across numeric columns for each row

# apply(): Apply a function across rows (1) or columns (2)
print(apply(numeric_cols, 2, max)) # Max value in each numeric column

# table(): Frequency count of categorical columns
print(table(df$dept, df$passed))


# ==========================================
# 7. MERGING & RESHAPING
# ==========================================
# merge(): SQL-style join between two data frames
dept_info <- data.frame(
  dept = c("CS", "IT", "ECE"),
  hod = c("Dr. Rao", "Dr. Nair", "Dr. Iyer")
)
merged_df <- merge(df, dept_info, by = "dept")
print(head(merged_df))

# split(): Split data frame into a list of data frames by category
split_by_dept <- split(df, df$dept)
print(split_by_dept$CS)

# t(): Transpose rows and columns (converts result to a matrix)
transposed_df <- t(df[1:2, 1:3])
print(transposed_df)


# ==========================================
# 8. HANDLING MISSING VALUES (NA)
# ==========================================
df_na <- df
df_na$marks[2] <- NA              # Introduce a missing value

print(is.na(df_na))               # Logical matrix showing NA positions
print(complete.cases(df_na))      # Logical vector: TRUE for rows with no NAs
clean_df <- na.omit(df_na)        # Remove all rows containing any NA
print(nrow(clean_df))             # Rows remaining -> 5

