# Global AI Hiring Analytics (2020–2026)

### End-to-End HR & Business Analytics Project using PostgreSQL, R and Microsoft Power BI

An end-to-end data analytics project focused on analysing global AI recruitment trends, candidate profiles, hiring outcomes, salary patterns, technical competencies and recruitment efficiency.

The project follows a structured analytics workflow, combining relational database management, SQL-based data analysis, exploratory data analysis, predictive modelling and interactive business intelligence dashboards.

The objective is to transform recruitment data into meaningful insights that can support data-driven human resource management and recruitment decisions.

---

## 1. Project Overview

Recruitment and talent acquisition are important functions of human resource management. Organisations need to evaluate candidate qualifications, technical competencies, professional experience, salary expectations and hiring outcomes to make effective recruitment decisions.

This project analyses a Global AI Hiring Analytics dataset covering the period 2020–2026.

The analysis uses PostgreSQL for database creation and SQL-based analysis, R for exploratory data analysis and Logistic Regression modelling, and Microsoft Power BI for interactive dashboard development.

The project aims to understand recruitment patterns, evaluate candidate competencies, examine compensation trends and explore the factors associated with candidate hiring outcomes.

## 2. Project Objectives

The major objectives of this project are:

- Analyse candidate demographics, education and professional experience.
- Examine hiring outcomes across different countries and industries.
- Evaluate technical competencies and candidate assessment scores.
- Analyse AI specialisations, programming languages and technical skills.
- Compare expected and offered salary trends.
- Examine recruitment efficiency and hiring-round patterns.
- Analyse offer acceptance and hiring outcomes.
- Apply Logistic Regression to explore candidate hiring outcome prediction.
- Develop interactive Power BI dashboards for recruitment performance monitoring.
- Generate meaningful insights to support data-driven HR decisions.

## 3. Project Workflow

The project follows an end-to-end data analytics workflow.

**Data Understanding:** Review and understand the original candidate, hiring, salary and skills datasets.

**Database Preparation:** Create PostgreSQL database tables and establish relationships using primary and foreign keys.

**Data Quality Assessment:** Identify missing values, duplicate candidate IDs and potential data-quality issues.

**Data Cleaning:** Prepare cleaned views and standardise the data for analysis.

**SQL Analysis:** Perform joins, aggregations, CTEs, window functions and business-oriented analytical queries.

**Analytical Dataset Preparation:** Develop an integrated Analytical Base Table (ABT).

**Exploratory Data Analysis:** Use R to explore candidate profiles, hiring outcomes, skills, salaries and assessment scores.

**Predictive Modelling:** Develop and evaluate a Logistic Regression model for candidate hiring outcome prediction.

**Data Visualisation:** Generate analytical plots and model evaluation visualisations.

**Power BI Development:** Create five interactive dashboards covering different areas of HR and recruitment analytics.

**Business Insights:** Interpret analytical results and develop recommendations for recruitment and talent management.

## 4. Repository Structure

The repository is organised into the following folders:

```text
Global-AI-Hiring-Analytics/
│
├── README.md
│
├── Data/
│   ├── Kaggle ScreenShot.png
│   └── Raw Data Set From Kaggle.md.txt
│
├── SQL/
│   ├── Global-AI-Hiring-Analytics SQL Code File.sql
│   ├── global_ai_hiring_analytical_dataset Cleaned Data Set.csv
│   └── Global AI Hiring Analytics Dataset 2020-2026/
│       ├── candidates.csv
│       ├── hiring_process.csv
│       ├── salary_offers.csv
│       └── skills.csv
│
├── R_Scripts/
│   └── R Studio/
│       ├── 01_eda_and_preprocessing.R
│       └── 02_predictive_model.R
│
├── BI_Dashboard/
│   ├── Global_AI_Hiring_Analytics_Dashboard.pbix
│   └── Global_AI_Hiring_Analytics_Dashboard.pdf
│
└── Assets/
    ├── dashboard_previews/
    ├── r_model_plots/
    └── sql_output_screenshots/
```

*Note: The structure represents the main project files and folders. Refer to the repository for the complete file listing.*

## 5. Dataset Description

**Dataset:** Global AI Hiring Analytics Dataset (2020–2026)

**Source:** Kaggle

**Dataset Link:** [Global AI Hiring Analytics Dataset – Kaggle](https://www.kaggle.com/datasets/kuldeepjangra/global-ai-hiring-analytics-dataset-2020-2026)

The project uses four main relational datasets:

| Dataset | Description |
|---|---|
| candidates.csv | Candidate demographics, education, experience and professional background |
| hiring_process.csv | Assessment scores, hiring rounds and hiring outcomes |
| salary_offers.csv | Expected salary, offered salary and offer acceptance information |
| skills.csv | AI specialisation, programming languages, cloud platforms and technical skills |

The datasets are integrated through candidate identifiers to prepare a consolidated analytical dataset.

The project also includes a cleaned analytical dataset used for further analysis and reporting.

## 6. SQL – Database Management and Analysis

PostgreSQL was used for database creation, data preparation and business-oriented analytical queries. pgAdmin 4 was used as the database administration environment.

### Key SQL Activities

- Created four relational database tables.
- Imported the source datasets.
- Performed initial data exploration.
- Verified table records and candidate IDs.
- Checked missing values and duplicate records.
- Established foreign key relationships.
- Created cleaned analytical views.
- Developed an integrated Analytical Base Table (ABT).
- Performed business analysis using aggregate functions.
- Applied joins, CTEs and window functions.
- Created dashboard-oriented SQL views.

### Important SQL Views

| SQL View | Purpose |
|---|---|
| `vw_clean_candidates` | Cleaned candidate information |
| `vw_clean_hiring` | Cleaned hiring and assessment information |
| `vw_clean_salary` | Cleaned salary and offer information |
| `vw_clean_skills` | Cleaned technical skills information |
| `vw_global_ai_hiring_abt` | Integrated analytical base table |
| `vw_hiring_kpi` | Recruitment KPI analysis |
| `vw_country_dashboard` | Country-wise hiring analysis |
| `vw_yearly_dashboard` | Year-wise hiring analysis |
| `vw_skills_dashboard` | Skills and competency analysis |

The SQL workflow prepares structured analytical outputs for further statistical analysis and Power BI reporting.

## 7. R – Exploratory Data Analysis

R and RStudio were used to examine the analytical dataset and identify patterns in candidate characteristics and recruitment outcomes.

### Key EDA Activities

- Examined dataset structure and summary statistics.
- Analysed missing values and duplicate records.
- Explored candidate demographic distributions.
- Analysed country-wise and industry-wise hiring patterns.
- Examined education and professional experience.
- Evaluated technical and assessment score distributions.
- Analysed salary expectations and offered salaries.
- Explored AI specialisations and programming languages.
- Examined relationships between numerical variables.
- Generated statistical summaries and visualisations.

### R Visualisation Outputs

The EDA workflow generates graphical outputs to support the interpretation of recruitment data.

These visualisations are available in the `Assets/r_model_plots/` folder.

## 8. Predictive Modelling – Logistic Regression

A Logistic Regression model was developed to explore the prediction of candidate hiring outcomes.

**Model Objective:** Estimate the probability of a candidate being hired based on selected candidate-related variables.

**Target Variable:** Hiring outcome.

### Model Development Process

- Prepared the analytical modelling dataset.
- Selected relevant predictor variables.
- Prepared the target variable.
- Converted categorical variables into appropriate formats.
- Handled missing observations as part of model preparation.
- Divided the dataset into training and testing subsets using an 80:20 split.
- Trained the Logistic Regression model.
- Generated hiring outcome probabilities and predictions.
- Evaluated the model using classification metrics.

### Model Evaluation Metrics

The model evaluation process includes:

- Confusion Matrix
- Accuracy
- Precision
- Recall
- ROC Curve
- Area Under the ROC Curve (AUC)

The evaluation results should be interpreted using the actual outputs generated by the R modelling script. Predictive performance should not be assumed without reviewing the test results.

## 9. Power BI – Interactive HR Analytics Dashboard

An interactive five-page Power BI dashboard was developed to present recruitment and hiring insights.

### Dashboard 1: Executive Overview

**Objective:** Provide a consolidated overview of global AI hiring performance.

Key analytical areas:

- Total applicants.
- Total hired candidates.
- Hiring rate.
- Hiring distribution across countries.
- Hiring outcomes across industries.
- Overall recruitment performance.## Power BI Dashboard Preview

![Executive Overview](Assets/dashboard_previews/Executive%20Overview.jpg)

### Dashboard 2: Candidate Demographics & Education

**Objective:** Understand candidate profiles and educational backgrounds.

Key analytical areas:

- Candidate gender distribution.
- Country-wise candidate distribution.
- Education-level distribution.
- University-tier analysis.
- Hiring outcomes across demographic and educational groups.

![Candidate Demographics](Assets/dashboard_previews/Candidate%20Demographics%20%26%20Education.jpg)

### Dashboard 3: Skills & Competency Analytics

**Objective:** Evaluate candidate technical capabilities and assessment performance.

Key analytical areas:

- Average technical assessment scores.
- Coding, aptitude and communication scores.
- Interview performance.
- AI specialisation analysis.
- Programming language distribution.
- Skills and competency comparisons.

![Skills Analytics](Assets/dashboard_previews/Skills%20%26%20Competency%20Analytics.jpg)

### Dashboard 4: Salary & Compensation Analytics

**Objective:** Examine compensation patterns and salary differences.

Key analytical areas:

- Average expected salary.
- Average offered salary.
- Salary difference.
- Maximum and minimum offered salary.
- Salary comparison across industries.
- Country-wise compensation analysis.
- Salary patterns by experience and work preference.

![Salary Analytics](Assets/dashboard_previews/Salary%20%26%20Compensation%20Analytics.jpg)

### Dashboard 5: Recruitment Process & Hiring Outcomes

**Objective:** Analyse recruitment efficiency and hiring outcomes.

Key analytical areas:

- Recruitment hiring funnel.
- Candidate distribution by hiring rounds.
- Country-wise hiring rate.
- Industry-wise hiring rate.
- Hiring outcomes by education level.
- Hiring outcomes by experience group.
- Average hiring rounds.

![Recruitment Analytics](Assets/dashboard_previews/Recruitment%20%26%20Hiring%20Outcomes.jpg)

The dashboards include interactive filters to support different recruitment perspectives and comparisons.

## 10. Dashboard Previews

The following images provide a visual overview of the five Power BI dashboard pages.

Dashboard 1: Executive Overview
Provides a high-level overview of candidate hiring, recruitment performance and key hiring KPIs.
Dashboard 2: Candidate Demographics & Education
Explores candidate distribution based on demographic and educational characteristics.
Dashboard 3: Skills & Competency Analytics
Analyzes technical competencies, assessment scores, AI specializations and programming skills.
Dashboard 4: Salary & Compensation Analytics
Examines expected salaries, offered salaries, salary differences and compensation patterns.
Dashboard 5: Recruitment Process & Hiring Outcomes
Analyzes recruitment efficiency, hiring rounds, offer acceptance and hiring outcomes across experience and education groups.
Dashboard Previews
1. Executive Overview

2. Candidate Demographics & Education

3. Skills & Competency Analytics

4. Salary & Compensation Analytics

5. Recruitment & Hiring Outcomes


## 11. Key Business Analysis Areas

The project explores the following recruitment-related business questions:

| Analytical Area | Business Question |
|---|---|
| Candidate Demographics | How are candidates distributed across different demographic groups? |
| Education Analytics | How do hiring outcomes vary across education levels? |
| Skills Analytics | How do technical competencies vary across AI specialisations? |
| Assessment Analytics | How do candidate assessment scores compare? |
| Salary Analytics | How do expected and offered salaries differ? |
| Recruitment Efficiency | How are candidates distributed across hiring rounds? |
| Hiring Outcomes | How do hiring outcomes vary by country, industry and experience? |
| Predictive Analytics | Can selected candidate characteristics help estimate hiring outcomes? |

## 12. Business Value & Recommendations

The project provides analytical perspectives that can support HR and recruitment decision-making.

1. **Recruitment Performance Monitoring:** Use hiring KPIs and recruitment outcome analysis to monitor recruitment performance across different segments.

2. **Skills-Based Recruitment:** Examine technical assessment results and AI specialisations to understand candidate competency patterns.

3. **Compensation Planning:** Compare expected and offered salaries across industries, countries and experience groups to support compensation analysis.

4. **Candidate Segmentation:** Analyse hiring outcomes across education, experience and demographic groups to identify patterns requiring further investigation.

5. **Recruitment Process Improvement:** Examine hiring rounds and offer acceptance information to understand recruitment process outcomes.

6. **Evidence-Based Hiring Analysis:** Use predictive modelling as an exploratory analytical approach, supported by appropriate model evaluation and responsible interpretation.

## 13. Limitations

- The project uses a secondary dataset obtained from Kaggle.
- Findings depend on the quality, coverage and structure of the supplied dataset.
- Observed relationships do not establish causal relationships.
- Predictive modelling results depend on the selected variables and evaluation methodology.
- Model performance should be interpreted using actual test-set evaluation results.
- The analysis should not be treated as a replacement for professional recruitment judgement.
- Hiring-related demographic patterns should be interpreted carefully and should not be used to justify discriminatory recruitment decisions.

## 14. How to Explore This Project

Follow these steps to explore the complete project:

1. Open the `Data/` folder to review the dataset source information.
2. Explore the `SQL/` folder to understand database creation, data cleaning and analytical queries.
3. Review the `R_Scripts/` folder to examine exploratory analysis and Logistic Regression modelling.
4. Explore `Assets/r_model_plots/` to view R-generated visualisations.
5. Review `Assets/sql_output_screenshots/` to examine SQL execution evidence.
6. Open the Power BI PDF to review all five dashboard pages.
7. Open the `.pbix` file using Microsoft Power BI Desktop for interactive analysis.

## 15. Conclusion

Global AI Hiring Analytics demonstrates an end-to-end Business Analytics workflow that combines SQL, R and Microsoft Power BI to examine recruitment trends, candidate competencies, compensation patterns and hiring outcomes.

The project brings together relational database management, data cleaning, exploratory data analysis, predictive modelling and interactive visualisation.

It highlights how structured data analysis can support a better understanding of recruitment processes and contribute to evidence-based human resource management decisions.

---

### Project Information

**Project Title:** Global AI Hiring Analytics (2020–2026)

**Domain:** Human Resource Analytics | Business Analytics

**Programme:** MBA

**Specialisation:** Business Analytics & Human Resource Management

**Tools & Technologies:** PostgreSQL | pgAdmin 4 | R | RStudio | Microsoft Power BI | GitHub

**Project Type:** End-to-End Academic Business Analytics Project

**Author:** Roshni Sharma
