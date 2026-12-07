
-- Create the Global AI Hiring Analytics table

CREATE TABLE global_ai_hiring_candidates (
    candidate_id VARCHAR(20) PRIMARY KEY,
    age INT,
    gender VARCHAR(20),
    country VARCHAR(50),
    city VARCHAR(50),
    education_level VARCHAR(30),
    university_tier VARCHAR(20),
    major VARCHAR(50),
    years_experience NUMERIC(5,1),
    internship_count INT,
    publications_count INT,
    hackathons_participated INT,
    kaggle_score INT,
    github_repositories INT,
    linkedin_connections INT,
    leadership_experience INT
);

Select * FROM global_ai_hiring_candidates;



CREATE TABLE hiring_process (
    candidate_id VARCHAR(20) PRIMARY KEY,
    communication_score INTEGER,
    technical_score INTEGER,
    aptitude_score INTEGER,
    coding_test_score INTEGER,
    interview_score INTEGER,
    hiring_rounds INTEGER,
    hired INTEGER
);

Select * FROM hiring_process;



CREATE TABLE salary_offers (
    candidate_id VARCHAR(20) PRIMARY KEY,
    expected_salary_usd NUMERIC(12,2),
    offered_salary_usd NUMERIC(12,2),
    remote_preference VARCHAR(20),
    relocation_willingness VARCHAR(10),
    company_size VARCHAR(30),
    company_rating NUMERIC(3,1),
    company_industry VARCHAR(50),
    application_month INTEGER,
    application_year INTEGER,
    offer_accepted INTEGER
);

Select * FROM salary_offers;


CREATE TABLE skills (
    candidate_id VARCHAR(20) PRIMARY KEY,
    ai_specialization VARCHAR(50),
    primary_language VARCHAR(30),
    secondary_language VARCHAR(30),
    cloud_platform VARCHAR(30),
    ml_framework VARCHAR(30),
    llm_experience VARCHAR(20),
    genai_projects INTEGER,
    certifications_count INTEGER
);

SELECT * FROM skills;



-- 1. Check candidate records
SELECT COUNT(*) AS total_candidates
FROM global_ai_hiring_candidates;

-- 2. Check hiring records
SELECT COUNT(*) AS total_hiring_records
FROM hiring_process;

-- 3. Check salary records
SELECT COUNT(*) AS total_salary_records
FROM salary_offers;

-- 4. Check skills records
SELECT COUNT(*) AS total_skills_records
FROM skills;

-- 5. Combined record count
SELECT
    (SELECT COUNT(*) FROM global_ai_hiring_candidates) AS candidates,
    (SELECT COUNT(*) FROM hiring_process) AS hiring,
    (SELECT COUNT(*) FROM salary_offers) AS salary,
    (SELECT COUNT(*) FROM skills) AS skills;



-- View first 10 candidates
SELECT *
FROM global_ai_hiring_candidates
LIMIT 10;

-- View first 10 hiring records
SELECT *
FROM hiring_process
LIMIT 10;

-- View first 10 salary records
SELECT *
FROM salary_offers
LIMIT 10;

-- View first 10 skills records
SELECT *
FROM skills
LIMIT 10;



-- 4.1 Check duplicate candidate IDs
SELECT candidate_id, COUNT(*)
FROM global_ai_hiring_candidates
GROUP BY candidate_id
HAVING COUNT(*) > 1;

-- 4.2 Check missing values in candidates
SELECT
    COUNT(*) FILTER (WHERE age IS NULL) AS missing_age,
    COUNT(*) FILTER (WHERE gender IS NULL) AS missing_gender,
    COUNT(*) FILTER (WHERE country IS NULL) AS missing_country,
    COUNT(*) FILTER (WHERE education_level IS NULL) AS missing_education,
    COUNT(*) FILTER (WHERE years_experience IS NULL) AS missing_experience
FROM global_ai_hiring_candidates;

-- 4.3 Check invalid age
SELECT *
FROM global_ai_hiring_candidates
WHERE age < 18 OR age > 100;

-- 4.4 Check negative experience
SELECT *
FROM global_ai_hiring_candidates
WHERE years_experience < 0;

-- 4.5 Check hiring score ranges
SELECT *
FROM hiring_process
WHERE communication_score NOT BETWEEN 0 AND 100
   OR technical_score NOT BETWEEN 0 AND 100
   OR aptitude_score NOT BETWEEN 0 AND 100
   OR coding_test_score NOT BETWEEN 0 AND 100
   OR interview_score NOT BETWEEN 0 AND 100;

-- 4.6 Check hiring outcome
SELECT DISTINCT hired
FROM hiring_process
ORDER BY hired;

-- 4.7 Check salary errors
SELECT *
FROM salary_offers
WHERE expected_salary_usd <= 0
   OR offered_salary_usd <= 0
   OR company_rating NOT BETWEEN 0 AND 5;

-- 4.8 Check application year and month
SELECT *
FROM salary_offers
WHERE application_month NOT BETWEEN 1 AND 12
   OR application_year NOT BETWEEN 2020 AND 2026;

-- 4.9 Check offer acceptance
SELECT DISTINCT offer_accepted
FROM salary_offers
ORDER BY offer_accepted;



-- Check unmatched hiring records
SELECT COUNT(*) AS unmatched_hiring
FROM hiring_process h
LEFT JOIN global_ai_hiring_candidates c
ON h.candidate_id = c.candidate_id
WHERE c.candidate_id IS NULL;

-- Check unmatched salary records
SELECT COUNT(*) AS unmatched_salary
FROM salary_offers s
LEFT JOIN global_ai_hiring_candidates c
ON s.candidate_id = c.candidate_id
WHERE c.candidate_id IS NULL;

-- Check unmatched skills records
SELECT COUNT(*) AS unmatched_skills
FROM skills sk
LEFT JOIN global_ai_hiring_candidates c
ON sk.candidate_id = c.candidate_id
WHERE c.candidate_id IS NULL;



-- Add foreign key relationships

ALTER TABLE hiring_process
ADD CONSTRAINT fk_hiring_candidate
FOREIGN KEY (candidate_id)
REFERENCES global_ai_hiring_candidates(candidate_id);

ALTER TABLE salary_offers
ADD CONSTRAINT fk_salary_candidate
FOREIGN KEY (candidate_id)
REFERENCES global_ai_hiring_candidates(candidate_id);

ALTER TABLE skills
ADD CONSTRAINT fk_skills_candidate
FOREIGN KEY (candidate_id)
REFERENCES global_ai_hiring_candidates(candidate_id);



-- Create cleaned candidate view

CREATE OR REPLACE VIEW vw_clean_candidates AS
SELECT
    candidate_id,
    age,
    INITCAP(TRIM(gender)) AS gender,
    INITCAP(TRIM(country)) AS country,
    INITCAP(TRIM(city)) AS city,
    INITCAP(TRIM(education_level)) AS education_level,
    TRIM(university_tier) AS university_tier,
    INITCAP(TRIM(major)) AS major,
    years_experience,
    internship_count,
    publications_count,
    hackathons_participated,
    kaggle_score,
    github_repositories,
    linkedin_connections,
    leadership_experience
FROM global_ai_hiring_candidates
WHERE age BETWEEN 18 AND 100
  AND years_experience >= 0
  AND internship_count >= 0
  AND publications_count >= 0
  AND hackathons_participated >= 0;



-- Create cleaned hiring view

CREATE OR REPLACE VIEW vw_clean_hiring AS
SELECT
    candidate_id,
    communication_score,
    technical_score,
    aptitude_score,
    coding_test_score,
    interview_score,
    hiring_rounds,
    hired
FROM hiring_process
WHERE communication_score BETWEEN 0 AND 100
  AND technical_score BETWEEN 0 AND 100
  AND aptitude_score BETWEEN 0 AND 100
  AND coding_test_score BETWEEN 0 AND 100
  AND interview_score BETWEEN 0 AND 100
  AND hired IN (0,1);



-- Create cleaned salary view

CREATE OR REPLACE VIEW vw_clean_salary AS
SELECT
    candidate_id,
    expected_salary_usd,
    offered_salary_usd,
    TRIM(remote_preference) AS remote_preference,
    TRIM(relocation_willingness) AS relocation_willingness,
    TRIM(company_size) AS company_size,
    company_rating,
    TRIM(company_industry) AS company_industry,
    application_month,
    application_year,
    offer_accepted
FROM salary_offers
WHERE expected_salary_usd > 0
  AND offered_salary_usd > 0
  AND company_rating BETWEEN 0 AND 5
  AND application_month BETWEEN 1 AND 12
  AND application_year BETWEEN 2020 AND 2026
  AND offer_accepted IN (0,1);



-- Create cleaned skills view

CREATE OR REPLACE VIEW vw_clean_skills AS
SELECT
    candidate_id,
    INITCAP(TRIM(ai_specialization)) AS ai_specialization,
    TRIM(primary_language) AS primary_language,
    TRIM(secondary_language) AS secondary_language,
    TRIM(cloud_platform) AS cloud_platform,
    TRIM(ml_framework) AS ml_framework,
    TRIM(llm_experience) AS llm_experience,
    genai_projects,
    certifications_count
FROM skills
WHERE genai_projects >= 0
  AND certifications_count >= 0;



-- Create Master Analytical Base Table

CREATE OR REPLACE VIEW vw_global_ai_hiring_abt AS
SELECT
    c.candidate_id,
    c.age,
    c.gender,
    c.country,
    c.city,
    c.education_level,
    c.university_tier,
    c.major,
    c.years_experience,
    c.internship_count,
    c.publications_count,
    c.hackathons_participated,
    c.kaggle_score,
    c.github_repositories,
    c.linkedin_connections,
    c.leadership_experience,

    h.communication_score,
    h.technical_score,
    h.aptitude_score,
    h.coding_test_score,
    h.interview_score,
    h.hiring_rounds,
    h.hired,

    s.expected_salary_usd,
    s.offered_salary_usd,
    s.remote_preference,
    s.relocation_willingness,
    s.company_size,
    s.company_rating,
    s.company_industry,
    s.application_month,
    s.application_year,
    s.offer_accepted,

    sk.ai_specialization,
    sk.primary_language,
    sk.secondary_language,
    sk.cloud_platform,
    sk.ml_framework,
    sk.llm_experience,
    sk.genai_projects,
    sk.certifications_count,

    ROUND(
        (h.technical_score + h.aptitude_score +
         h.coding_test_score + h.interview_score)::NUMERIC / 4,
        2
    ) AS average_assessment_score,

    ROUND(
        s.offered_salary_usd - s.expected_salary_usd,
        2
    ) AS salary_difference,

    CASE
        WHEN s.offered_salary_usd > s.expected_salary_usd
            THEN 'Above Expectation'
        WHEN s.offered_salary_usd < s.expected_salary_usd
            THEN 'Below Expectation'
        ELSE 'Equal to Expectation'
    END AS salary_comparison

FROM vw_clean_candidates c

INNER JOIN vw_clean_hiring h
    ON c.candidate_id = h.candidate_id

INNER JOIN vw_clean_salary s
    ON c.candidate_id = s.candidate_id

INNER JOIN vw_clean_skills sk
    ON c.candidate_id = sk.candidate_id;



SELECT COUNT(*) AS abt_records
FROM vw_global_ai_hiring_abt;

SELECT *
FROM vw_global_ai_hiring_abt
LIMIT 20;



SELECT
    COUNT(*) AS total_candidates,
    COUNT(*) FILTER (WHERE hired = 1) AS hired_candidates,
    COUNT(*) FILTER (WHERE hired = 0) AS not_hired_candidates,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE hired = 1)
        / NULLIF(COUNT(*), 0), 2
    ) AS hiring_rate_percentage
FROM vw_global_ai_hiring_abt;



SELECT
    country,
    COUNT(*) AS total_candidates,
    COUNT(*) FILTER (WHERE hired = 1) AS hired_candidates,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE hired = 1)
        / NULLIF(COUNT(*), 0), 2
    ) AS hiring_rate
FROM vw_global_ai_hiring_abt
GROUP BY country
ORDER BY hiring_rate DESC;



SELECT
    application_year,
    COUNT(*) AS total_applications,
    COUNT(*) FILTER (WHERE hired = 1) AS hired_candidates,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE hired = 1)
        / NULLIF(COUNT(*), 0), 2
    ) AS hiring_rate
FROM vw_global_ai_hiring_abt
GROUP BY application_year
ORDER BY application_year;



SELECT
    ai_specialization,
    COUNT(*) AS total_candidates,
    COUNT(*) FILTER (WHERE hired = 1) AS hired_candidates,
    ROUND(AVG(technical_score), 2) AS avg_technical_score
FROM vw_global_ai_hiring_abt
GROUP BY ai_specialization
ORDER BY total_candidates DESC;



SELECT
    primary_language,
    COUNT(*) AS total_candidates,
    COUNT(*) FILTER (WHERE hired = 1) AS hired_candidates
FROM vw_global_ai_hiring_abt
GROUP BY primary_language
ORDER BY total_candidates DESC;



SELECT
    CASE
        WHEN years_experience < 1 THEN '0-1 Years'
        WHEN years_experience < 3 THEN '1-3 Years'
        WHEN years_experience < 5 THEN '3-5 Years'
        WHEN years_experience < 10 THEN '5-10 Years'
        ELSE '10+ Years'
    END AS experience_group,

    COUNT(*) AS total_candidates,
    COUNT(*) FILTER (WHERE hired = 1) AS hired_candidates,

    ROUND(
        100.0 * COUNT(*) FILTER (WHERE hired = 1)
        / NULLIF(COUNT(*), 0), 2
    ) AS hiring_rate

FROM vw_global_ai_hiring_abt
GROUP BY 1
ORDER BY MIN(years_experience);



SELECT
    company_industry,
    COUNT(*) AS total_offers,
    ROUND(AVG(expected_salary_usd), 2) AS avg_expected_salary,
    ROUND(AVG(offered_salary_usd), 2) AS avg_offered_salary,
    ROUND(AVG(salary_difference), 2) AS avg_salary_difference
FROM vw_global_ai_hiring_abt
GROUP BY company_industry
ORDER BY avg_offered_salary DESC;



SELECT
    company_size,
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE offer_accepted = 1) AS accepted_offers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE offer_accepted = 1)
        / NULLIF(COUNT(*), 0), 2
    ) AS acceptance_rate
FROM vw_global_ai_hiring_abt
GROUP BY company_size
ORDER BY acceptance_rate DESC;



SELECT
    CASE
        WHEN average_assessment_score < 40 THEN 'Below 40'
        WHEN average_assessment_score < 60 THEN '40-59'
        WHEN average_assessment_score < 80 THEN '60-79'
        ELSE '80-100'
    END AS score_group,

    COUNT(*) AS candidates,
    COUNT(*) FILTER (WHERE hired = 1) AS hired_candidates

FROM vw_global_ai_hiring_abt
GROUP BY 1
ORDER BY 1;



SELECT
    CASE
        WHEN genai_projects = 0 THEN 'No Projects'
        WHEN genai_projects BETWEEN 1 AND 3 THEN '1-3 Projects'
        WHEN genai_projects BETWEEN 4 AND 7 THEN '4-7 Projects'
        ELSE '8+ Projects'
    END AS genai_project_group,

    COUNT(*) AS candidates,
    COUNT(*) FILTER (WHERE hired = 1) AS hired_candidates

FROM vw_global_ai_hiring_abt
GROUP BY 1
ORDER BY 1;



WITH hiring_summary AS (
    SELECT
        country,
        COUNT(*) AS total_candidates,
        COUNT(*) FILTER (WHERE hired = 1) AS hired_candidates
    FROM vw_global_ai_hiring_abt
    GROUP BY country
)

SELECT
    country,
    total_candidates,
    hired_candidates,
    ROUND(
        100.0 * hired_candidates /
        NULLIF(total_candidates, 0), 2
    ) AS hiring_percentage
FROM hiring_summary
ORDER BY hiring_percentage DESC;



WITH salary_analysis AS (
    SELECT
        candidate_id,
        country,
        company_industry,
        expected_salary_usd,
        offered_salary_usd,
        salary_difference
    FROM vw_global_ai_hiring_abt
)

SELECT
    company_industry,
    COUNT(*) AS offers,
    ROUND(AVG(expected_salary_usd), 2) AS avg_expected,
    ROUND(AVG(offered_salary_usd), 2) AS avg_offered,
    ROUND(AVG(salary_difference), 2) AS avg_difference
FROM salary_analysis
GROUP BY company_industry
ORDER BY avg_offered DESC;



WITH country_stats AS (
    SELECT
        country,
        COUNT(*) AS total_candidates,
        COUNT(*) FILTER (WHERE hired = 1) AS hired_candidates
    FROM vw_global_ai_hiring_abt
    GROUP BY country
)

SELECT
    country,
    total_candidates,
    hired_candidates,

    RANK() OVER (
        ORDER BY hired_candidates DESC
    ) AS hiring_rank,

    DENSE_RANK() OVER (
        ORDER BY total_candidates DESC
    ) AS candidate_volume_rank

FROM country_stats;



WITH specialization_stats AS (
    SELECT
        ai_specialization,
        COUNT(*) AS total_candidates,
        COUNT(*) FILTER (WHERE hired = 1) AS hired_candidates
    FROM vw_global_ai_hiring_abt
    GROUP BY ai_specialization
)

SELECT
    ai_specialization,
    total_candidates,
    hired_candidates,

    DENSE_RANK() OVER (
        ORDER BY hired_candidates DESC
    ) AS specialization_rank

FROM specialization_stats;



WITH yearly_hiring AS (
    SELECT
        application_year,
        COUNT(*) AS total_candidates,
        COUNT(*) FILTER (WHERE hired = 1) AS hired_candidates
    FROM vw_global_ai_hiring_abt
    GROUP BY application_year
)

SELECT
    application_year,
    total_candidates,
    hired_candidates,

    ROUND(
        AVG(hired_candidates) OVER (
            ORDER BY application_year
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ), 2
    ) AS three_year_moving_average

FROM yearly_hiring
ORDER BY application_year;



SELECT
    candidate_id,
    country,
    average_assessment_score,

    ROW_NUMBER() OVER (
        PARTITION BY country
        ORDER BY average_assessment_score DESC
    ) AS candidate_rank

FROM vw_global_ai_hiring_abt;



CREATE OR REPLACE VIEW vw_hiring_kpi AS
SELECT
    COUNT(*) AS total_candidates,

    COUNT(*) FILTER (
        WHERE hired = 1
    ) AS hired_candidates,

    COUNT(*) FILTER (
        WHERE hired = 0
    ) AS rejected_candidates,

    ROUND(
        100.0 * COUNT(*) FILTER (WHERE hired = 1)
        / NULLIF(COUNT(*), 0), 2
    ) AS hiring_rate,

    ROUND(AVG(technical_score), 2) AS avg_technical_score,

    ROUND(AVG(interview_score), 2) AS avg_interview_score

FROM vw_global_ai_hiring_abt;



CREATE OR REPLACE VIEW vw_country_dashboard AS
SELECT
    country,
    COUNT(*) AS candidates,
    COUNT(*) FILTER (WHERE hired = 1) AS hired,
    ROUND(AVG(technical_score), 2) AS avg_technical_score,
    ROUND(AVG(offered_salary_usd), 2) AS avg_salary
FROM vw_global_ai_hiring_abt
GROUP BY country;



CREATE OR REPLACE VIEW vw_yearly_dashboard AS
SELECT
    application_year,
    COUNT(*) AS applications,
    COUNT(*) FILTER (WHERE hired = 1) AS hired,
    COUNT(*) FILTER (WHERE offer_accepted = 1) AS accepted_offers,
    ROUND(AVG(offered_salary_usd), 2) AS avg_offered_salary
FROM vw_global_ai_hiring_abt
GROUP BY application_year;



CREATE OR REPLACE VIEW vw_skills_dashboard AS
SELECT
    ai_specialization,
    primary_language,
    cloud_platform,
    ml_framework,
    COUNT(*) AS candidate_count,
    COUNT(*) FILTER (WHERE hired = 1) AS hired_count
FROM vw_global_ai_hiring_abt
GROUP BY
    ai_specialization,
    primary_language,
    cloud_platform,
    ml_framework;



-- Check all analytical views

SELECT * FROM vw_hiring_kpi;

SELECT * FROM vw_country_dashboard
ORDER BY candidates DESC;

SELECT * FROM vw_yearly_dashboard
ORDER BY application_year;

SELECT * FROM vw_skills_dashboard
LIMIT 20;

-- Check final ABT record count

SELECT COUNT(*) AS final_analytical_records
FROM vw_global_ai_hiring_abt;

-- Check candidate ID uniqueness

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT candidate_id) AS unique_candidates
FROM vw_global_ai_hiring_abt;



SELECT *
FROM vw_global_ai_hiring_abt;


SELECT
    (SELECT COUNT(*) FROM global_ai_hiring_candidates) AS candidates,
    (SELECT COUNT(*) FROM hiring_process) AS hiring,
    (SELECT COUNT(*) FROM salary_offers) AS salary,
    (SELECT COUNT(*) FROM skills) AS skills;