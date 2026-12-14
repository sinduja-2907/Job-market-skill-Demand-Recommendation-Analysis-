CREATE DATABASE IF NOT EXISTS job_analysis;

USE job_analysis;

SELECT * FROM jobs;

SELECT COUNT(*) AS total_records
FROM jobs;

SELECT
    SUM(job_title IS NULL) AS missing_job_title,
    SUM(company IS NULL) AS missing_company,
    SUM(location IS NULL) AS missing_location,
    SUM(experience_level IS NULL) AS missing_experience,
    SUM(salary IS NULL) AS missing_salary,
    SUM(industry IS NULL) AS missing_industry,
    SUM(required_skills IS NULL) AS missing_skills
FROM jobs;

SELECT *
FROM jobs
WHERE TRIM(job_title) = ''
   OR TRIM(company) = ''
   OR TRIM(location) = ''
   OR TRIM(experience_level) = ''
   OR TRIM(industry) = ''
   OR TRIM(required_skills) = '';
   
   UPDATE jobs
SET
    job_title = TRIM(job_title),
    company = TRIM(company),
    location = TRIM(location),
    experience_level = TRIM(experience_level),
    industry = TRIM(industry),
    required_skills = TRIM(required_skills);
    
    SELECT
    job_title,
    company,
    location,
    experience_level,
    salary,
    industry,
    required_skills,
    COUNT(*) AS duplicate_count
FROM jobs
GROUP BY
    job_title,
    company,
    location,
    experience_level,
    salary,
    industry,
    required_skills
HAVING COUNT(*) > 1;

SELECT
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary,
    AVG(salary) AS average_salary
FROM jobs;

SELECT * FROM jobs
WHERE salary IS NULL
   OR salary <= 0;

SELECT DISTINCT experience_level
FROM jobs;
UPDATE jobs
SET experience_level =
    CASE
        WHEN LOWER(TRIM(experience_level)) = 'entry level'
            THEN 'Entry Level'
        WHEN LOWER(TRIM(experience_level)) = 'mid level'
            THEN 'Mid Level'
        WHEN LOWER(TRIM(experience_level)) = 'senior level'
            THEN 'Senior Level'
        ELSE TRIM(experience_level)
    END;
    
    CREATE TABLE cleaned_jobs AS
SELECT
    job_title,
    company,
    location,
    experience_level,
    salary,
    industry,
    required_skills
FROM jobs;

SELECT COUNT(*)
FROM cleaned_jobs;