# 1. Install packages (run this line ONCE, then keep it commented out)
# install.packages(c("dplyr", "tidyr", "janitor", "stringr"))

# 2. Load required libraries
library(dplyr)
library(tidyr)
library(janitor)
library(stringr)

# 3. Import your dataset
df <- read.csv("D:/Softwares/healthcare_dataset.csv/healthcare_dataset.csv")

# 4. Auto-clean column names (e.g., "Billing.Amount" -> "billing_amount")
df <- clean_names(df)

# 5. Remove duplicate rows
df <- distinct(df)

# 6. Clean messy text capitalization (e.g., "bObBy jAcKsOn" -> "Bobby Jackson")
df <- mutate(df, name = str_to_title(name))

# 7. Select specific columns OR drop an unwanted column
df <- select(df, -room_number)

# 8. Filter rows (keep adults with valid billing amounts)
df <- filter(df, age >= 18, billing_amount > 0, !is.na(name))

# 9. Create a new column (round billing amount to 2 decimal places)
df <- mutate(df, billing_amount = round(billing_amount, 2))

# 10. Remove any remaining rows with missing values (NA)
df <- drop_na(df)

# 11. View the final cleaned dataset
View(df)
summary(df)

colnames(df)
install.packages("ggplot2")
library(ggplot2)

ggplot(df, aes(x = medical_condition, fill = medical_condition)) +
  geom_bar() +
  labs(
    title = "Patient Count by Medical Condition",
    x = "Medical Condition",
    y = "Number of Patients"
  ) +
  theme_minimal()


installed.packages()
library(dplyr)
colnames(df)
select(df, name, age, blood_type)
filter(df, medical_condition == "Diabetes", age > 50)
mutate(df, billing_k = round(billing_amount / 1000, 1))
arrange(df, desc(billing_amount))

summarize(df, avg_bill = mean(billing_amount))
library(ggplot2)
library(dplyr)
library(ggplot2)

# Step 1: Summarize with dplyr
summary_df <- df |>
  group_by(medical_condition) |>
  summarize(avg_billing = round(mean(billing_amount), 0))

# Step 2: Plot the summary with ggplot2
ggplot(summary_df, aes(x = reorder(medical_condition, -avg_billing), y = avg_billing, fill = medical_condition)) +
  geom_col(show.legend = FALSE) +
  geom_text(aes(label = avg_billing), vjust = -0.5) +   # Adds exact numbers above bars
  labs(
    title = "Average Billing Amount by Medical Condition",
    x = "Medical Condition",
    y = "Average Billing ($)"
  ) +
  theme_minimal()

ggplot(df, aes(x = age, fill = gender)) +
  geom_histogram(binwidth = 5, color = "white", show.legend = FALSE) +
  facet_wrap(~ medical_condition) +   # Creates a separate chart per condition
  labs(
    title = "Age Distribution Across Medical Conditions",
    x = "Patient Age",
    y = "Count"
  ) +
  theme_light()

ggsave("healthcare_chart.png", width = 8, height = 5, dpi = 300)


ggplot(df, aes(x = blood_type)) + geom_bar()
ggplot(df, aes(x = age)) + geom_histogram(binwidth = 5)
ggplot(df, aes(x = gender, y = billing_amount)) + geom_boxplot()
ggplot(df, aes(x = age, y = billing_amount)) + geom_point(alpha = 0.4)

ggplot(df, aes(x = blood_type, fill = blood_type)) +
  geom_bar(show.legend = FALSE) +
  scale_fill_brewer(palette = "Set2") +
  theme_minimal()

ggplot(df, aes(x = age)) +
  geom_histogram(binwidth = 5, fill = "#2b8cbe", color = "white") +
  theme_minimal()

ggplot(df, aes(x = gender, y = billing_amount, fill = gender)) +
  geom_boxplot(alpha = 0.8, show.legend = FALSE) +
  scale_fill_brewer(palette = "Pastel1") +
  theme_minimal()

ggplot(df, aes(x = age, y = billing_amount, color = billing_amount)) +
  geom_point(alpha = 0.5) +
  scale_color_viridis_c(option = "plasma") +
  theme_minimal()
