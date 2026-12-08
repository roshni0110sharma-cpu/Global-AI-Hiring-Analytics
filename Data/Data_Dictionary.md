# Data Dictionary

A data dictionary describes the variables available in the project datasets, including their meanings, data types, and analytical purposes.

## 1. Dataset Structure

The project uses four related datasets.

### A. Candidates Dataset

**File:** `candidates.csv`

Contains candidate demographic, educational, professional, and technical background information.

| Variable | Data Type | Description |
|---|---|---|
| candidate_id | Identifier | Unique candidate identifier |
| age | Numeric | Candidate age |
| gender | Categorical | Candidate gender |
| country | Categorical | Candidate's country |
| education_level | Categorical | Highest education level |
| major | Categorical | Candidate's academic specialization |
| years_experience | Numeric | Years of professional experience |
| internship_count | Numeric | Number of internships |
| publications_count | Numeric | Number of publications |
| hackathons_participated | Numeric | Number of hackathons participated in |
| kaggle_score | Numeric | Candidate's Kaggle score |
| github_repositories | Numeric | Number of GitHub repositories |
| leadership_experience | Categorical | Indicates leadership experience |
| communication_score | Numeric | Communication assessment score |
| technical_score | Numeric | Technical assessment score |
| aptitude_score | Numeric | Aptitude assessment score |
| coding_test_score | Numeric | Coding test score |
| interview_score | Numeric | Interview assessment score |

### B. Hiring Process Dataset

**File:** `hiring_process.csv`

Contains recruitment-related information and hiring outcomes.

| Variable | Data Type | Description |
|---|---|---|
| candidate_id | Identifier | Candidate reference |
| application_year | Numeric | Year of application |
| hiring_stage | Categorical | Recruitment stage |
| hiring_status | Categorical | Candidate's hiring status |
| hired | Binary | Hiring outcome indicator |

### C. Salary Offers Dataset

**File:** `salary_offers.csv`

Contains candidate compensation and salary offer information.

| Variable | Data Type | Description |
|---|---|---|
| candidate_id | Identifier | Candidate reference |
| offered_salary | Numeric | Salary offered to the candidate |
| salary_currency | Categorical | Currency of the salary offer |
| offer_status | Categorical | Status of the salary offer |

### D. Skills Dataset

**File:** `skills.csv`

Contains candidate technical skills and AI-related competencies.

| Variable | Data Type | Description |
|---|---|---|
| candidate_id | Identifier | Candidate reference |
| ai_specialization | Categorical | Candidate's AI specialization |
| primary_language | Categorical | Primary programming language |
| cloud_platform | Categorical | Cloud platform knowledge |
| ml_framework | Categorical | Machine learning framework |
| llm_experience | Categorical | Large Language Model experience |
| genai_projects | Numeric | Number of Generative AI projects |
| certifications_count | Numeric | Number of certifications |

## 2. Important Analytical Variables

| Variable | Analytical Purpose |
|---|---|
| candidate_id | Connecting related datasets |
| country | Geographical candidate analysis |
| education_level | Educational background analysis |
| years_experience | Experience-based analysis |
| technical_score | Technical competency analysis |
| ai_specialization | AI specialization analysis |
| primary_language | Programming language analysis |
| offered_salary | Compensation analysis |
| hiring_status | Recruitment outcome analysis |
| hired | Predictive modelling target variable |

## 3. Data Types

- **Identifier:** Used to identify and connect candidate records.
- **Numeric:** Used for quantitative calculations and statistical analysis.
- **Categorical:** Used to classify candidates into groups.
- **Binary:** Represents two possible outcomes, such as hired or not hired.

## 4. Data Quality Considerations

The following checks are important before analysis:

- Missing value identification.
- Duplicate candidate identification.
- Primary key and foreign key validation.
- Categorical value consistency.
- Numeric range validation.
- Salary currency consistency.
- Hiring outcome validation.
- Data type verification.

## 5. Notes and Limitations

Variable descriptions are based on the dataset structure and available column names. The exact definitions of recruitment stages, salary units, currency conversions, and scoring methodologies should be confirmed from the original dataset documentation.

Salary comparisons should account for differences in currencies and units before drawing conclusions.

The data dictionary should be updated if the actual CSV column names or definitions differ from those listed here.
