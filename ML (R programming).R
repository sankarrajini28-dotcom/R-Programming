# ==============================================================================
# COMPLETE END-TO-END MACHINE LEARNING PIPELINE IN R (TIDYMODELS)
# ==============================================================================

# 1. INSTALL & LOAD REQUIRED PACKAGES ------------------------------------------
# Automatically installs any missing packages before loading them
required_packages <- c("dplyr", "stringr", "ggplot2", "tidymodels", "ranger")
new_packages <- required_packages[!(required_packages %in% installed.packages()[,"Package"])]
if(length(new_packages)) install.packages(new_packages)

library(dplyr)
library(stringr)
library(ggplot2)
library(tidymodels)
library(ranger)

# 2. LOAD & CLEAN DATASET ------------------------------------------------------
# Opens a file dialog window so you can select your CSV file
df <- read.csv(file.choose())

# Standardize column names to lowercase with underscores (e.g., "Blood.Type" -> "blood_type")
names(df) <- tolower(gsub("\\.", "_", names(df)))

# Clean data, fix blood_type symbols (+ / -) to prevent dummy variable collisions,
# calculate length of stay, and filter out invalid negative billing amounts
df_clean <- df %>%
  mutate(
    blood_type = str_replace_all(blood_type, "\\+", "_pos"),
    blood_type = str_replace_all(blood_type, "-", "_neg"),
    length_of_stay = as.numeric(as.Date(discharge_date) - as.Date(date_of_admission))
  ) %>%
  filter(billing_amount > 0)

# Preview cleaned data structure
glimpse(df_clean)

# 3. TRAIN / TEST SPLIT (80% / 20%) --------------------------------------------
set.seed(123)
data_split <- initial_split(df_clean, prop = 0.80)
train_data <- training(data_split)
test_data  <- testing(data_split)

# 4. FEATURE PREPROCESSING RECIPE ----------------------------------------------
billing_recipe <- recipe(
  billing_amount ~ age + gender + blood_type + medical_condition + 
    admission_type + insurance_provider + medication + length_of_stay,
  data = train_data
) %>%
  step_dummy(all_nominal_predictors()) %>%
  step_zv(all_predictors())

# 5. DEFINE & TRAIN MODELS -----------------------------------------------------
# Model A: Random Forest
rf_spec <- rand_forest(trees = 500) %>%
  set_engine("ranger", importance = "impurity") %>%
  set_mode("regression")

rf_workflow <- workflow() %>%
  add_recipe(billing_recipe) %>%
  add_model(rf_spec)

rf_fit <- fit(rf_workflow, data = train_data)

# Model B: Linear Regression (Baseline)
lm_spec <- linear_reg() %>%
  set_engine("lm") %>%
  set_mode("regression")

lm_workflow <- workflow() %>%
  add_recipe(billing_recipe) %>%
  add_model(lm_spec)

lm_fit <- fit(lm_workflow, data = train_data)

# 6. PREDICT & COMPARE MODEL METRICS -------------------------------------------
rf_preds <- predict(rf_fit, test_data) %>% bind_cols(test_data)
lm_preds <- predict(lm_fit, test_data) %>% bind_cols(test_data)

model_comparison <- bind_rows(
  metrics(rf_preds, truth = billing_amount, estimate = .pred) %>% mutate(model = "Random Forest"),
  metrics(lm_preds, truth = billing_amount, estimate = .pred) %>% mutate(model = "Linear Regression")
) %>%
  select(model, .metric, .estimate)

print(model_comparison)

# 7. VISUALIZE RESULTS ---------------------------------------------------------
# Plot 1: Actual vs. Predicted Billing Amount (Random Forest)
p1 <- ggplot(rf_preds, aes(x = billing_amount, y = .pred, color = medical_condition)) +
  geom_point(alpha = 0.4) +
  geom_abline(lty = "dashed", color = "black", linewidth = 1) +
  scale_color_brewer(palette = "Set2") +
  labs(
    title = "Actual vs. Predicted Billing Amount (Random Forest)",
    x = "Actual Billing Amount ($)",
    y = "Predicted Billing Amount ($)",
    color = "Condition"
  ) +
  theme_minimal()

print(p1)

# Plot 2: Top 10 Feature Importance
imp_scores <- rf_fit %>%
  extract_fit_engine() %>%
  .$variable.importance

imp_df <- data.frame(
  feature = names(imp_scores),
  importance = as.numeric(imp_scores)
) %>%
  arrange(desc(importance)) %>%
  slice_head(n = 10)

p2 <- ggplot(imp_df, aes(x = reorder(feature, importance), y = importance, fill = importance)) +
  geom_col(show.legend = FALSE) +
  coord_flip() +
  scale_fill_viridis_c(option = "mako") +
  labs(
    title = "Top 10 Features Driving Billing Amount",
    x = "Feature",
    y = "Importance (Impurity)"
  ) +
  theme_minimal()

print(p2)
