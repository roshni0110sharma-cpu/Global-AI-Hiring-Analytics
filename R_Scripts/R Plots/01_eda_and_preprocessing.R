
# Install packages for Global AI Hiring Analytics

packages <- c(
  "tidyverse",
  "dplyr",
  "ggplot2",
  "corrplot",
  "caret",
  "pROC",
  "scales"
)

installed <- rownames(installed.packages())

for (pkg in packages) {
  if (!pkg %in% installed) {
    install.packages(pkg)
  }
}

# Load libraries

library(tidyverse)
library(dplyr)
library(ggplot2)
library(corrplot)
library(caret)
library(pROC)
library(scales)

print("All required packages are ready!")




# =====================================================
# GLOBAL AI HIRING ANALYTICS (2020-2026)
# PHASE 2: EXPLORATORY DATA ANALYSIS
# =====================================================

# 1. Load libraries

library(tidyverse)
library(dplyr)
library(ggplot2)
library(corrplot)
library(scales)

# 2. Import SQL analytical dataset

hiring_data <- read.csv("C:/Users/Aryan Sharma/Downloads/global_ai_hiring_analytical_dataset.csv",
  file.choose(),
  stringsAsFactors = FALSE
)

file_path <- "C:/Users/Aryan Sharma/Downloads/global_ai_hiring_analytical_dataset.csv"

file.exists(file_path)

# 3. Create output folders

dir.create("assets/r_model_plots",
           recursive = TRUE,
           showWarnings = FALSE)

dir.create("data/processed",
           recursive = TRUE,
           showWarnings = FALSE)

# 4. Understand dataset

# Import dataset
hiring_data <- read.csv(
  "C:/Users/Aryan Sharma/Downloads/global_ai_hiring_analytical_dataset.csv",
  stringsAsFactors = FALSE
)

# Check dataset
dim(hiring_data)
head(hiring_data)
str(hiring_data)
names(hiring_data)
summary(hiring_data)

# 5. Check missing values

missing_values <- colSums(is.na(hiring_data))

print(missing_values)

write.csv(
  data.frame(
    column = names(missing_values),
    missing_count = as.integer(missing_values)
  ),
  "data/processed/missing_values_report.csv",
  row.names = FALSE
)

# 6. Check duplicate records

sum(duplicated(hiring_data$candidate_id))

# 7. Convert categorical columns into factors

categorical_columns <- c(
  "gender",
  "country",
  "education_level",
  "university_tier",
  "major",
  "ai_specialization",
  "primary_language",
  "cloud_platform",
  "ml_framework",
  "company_industry"
)

for (col in categorical_columns) {
  if (col %in% names(hiring_data)) {
    hiring_data[[col]] <- as.factor(hiring_data[[col]])
  }
}

# 8. Summary statistics

numeric_data <- hiring_data %>%
  select(where(is.numeric))

summary_statistics <- numeric_data %>%
  summarise(
    across(
      everything(),
      list(
        mean = ~mean(.x, na.rm = TRUE),
        median = ~median(.x, na.rm = TRUE),
        sd = ~sd(.x, na.rm = TRUE),
        min = ~min(.x, na.rm = TRUE),
        max = ~max(.x, na.rm = TRUE)
      )
    )
  )

print(summary_statistics)

write.csv(
  summary_statistics,
  "data/processed/summary_statistics.csv",
  row.names = FALSE
)

# 9. Hiring outcome distribution

hiring_summary <- hiring_data %>%
  count(hired)

print(hiring_summary)

p1 <- ggplot(hiring_data,
             aes(x = factor(hired), fill = factor(hired))) +
  geom_bar() +
  labs(
    title = "Distribution of Hiring Outcomes",
    x = "Hiring Status (0 = Not Hired, 1 = Hired)",
    y = "Number of Candidates"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

ggsave(
  "assets/r_model_plots/01_hiring_distribution.png",
  p1, width = 9, height = 6
)
print(p1)

# 10. Country-wise hiring

country_analysis <- hiring_data %>%
  group_by(country) %>%
  summarise(
    total_candidates = n(),
    hired_candidates = sum(hired == 1, na.rm = TRUE),
    hiring_rate = mean(hired == 1, na.rm = TRUE) * 100,
    .groups = "drop"
  ) %>%
  arrange(desc(total_candidates))

p2 <- ggplot(
  head(country_analysis, 10),
  aes(x = reorder(country, total_candidates),
      y = total_candidates)
) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Top 10 Countries by Candidate Volume",
    x = "Country",
    y = "Candidates"
  ) +
  theme_minimal()

ggsave(
  "assets/r_model_plots/02_country_analysis.png",
  p2, width = 9, height = 6
)
print(p2)


# 11. Experience analysis

p3 <- ggplot(
  hiring_data,
  aes(x = years_experience, fill = factor(hired))
) +
  geom_histogram(bins = 30, position = "identity",
                 alpha = 0.6) +
  labs(
    title = "Experience Distribution by Hiring Outcome",
    x = "Years of Experience",
    y = "Number of Candidates",
    fill = "Hired"
  ) +
  theme_minimal()

ggsave(
  "assets/r_model_plots/03_experience_analysis.png",
  p3, width = 9, height = 6
)
print(p3)

# 12. Technical score analysis

p4 <- ggplot(
  hiring_data,
  aes(x = factor(hired),
      y = technical_score,
      fill = factor(hired))
) +
  geom_boxplot() +
  labs(
    title = "Technical Score vs Hiring Outcome",
    x = "Hiring Outcome",
    y = "Technical Score"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

ggsave(
  "assets/r_model_plots/04_technical_score.png",
  p4, width = 9, height = 6
)
print(p4)

# 13. Salary analysis

p5 <- ggplot(
  hiring_data,
  aes(x = offered_salary_usd)
) +
  geom_histogram(bins = 30) +
  scale_x_continuous(labels = label_dollar()) +
  labs(
    title = "Distribution of Offered Salaries",
    x = "Offered Salary (USD)",
    y = "Frequency"
  ) +
  theme_minimal()

ggsave(
  "assets/r_model_plots/05_salary_distribution.png",
  p5, width = 9, height = 6
)
print(p5)

# 14. AI specialization analysis

specialization_data <- hiring_data %>%
  count(ai_specialization, sort = TRUE)

p6 <- ggplot(
  specialization_data,
  aes(x = reorder(ai_specialization, n), y = n)
) +
  geom_col() +
  coord_flip() +
  labs(
    title = "AI Specialization Distribution",
    x = "AI Specialization",
    y = "Candidates"
  ) +
  theme_minimal()

ggsave(
  "assets/r_model_plots/06_ai_specialization.png",
  p6, width = 9, height = 6
)
print(p6)
# 15. Programming language analysis

language_data <- hiring_data %>%
  count(primary_language, sort = TRUE)

p7 <- ggplot(
  language_data,
  aes(x = reorder(primary_language, n), y = n)
) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Most Common Primary Programming Languages",
    x = "Programming Language",
    y = "Candidates"
  ) +
  theme_minimal()
print(p7)

ggsave(
  "assets/r_model_plots/07_programming_languages.png",
  p7, width = 9, height = 6
)

# 16. Correlation analysis

# Select all numeric columns
correlation_data <- hiring_data %>%
  select(where(is.numeric))

# Create correlation matrix
correlation_matrix <- cor(
  correlation_data,
  use = "pairwise.complete.obs"
)

# Create output folder
dir.create(
  "assets/r_model_plots",
  recursive = TRUE,
  showWarnings = FALSE
)

# Save correlation plot
png(
  "assets/r_model_plots/08_correlation_matrix.png",
  width = 1200,
  height = 1000
)

corrplot(
  correlation_matrix,
  method = "color",
  type = "upper",
  tl.cex = 0.6
)

dev.off()

print(correlation_matrix)
# 17. Year-wise hiring trend

year_analysis <- hiring_data %>%
  group_by(application_year) %>%
  summarise(
    applications = n(),
    hired_candidates = sum(hired == 1, na.rm = TRUE),
    .groups = "drop"
  )

p9 <- ggplot(
  year_analysis,
  aes(x = application_year, y = applications)
) +
  geom_line() +
  geom_point() +
  labs(
    title = "Global AI Hiring Applications: 2020-2026",
    x = "Application Year",
    y = "Applications"
  ) +
  theme_minimal()
print(p9)
ggsave(
  "assets/r_model_plots/09_yearly_trend.png",
  p9, width = 9, height = 6
)

# 18. Export processed dataset

write.csv(
  hiring_data,
  "data/processed/eda_processed_dataset.csv",
  row.names = FALSE
)

print("EDA completed successfully!")
