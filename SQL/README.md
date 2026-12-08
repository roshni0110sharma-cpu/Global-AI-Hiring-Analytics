# SQL Analysis – Global AI Hiring Analytics (2020–2026)

## Project Overview

This folder contains the SQL script developed for the **Global AI Hiring Analytics (2020–2026)** project.

PostgreSQL is used for database table creation, data validation, data cleaning, transformation, relational data integration, and analytical querying.

The SQL workflow combines candidate information, hiring process details, salary offers, and technical skills data to prepare a structured analytical dataset for further analysis in R and Power BI.

## Database Information

- **Database Technology:** PostgreSQL
- **Main Candidate Table:** `global_ai_hiring_candidates`
- **Hiring Table:** `hiring_process`
- **Salary Offers Table:** `salary_offers`
- **Skills Table:** `skills`
- **Master Analytical View:** `vw_global_ai_hiring_abt`

## SQL Files

### 1. Global-AI-Hiring-Analytics SQL Code File.sql

[Global-AI-Hiring-Analytics SQL Code File.sql](Global-AI-Hiring-Analytics%20SQL%20Code%20File.sql)

**Purpose:**

This is the main SQL script containing the complete database development and analytical workflow.

**Key Operations:**

- Creation of four relational database tables.
- Definition of primary keys and foreign key relationships.
- Verification of imported records.
- Data quality checks and duplicate identification.
- Missing value and invalid data checks.
- Data cleaning using SQL views.
- Integration of candidate, hiring, salary, and skills information.
- Creation of the Master Analytical Base Table (ABT).
- Business analysis using aggregate queries and Common Table Expressions (CTEs).
- Application of SQL window functions such as RANK(), DENSE_RANK(), and ROW_NUMBER().
- Creation of KPI and dashboard-specific analytical views.

## Database Tables

The project uses four main relational tables:

1. `global_ai_hiring_candidates` – Contains candidate demographics, education, experience, and professional background.
2. `hiring_process` – Contains assessment scores, hiring rounds, and hiring outcomes.
3. `salary_offers` – Contains expected salary, offered salary, company information, and offer acceptance details.
4. `skills` – Contains AI specialization, programming languages, cloud platforms, ML frameworks, and GenAI experience.

All four tables are connected through the common `candidate_id` field.

## Data Cleaning and Validation

The SQL script performs several data quality checks to improve data reliability.

**Key operations include:**

- Duplicate candidate ID checks.
- Missing value identification.
- Invalid age detection.
- Negative work experience checks.
- Assessment score validation.
- Salary and company rating validation.
- Application month and year validation.
- Hiring outcome and offer acceptance verification.
- Unmatched candidate record checks across related tables.

## Cleaned Analytical Views

The following cleaned views are created:

- `vw_clean_candidates`
- `vw_clean_hiring`
- `vw_clean_salary`
- `vw_clean_skills`

These views apply data filtering, trimming, and standardization before integrating the information for analysis.

## Master Analytical Base Table (ABT)

The main analytical view is:

`vw_global_ai_hiring_abt`

It integrates information from all four cleaned views using INNER JOIN operations on `candidate_id`.

The Master Analytical Base Table includes:

- Candidate demographics and education.
- Work experience and professional background.
- Hiring assessment scores and outcomes.
- Expected and offered salary.
- Company industry and size.
- Offer acceptance status.
- AI specialization and technical skills.
- Average assessment score.
- Salary difference and salary comparison category.

This integrated dataset serves as the foundation for further analysis.

## Analytical SQL Queries

The project uses SQL queries to explore different aspects of global AI hiring.

**Key analytical areas include:**

- Overall hiring performance and hiring rate.
- Country-wise hiring analysis.
- Year-wise application and hiring trends.
- AI specialization and programming language analysis.
- Hiring outcomes by experience group.
- Industry-wise salary comparison.
- Offer acceptance by company size.
- Candidate assessment score analysis.
- GenAI project experience and hiring outcomes.
- Country and specialization ranking.
- Yearly hiring trends using moving averages.
- Candidate ranking based on assessment scores.

The analysis uses aggregate functions, GROUP BY, CASE statements, CTEs, and window functions.

## Dashboard Analytical Views

The SQL workflow also creates the following views to support Power BI reporting:

- `vw_hiring_kpi`
- `vw_country_dashboard`
- `vw_yearly_dashboard`
- `vw_skills_dashboard`

These views provide summarized data for KPI reporting, country comparisons, yearly hiring analysis, and skills analytics.

## Source Datasets

The SQL folder includes four original CSV datasets:

1. `candidates.csv`
2. `hiring_process.csv`
3. `salary_offers.csv`
4. `skills.csv`

It also contains the cleaned analytical dataset:

`global_ai_hiring_analytical_dataset Cleaned Data Set.csv`

## Recommended Execution Workflow

1. Create the four database tables using the main SQL script.
2. Import the four original CSV datasets into their respective tables.
3. Execute the data quality and validation queries.
4. Create the cleaned analytical views.
5. Execute the Master Analytical Base Table creation query.
6. Run the business analysis and advanced SQL queries.
7. Create and verify the dashboard analytical views.
8. Use the prepared analytical dataset for further R analysis and Power BI dashboard development.

## Technologies Used

- **PostgreSQL** – Database creation, data cleaning, transformation, and analysis.
- **SQL** – Data validation, joins, aggregations, CTEs, and window functions.
- **pgAdmin 4** – Database administration and SQL query execution.
- **R** – Exploratory data analysis and predictive modelling.
- **Power BI** – Interactive dashboards and business intelligence.

## Project Folder Structure

```text
SQL/
│
├── Global-AI-Hiring-Analytics SQL Code File.sql
│
├── Global AI Hiring Analytics Dataset 2020-2026 Unzip Raw Data Set/
│   ├── candidates.csv
│   ├── hiring_process.csv
│   ├── salary_offers.csv
│   └── skills.csv
│
├── global_ai_hiring_analytical_dataset Cleaned Data Set.csv
│
├── global_ai_hiring_analytical_dataset zip Raw Data Set.zip
│
└── README.md
```

## Project Outcome

The SQL workflow transforms the original candidate, hiring, salary, and skills datasets into a structured and integrated analytical format.

It establishes relational connections, performs data quality checks, creates cleaned views, and prepares a Master Analytical Base Table for deeper exploratory analysis, predictive modelling, and interactive Power BI reporting.

The SQL analysis provides the data foundation for the overall Global AI Hiring Analytics project.
