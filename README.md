# Global-AI-Hiring-Analytics
End-to-End HR Analytics Project using SQL, R and Power BI
# Global AI Hiring Analytics

An End-to-End Data Analytics Project using PostgreSQL, R, and Microsoft Power BI

## 1. Project Overview

Global AI Hiring Analytics is an end-to-end data analytics project focused on analysing recruitment patterns, candidate qualifications, technical competencies, salary trends, and hiring outcomes in the global AI job market.

Organisations increasingly require skilled professionals in Artificial Intelligence, Machine Learning, Generative AI, and related technology domains. Understanding candidate profiles, assessment performance, compensation expectations, and recruitment outcomes can help organisations improve hiring strategies and workforce planning.

This project follows a structured analytics workflow, starting with database creation and data preparation using PostgreSQL, followed by Exploratory Data Analysis and statistical modelling using R, and finally the development of interactive business intelligence dashboards using Microsoft Power BI.

The project transforms recruitment and candidate-related data into meaningful analytical insights to support data-driven HR and talent acquisition decisions.

## 2. Project Objectives

The major objectives of this project are:

- Analyse global AI hiring and recruitment patterns.
- Understand candidate demographics, education levels, and professional experience.
- Examine technical skills and assessment performance across AI specialisations.
- Analyse hiring outcomes across countries, industries, and educational backgrounds.
- Evaluate expected and offered salary patterns.
- Understand recruitment process efficiency and hiring rounds.
- Analyse offer acceptance and hiring outcomes.
- Perform exploratory data analysis and statistical modelling using R.
- Develop analytical datasets and reporting views using SQL.
- Build an interactive five-page Power BI dashboard.
- Generate meaningful business insights and recommendations for HR decision-making.

## 3. Project Workflow

The project follows an end-to-end data analytics workflow.

**Data Understanding:** Examine the original candidate, hiring process, salary, and skills datasets.

**Database Preparation:** Create PostgreSQL database tables and establish relationships using primary and foreign keys.

**Data Quality Assessment:** Check missing values, duplicate records, data types, and inconsistent values.

**Data Cleaning:** Prepare cleaned views and standardise data for analytical use.

**SQL Analysis:** Perform joins, aggregations, CTEs, window functions, and business-oriented analytical queries.

**Analytical Dataset Preparation:** Develop an integrated Analytical Base Table (ABT) for further analysis.

**Exploratory Data Analysis:** Examine distributions, patterns, relationships, and trends using R.

**Predictive Modelling:** Apply Logistic Regression for predictive analysis, where supported by the project dataset and modelling workflow.

**Data Visualisation:** Generate analytical plots and model evaluation visualisations using R.

**Power BI Development:** Develop five interactive dashboard pages covering executive performance, demographics, skills, compensation, and recruitment outcomes.

**Business Insights:** Interpret analytical results and develop recommendations for recruitment and talent acquisition decisions.

## 4. Repository Structure

The repository is organised into the following main sections:

```text
Global-AI-Hiring-Analytics/
│
├── README.md
│
├── SQL/
│   ├── Global-AI-Hiring-Analytics SQL Code File.sql
│   └── Supporting SQL outputs and screenshots
│
├── Data/
│   ├── Raw/
│   │   ├── global_ai_hiring_candidates.csv
│   │   ├── hiring_process.csv
│   │   ├── salary_offers.csv
│   │   └── skills.csv
│   │
│   └── Processed/
│       └── global_ai_hiring_analytical_dataset.csv
│
├── R_Scripts/
│   ├── EDA and Preprocessing Script
│   └── Predictive Modelling Script
│
├── Model_Results/
│   └── Model evaluation outputs and plots
│
├── Power_BI/
│   ├── Global_AI_Hiring_Analytics.pbix
│   └── Dashboard PDF
│
└── Assets/
    ├── dashboard_previews/
    ├── r_model_plots/
    └── sql_output_screenshots/
```

*Note: The structure above presents the recommended logical organisation of the project. Refer to the actual repository folders for the complete file listings.*

## 5. Dataset Description

The project uses a Global AI Hiring Analytics dataset covering the 2020–2026 period.

The data is organised around four major areas:

| Dataset / Area | Description |
|---|---|
| Candidate Information | Candidate demographics, education, experience, and professional background |
| Hiring Process | Recruitment information, hiring rounds, assessment scores, and hiring outcomes |
| Salary Offers | Expected salary, offered salary, and compensation-related information |
| Skills | AI specialisations, programming languages, technical skills, and related competencies |

### Important Analytical Variables

The project includes variables related to:

- Candidate ID, age, gender, country, and city.
- Education level, university tier, and major.
- Years of experience and internship count.
- Technical, coding, aptitude, communication, and interview scores.
- AI specialisation and primary programming language.
- Cloud platforms, machine learning frameworks, and Generative AI experience.
- Expected salary and offered salary.
- Hiring rounds and hiring outcomes.
- Offer acceptance.

The integrated analytical dataset is used for SQL analysis, R-based analysis, and Power BI reporting.

**Data Source:** [Add the original dataset source link here.]

## 6. SQL – Database Management and Analysis

PostgreSQL is used for database management, data preparation, and business-oriented analysis.

The SQL workflow covers the following activities:

### A. Database and Table Creation

- Create the required database tables.
- Organise candidate, hiring, salary, and skills information.
- Define suitable data types and table structures.
- Establish primary key and foreign key relationships.

### B. Data Exploration and Quality Checks

- Inspect table structures and sample records.
- Check total records and unique candidate IDs.
- Identify duplicate records.
- Examine missing values.
- Validate important numeric and categorical fields.

### C. Data Cleaning

- Prepare cleaned analytical views.
- Handle missing and inconsistent values where required.
- Standardise data for further analysis.
- Prepare related datasets for integration.

### D. Analytical Base Table (ABT)

Develop an integrated Analytical Base Table by combining relevant candidate, hiring, salary, and skills information.

The ABT serves as the main analytical dataset for subsequent R analysis and Power BI reporting.

### E. Business Analysis

SQL analysis covers:

- Candidate and hiring outcome analysis.
- Country-wise hiring analysis.
- Industry-wise hiring performance.
- Education and experience-related hiring patterns.
- Salary and compensation analysis.
- Skills and assessment performance.
- Recruitment process and hiring rounds.
- KPI calculations and dashboard reporting views.

### F. Advanced SQL Techniques

The project uses SQL concepts such as:

- Joins
- Aggregate functions
- GROUP BY and HAVING
- Common Table Expressions (CTEs)
- CASE statements
- Window functions
- Ranking functions
- Analytical views

## 7. R – Exploratory Data Analysis and Predictive Modelling

R is used to examine the analytical dataset, identify patterns, generate visualisations, and perform predictive analysis.

### A. Exploratory Data Analysis (EDA)

The EDA workflow includes:

- Understanding dataset structure and summary statistics.
- Examining missing values and duplicate records.
- Analysing candidate demographics.
- Exploring education and professional experience.
- Analysing assessment scores and technical competencies.
- Examining hiring outcomes.
- Exploring salary-related patterns.
- Visualising important categorical and numerical variables.

### B. Data Visualisation

R-generated visualisations support the interpretation of the analytical dataset.

The outputs include exploratory plots and model-related visualisations saved as project assets.

### C. Predictive Modelling – Logistic Regression

Logistic Regression is used as a classification technique to examine hiring-related outcomes.

The modelling workflow includes:

- Preparing the modelling dataset.
- Selecting relevant variables.
- Preparing the target variable.
- Splitting the data into training and testing sets.
- Fitting the Logistic Regression model.
- Generating predictions.
- Evaluating model performance.

### D. Model Evaluation

The model evaluation workflow includes relevant classification assessment techniques such as:

- Confusion Matrix
- Accuracy
- Precision
- Recall
- ROC Curve
- ROC-AUC, where calculated

The results should be interpreted based on the actual model evaluation outputs.

## 8. Power BI – Interactive Business Intelligence Dashboard

Microsoft Power BI is used to develop an interactive five-page dashboard for analysing global AI recruitment and hiring performance.

The dashboard combines key performance indicators, charts, comparisons, and interactive filters.

### Page 1: Executive Overview

**Objective:** Provide a consolidated overview of candidate and hiring performance.

Key analysis:

- Total Candidates
- Total Hired
- Hiring Rate
- Candidate distribution
- Country-wise hiring performance
- Gender-wise hiring analysis
- Overall recruitment indicators

**Business Purpose:** Help management understand the overall recruitment situation and monitor key hiring indicators.

### Page 2: Candidate Demographics & Education

**Objective:** Understand the demographic and educational characteristics of candidates.

Key analysis:

- Candidate distribution by gender.
- Country-wise candidate distribution.
- Education-level distribution.
- University-tier analysis.
- Candidate education and hiring outcomes.
- Demographic hiring comparisons.

**Business Purpose:** Help HR teams understand the candidate pool and examine how educational and demographic characteristics relate to hiring outcomes.

### Page 3: Skills & Competency Analytics

**Objective:** Examine technical capabilities and assessment performance among candidates.

Key analysis:

- Average Technical Score.
- Average Coding Score.
- Average Aptitude Score.
- Average Communication Score.
- Average Interview Score.
- Assessment score comparisons.
- AI specialisation analysis.
- Programming language distribution.
- Skills and hiring outcome comparisons.

**Business Purpose:** Support the evaluation of candidate competencies and understand skill-related hiring patterns.

### Page 4: Salary & Compensation Analytics

**Objective:** Analyse salary expectations, compensation offers, and salary differences.

Key analysis:

- Average Expected Salary.
- Average Offered Salary.
- Salary Difference.
- Maximum Offered Salary.
- Minimum Offered Salary.
- Expected vs Offered Salary by Industry.
- Average Offered Salary by Country.
- Salary analysis by years of experience.
- Salary comparisons by hiring outcomes and work preference.

**Business Purpose:** Help HR teams understand compensation patterns and evaluate salary expectations against offered compensation.

### Page 5: Recruitment Process & Hiring Outcomes Analytics

**Objective:** Examine recruitment efficiency and hiring outcomes across different candidate groups.

Key analysis:

- Total Applicants.
- Total Hired.
- Hiring Rate.
- Gender Hiring Rate.
- Offer Acceptance Rate.
- Average Hiring Rounds.
- Total Offers Accepted.
- Recruitment hiring funnel.
- Candidate distribution by hiring rounds.
- Country-wise hiring rate.
- Hiring outcomes by education level.
- Hiring outcomes by experience group.
- Average hiring rounds by industry.

**Business Purpose:** Help HR teams understand recruitment outcomes, hiring patterns, and offer acceptance across different candidate segments.

### Interactive Dashboard Features

The dashboard includes interactive filters for available dimensions such as:

- Application Year
- Country
- Gender
- Company Industry
- Education Level
- AI Specialisation

These filters allow users to explore hiring performance across different segments.

## 9. Project Assets and Visual Outputs

The Assets folder contains supporting visual resources generated throughout the project.

| Folder | Contents |
|---|---|
| dashboard_previews | Screenshots of the five Power BI dashboard pages |
| r_model_plots | EDA charts and predictive modelling visualisations |
| sql_output_screenshots | SQL query outputs and execution evidence |

These resources help reviewers understand the analytical workflow and inspect the project's visual outputs without opening every source file.

## 10. Key Analytical Areas

| Analytical Area | Main Focus |
|---|---|
| Recruitment Analytics | Applicants, hiring outcomes, and hiring rates |
| Candidate Analytics | Demographics, education, and experience |
| Skills Analytics | Technical competencies and assessment scores |
| Compensation Analytics | Expected salary and offered salary |
| Hiring Process Analytics | Hiring rounds and offer acceptance |
| Predictive Analytics | Classification-based hiring analysis |
| Business Intelligence | Interactive KPI monitoring and dashboards |

## 11. Business Recommendations

The following recommendations represent areas where the project analysis can support HR decision-making. They should be interpreted in the context of the available dataset.

1. **Improve candidate assessment:** Use technical, coding, aptitude, communication, and interview scores together to understand candidate competencies.
2. **Strengthen skills-based recruitment:** Examine AI specialisation and technical skill patterns when planning recruitment requirements.
3. **Review compensation practices:** Compare expected and offered salaries across industries, countries, and experience groups.
4. **Monitor recruitment efficiency:** Track hiring rates, hiring rounds, and offer acceptance to identify potential recruitment process improvement areas.
5. **Use data-driven workforce planning:** Combine candidate availability, skills, experience, and hiring outcomes to support talent acquisition planning.
6. **Improve candidate experience:** Examine recruitment outcomes and offer acceptance patterns to identify areas requiring further investigation.

## 12. Project Limitations

- The project is based on the supplied secondary dataset.
- Findings are limited to the variables and records available in the dataset.
- Observed associations should not be interpreted as causal relationships.
- Hiring outcomes and offer acceptance depend on the definitions and values recorded in the source data.
- Predictive model performance should be evaluated using the actual test-set results.
- The analysis should not automatically be generalised to the entire global AI employment market.

## 13. How to Explore the Project

Follow these steps to review the complete project:

1. Start with the Data folder to understand the source and analytical datasets.
2. Explore the SQL folder to review database creation, data cleaning, and analytical queries.
3. Review the R_Scripts folder to examine exploratory analysis and predictive modelling.
4. Explore the Model_Results and Assets folders to view analytical outputs and visualisations.
5. Open the Power_BI folder to access the Power BI project file and dashboard PDF.
6. Review the five dashboard previews to understand the business intelligence outputs.

## 14. Project Outcomes

This project demonstrates an integrated data analytics workflow combining database management, data preparation, exploratory analysis, predictive modelling, and business intelligence.

The completed project includes:

- PostgreSQL database creation and management.
- Data-quality assessment and cleaning.
- Relational data integration.
- SQL-based analytical queries and reporting views.
- An integrated Analytical Base Table.
- Exploratory Data Analysis using R.
- Logistic Regression-based predictive analysis.
- Model evaluation and visualisation.
- A five-page interactive Power BI dashboard.
- Business-oriented insights and recommendations.

## 15. Tools and Technologies

| Technology | Purpose |
|---|---|
| PostgreSQL | Database management and SQL analysis |
| pgAdmin 4 | Database administration |
| R | Exploratory data analysis and modelling |
| RStudio | R development environment |
| Microsoft Power BI | Interactive dashboard development |
| GitHub | Project documentation and version control |

---

**Project Title:** Global AI Hiring Analytics

**Project By:** Roshni Sharma

**Programme:** MBA

**Specialisation:** Business Analytics and Human Resource Management

**Project Type:** Academic End-to-End Data Analytics Project
