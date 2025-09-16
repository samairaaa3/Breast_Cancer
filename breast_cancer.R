# Assigning student number to a variable called a
a <- 301592227

# Print the initial value of a
print(paste("Initial value of a:", a))

# Compute a modulo 9 and store the result in a
a_modulo <- a %% 9
print(paste("Value after modulo 9:", a_modulo))

# Add 1 to the result
a_updated <- a_modulo + 1
print(paste("Value after adding 1:", a_updated))

# Assign the final result to a
a <- a_updated

# Print the final updated value of a
print(paste("Final updated value of a:", a))

# PROBLEM1B
# Load necessary libraries
library(readr)
library(dplyr)
library(caret)       # For ML workflow
library(rpart)       # For decision tree
library(rpart.plot)  # For tree visualization


# Step 1: Load the dataset (Breast Cancer Wisconsin Dataset)
dataset_file <- "breast-cancer-wisconsin.data"  # Path to the dataset file
dataset <- read.csv(dataset_file, header = FALSE, na.strings = "?")  # Replace '?' with NA if missing values exist

# Step 2: Define column names (from breast-cancer-wisconsin.names)
colnames(dataset) <- c("ID", "Clump_Thickness", "Uniformity_Cell_Size", "Uniformity_Cell_Shape", 
                       "Marginal_Adhesion", "Single_Epithelial_Cell_Size", "Bare_Nuclei",
                       "Bland_Chromatin", "Normal_Nucleoli", "Mitoses", "Class")


# Drop ID column
dataset <- dataset %>% select(-ID)

# Convert Class to factor (2 = Benign, 4 = Malignant)
dataset$Class <- factor(dataset$Class, levels = c(2, 4), labels = c("Benign", "Malignant"))

# Remove rows with missing values
dataset <- na.omit(dataset)

set.seed(123)
trainIndex <- createDataPartition(dataset$Class, p = 0.7, list = FALSE)
train <- dataset[trainIndex, ]
test <- dataset[-trainIndex, ]

# Logistic Regression
log_model <- glm(Class ~ ., data = train, family = binomial)

# Predict on test set
log_pred <- predict(log_model, test, type = "response")
log_pred_class <- ifelse(log_pred > 0.5, "Malignant", "Benign")

# Confusion Matrix
confusionMatrix(factor(log_pred_class, levels = levels(test$Class)), test$Class)

# Decision Tree
tree_model <- rpart(Class ~ ., data = train, method = "class")

# Plot tree
rpart.plot(tree_model)

# Predict
tree_pred <- predict(tree_model, test, type = "class")

# Confusion Matrix
confusionMatrix(tree_pred, test$Class)

# Step 3: Define the column for analysis (column index 3 for "Uniformity_Cell_Size")
column_index <- 3  # "Uniformity_Cell_Size"
column_name <- colnames(dataset)[column_index]



# Step 4: Compute the summary statistics
mean_value <- mean(dataset[[column_name]], na.rm = TRUE)
median_value <- median(dataset[[column_name]], na.rm = TRUE)
sd_value <- sd(dataset[[column_name]], na.rm = TRUE)
min_value <- min(dataset[[column_name]], na.rm = TRUE)
max_value <- max(dataset[[column_name]], na.rm = TRUE)

# Step 5: Print results formatted to 3 decimal places
cat(sprintf("Analyzing column: %s\n", column_name))
cat(sprintf("Mean: %.3f\n", mean_value))
cat(sprintf("Median: %.3f\n", median_value))
cat(sprintf("Standard Deviation: %.3f\n", sd_value))
cat(sprintf("Minimum: %.3f\n", min_value))
cat(sprintf("Maximum: %.3f\n", max_value))

