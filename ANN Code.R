# ============================================================
# HEART DISEASE CLASSIFICATION USING ARTIFICIAL NEURAL NETWORK
# Dataset : Cleveland Heart Disease Dataset
# Author  : Alfhika Aulia
# ============================================================

# =========================
# Load Libraries
# =========================
library(readxl)
library(caret)
library(nnet)

# =========================
# Import Dataset
# =========================
cleveland <- read_excel("cleveland.xlsx")

# =========================
# Missing Value Handling
# =========================

# Check missing values
colSums(is.na(cleveland))
sum(is.na(cleveland))

# Function to calculate mode
get_mode <- function(x) {
  unique_values <- unique(x[!is.na(x)])
  unique_values[
    which.max(tabulate(match(x, unique_values)))
  ]
}

# Calculate mode
mode_ca   <- get_mode(cleveland$ca)
mode_thal <- get_mode(cleveland$thal)

# Impute missing values
cleveland$ca[is.na(cleveland$ca)]     <- mode_ca
cleveland$thal[is.na(cleveland$thal)] <- mode_thal

# Verify missing values
colSums(is.na(cleveland))

# =========================
# One-Hot Encoding
# =========================

data_encoded <- cleveland

categorical_vars <- c(
  "cp",
  "restecg",
  "slope",
  "thal"
)

data_encoded[categorical_vars] <-
  lapply(data_encoded[categorical_vars], factor)

dummy_vars <- model.matrix(
  ~ cp + restecg + slope + thal - 1,
  data = data_encoded
)

data_encoded <- data_encoded[
  ,
  !(names(data_encoded) %in% categorical_vars)
]

data_encoded <- cbind(
  data_encoded,
  dummy_vars
)

# =========================
# Target Encoding
# =========================

data_encoded$num <- as.factor(data_encoded$num)

y <- model.matrix(
  ~ num - 1,
  data = data_encoded
)

# =========================
# Feature Scaling
# =========================

numeric_vars <- c(
  "age",
  "trestbps",
  "chol",
  "thalach",
  "oldpeak",
  "ca"
)

data_scaled <- data_encoded

data_scaled[numeric_vars] <-
  scale(data_scaled[numeric_vars])

# Predictor matrix
X <- data_scaled[
  ,
  !(names(data_scaled) %in% "num")
]

# =========================
# Train-Test Split
# =========================

set.seed(717)

train_index <- createDataPartition(
  data_encoded$num,
  p = 0.80,
  list = FALSE
)

X_train <- X[train_index, ]
X_test  <- X[-train_index, ]

y_train <- y[train_index, ]
y_test  <- y[-train_index, ]

# =========================
# Artificial Neural Network
# =========================

set.seed(123)

ann_model <- nnet(
  x = X_train,
  y = y_train,
  size = 8,
  maxit = 500,
  decay = 0.01,
  softmax = TRUE
)

# =========================
# Prediction
# =========================

pred_prob <- predict(
  ann_model,
  X_test,
  type = "raw"
)

pred_class <- max.col(pred_prob) - 1
actual_class <- max.col(y_test) - 1

# =========================
# Model Evaluation
# =========================

conf_matrix <- confusionMatrix(
  as.factor(pred_class),
  as.factor(actual_class)
)

print(conf_matrix)