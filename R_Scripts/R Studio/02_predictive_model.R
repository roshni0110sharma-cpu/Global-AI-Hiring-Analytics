
# =====================================================
# GLOBAL AI HIRING ANALYTICS
# PREDICTIVE MODELLING - LOGISTIC REGRESSION
# =====================================================

library(tidyverse)
library(caret)
library(pROC)

# 1. Load dataset

model_data <- read.csv(
  "C:/Users/Aryan Sharma/Downloads/global_ai_hiring_analytical_dataset.csv",
  stringsAsFactors = FALSE
)

head(model_data)
dim(model_data)
str(model_data)
names(model_data)

# 2. Select pre-decision predictors

model_data <- model_data %>%
  select(
    hired,
    age,
    gender,
    education_level,
    major,
    years_experience,
    internship_count,
    publications_count,
    hackathons_participated,
    kaggle_score,
    github_repositories,
    leadership_experience,
    communication_score,
    technical_score,
    aptitude_score,
    coding_test_score,
    interview_score,
    ai_specialization,
    primary_language,
    cloud_platform,
    ml_framework,
    llm_experience,
    genai_projects,
    certifications_count
  )

print(model_data)

print(head(model_data))

print(dim(model_data))

# 3. Prepare target variable

model_data$hired <- factor(
  model_data$hired,
  levels = c(0, 1)
)

print(model_data$hired)

# 4. Convert categorical variables to factors

categorical_vars <- c(
  "gender",
  "education_level",
  "major",
  "ai_specialization",
  "primary_language",
  "cloud_platform",
  "ml_framework",
  "llm_experience"
)

for (col in categorical_vars) {
  model_data[[col]] <- as.factor(model_data[[col]])
}

str(model_data[categorical_vars])

colSums(is.na(model_data))

# 5. Remove missing observations

model_data <- na.omit(model_data)

model_data <- droplevels(model_data)


print(dim(model_data))

print(colSums(is.na(model_data)))

print(summary(model_data))


# 6. Check class distribution

print(table(model_data$hired))

# 7. Split data: 80% training and 20% testing

set.seed(123)

train_index <- createDataPartition(
  model_data$hired,
  p = 0.80,
  list = FALSE
)

train_data <- model_data[train_index, ]
test_data <- model_data[-train_index, ]


print(dim(train_data))
print(dim(test_data))

print(prop.table(table(train_data$hired)))
print(prop.table(table(test_data$hired)))

# 8. Build logistic regression model

logistic_model <- glm(
  hired ~ .,
  data = train_data,
  family = binomial(link = "logit")
)


# Display model summary
print(summary(logistic_model))

# Display model coefficients
print(coef(logistic_model))

# Check model type
print(class(logistic_model))

# 9. Display model results

summary(logistic_model)

# 10. Predict hiring probabilities

predicted_probabilities <- predict(
  logistic_model,
  newdata = test_data,
  type = "response"
)

# Display first 10 predicted probabilities
print(head(predicted_probabilities, 10))

# Check total predictions
print(length(predicted_probabilities))

# Summary of predicted probabilities
print(summary(predicted_probabilities))

# 11. Convert probabilities into classifications

predicted_classes <- ifelse(
  predicted_probabilities >= 0.5,
  1,
  0
)

predicted_classes <- factor(
  predicted_classes,
  levels = c(0, 1)
)

print(head(predicted_classes, 10))

print(table(predicted_classes))

print(length(predicted_classes))

# 12. Confusion matrix

confusion <- confusionMatrix(
  predicted_classes,
  test_data$hired,
  positive = "1"
)

print(confusion)

# 13. Calculate ROC and AUC

roc_result <- roc(
  response = test_data$hired,
  predictor = predicted_probabilities,
  levels = c("0", "1"),
  direction = "<"
)

print(auc(roc_result))

# 14. Accuracy, precision and recall

print(confusion$overall["Accuracy"])
print(confusion$byClass["Precision"])
print(confusion$byClass["Recall"])

# 15. ROC curve visualization

png(
  "assets/r_model_plots/10_roc_curve.png",
  width = 1000,
  height = 800
)

plot(
  roc_result,
  main = "Logistic Regression - ROC Curve"
)

dev.off()

# 16. Export model predictions

prediction_output <- data.frame(
  Actual_Hiring = test_data$hired,
  Predicted_Hiring = predicted_classes,
  Hiring_Probability = predicted_probabilities
)

write.csv(
  prediction_output,
  "data/processed/hiring_predictions.csv",
  row.names = FALSE
)

print(head(prediction_output))

print(dim(prediction_output))

file.exists("data/processed/hiring_predictions.csv")

# 17. Save model

saveRDS(
  logistic_model,
  "data/processed/logistic_hiring_model.rds"
)

print("Predictive modelling completed!")


# Create output folders
dir.create(
  "assets/r_model_plots",
  recursive = TRUE,
  showWarnings = FALSE
)

dir.create(
  "data/processed",
  recursive = TRUE,
  showWarnings = FALSE
)

# Check model
print(summary(logistic_model))

# Check evaluation metrics
print(confusion)
print(auc(roc_result))

# Check exported files
print(file.exists("assets/r_model_plots/10_roc_curve.png"))
print(file.exists("data/processed/hiring_predictions.csv"))
print(file.exists("data/processed/logistic_hiring_model.rds"))