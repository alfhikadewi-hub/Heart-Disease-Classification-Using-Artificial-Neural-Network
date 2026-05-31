# Heart Disease Classification Using Artificial Neural Network (ANN)

## Overview

This project implements an Artificial Neural Network (ANN) to classify heart disease severity levels using the Cleveland Heart Disease Dataset from the UCI Machine Learning Repository.

The objective is to develop a multiclass classification model capable of predicting the severity of heart disease based on clinical and physiological patient attributes.

## Dataset

**Dataset:** Cleveland Heart Disease Dataset

**Source:** UCI Machine Learning Repository

### Dataset Characteristics

- Number of observations: 303
- Number of variables: 14
- Classification type: Multiclass Classification

### Target Variable

| Variable | Description |
|-----------|------------|
| num | Heart disease severity level (0–4) |

Classes:

- 0 = No heart disease
- 1 = Severity level 1
- 2 = Severity level 2
- 3 = Severity level 3
- 4 = Severity level 4

## Features

| Variable | Description |
|-----------|------------|
| age | Patient age |
| sex | Gender |
| cp | Chest pain type |
| trestbps | Resting blood pressure |
| chol | Serum cholesterol |
| fbs | Fasting blood sugar |
| restecg | Resting electrocardiographic results |
| thalach | Maximum heart rate achieved |
| exang | Exercise-induced angina |
| oldpeak | ST depression induced by exercise |
| slope | Slope of peak exercise ST segment |
| ca | Number of major vessels |
| thal | Thalassemia status |

---

## Data Preprocessing

Several preprocessing steps were applied before model training:

### 1. Missing Value Imputation

Missing values were identified in:

- `ca`
- `thal`

These missing values were imputed using the **mode (most frequent value)** of each variable.

### 2. One-Hot Encoding

Categorical variables:

- cp
- restecg
- slope
- thal

were transformed into dummy variables using `model.matrix()`.

### 3. Target Encoding

The target variable (`num`) was converted into one-hot encoded format to support multiclass classification using Softmax output.

### 4. Feature Scaling

Numerical variables were standardized using Z-score normalization:

- age
- trestbps
- chol
- thalach
- oldpeak
- ca

### 5. Train-Test Split

Dataset partition:

- Training Set: 80%
- Testing Set: 20%

Stratified sampling was performed using `createDataPartition()` from the **caret** package.

---

## Artificial Neural Network Architecture

The model was built using the **nnet** package in R.

| Component | Specification |
|------------|--------------|
| Input Layer | 19 neurons |
| Hidden Layer | 1 layer |
| Hidden Neurons | 8 neurons |
| Hidden Activation | Logistic |
| Output Layer | 5 neurons |
| Output Activation | Softmax |

### Training Parameters

| Parameter | Value |
|------------|-------|
| Hidden Layer Size | 8 |
| Max Iterations | 500 |
| Decay | 0.01 |
| Softmax | TRUE |

---

## Model Evaluation

### Accuracy

The ANN model achieved an overall accuracy of:

**57.63%**

### Performance by Class

| Class | Recall | Precision | F1-Score |
|---------|---------|----------|----------|
| 0 | 0.8750 | 0.7778 | 0.8235 |
| 1 | 0.2727 | 0.2727 | 0.2727 |
| 2 | 0.2857 | 0.4000 | 0.3333 |
| 3 | 0.1429 | 0.1429 | 0.1429 |
| 4 | 0.0000 | NaN | 0.0000 |

### Key Findings

- The model performs well on the majority class (Class 0).
- Performance decreases significantly for minority classes.
- Class imbalance affects the model's ability to recognize less represented categories.
- No observations from Class 4 were successfully predicted.

---

## Technologies Used

- R
- readxl
- caret
- nnet

---

## Repository Structure

```text
├── ANN.R
├── cleveland.xlsx
├── README.md
└── results/
```

---

## Future Improvements

Potential improvements include:

- Applying SMOTE to handle class imbalance
- Hyperparameter tuning
- Testing different ANN architectures
- Comparing ANN with other machine learning models
  - Random Forest
  - XGBoost
  - Support Vector Machine
  - Multinomial Logistic Regression

---

## Author

**A. Alfhika Aulia Dewi**
