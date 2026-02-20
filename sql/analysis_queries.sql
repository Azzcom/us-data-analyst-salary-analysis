-- ============================================
-- US Data Analyst Salary Analysis
-- Author: Azizbek Aripov
-- Database: job_analysis
-- ============================================

-- --------------------------------------------
-- 1. DATA PREPARATION
-- --------------------------------------------

-- Add Primary Key
ALTER TABLE jobs
ADD COLUMN id INT NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST;

-- Remove salary outliers
DELETE FROM jobs
WHERE avg_salary < 10000;


-- --------------------------------------------
-- 2. MARKET DISTRIBUTION
-- --------------------------------------------

-- Total number of jobs
SELECT COUNT(*) AS total_jobs
FROM jobs;

-- Jobs by level
SELECT job_level, COUNT(*) AS cnt
FROM jobs
GROUP BY job_level
ORDER BY cnt DESC;


-- --------------------------------------------
-- 3. SALARY BY LEVEL
-- --------------------------------------------

SELECT job_level,
       ROUND(AVG(avg_salary), 0) AS avg_salary
FROM jobs
GROUP BY job_level
ORDER BY avg_salary DESC;


-- --------------------------------------------
-- 4. GEOGRAPHIC ANALYSIS
-- --------------------------------------------

-- Top cities by number of jobs
SELECT city, COUNT(*) AS cnt
FROM jobs
GROUP BY city
ORDER BY cnt DESC
LIMIT 10;

-- Salary by city (min sample 20)
SELECT city,
       COUNT(*) AS cnt,
       ROUND(AVG(avg_salary), 0) AS avg_salary
FROM jobs
GROUP BY city
HAVING cnt >= 20
ORDER BY avg_salary DESC
LIMIT 10;


-- --------------------------------------------
-- 5. INDUSTRY & SECTOR ANALYSIS
-- --------------------------------------------

SELECT industry,
       COUNT(*) AS cnt,
       ROUND(AVG(avg_salary), 0) AS avg_salary
FROM jobs
WHERE industry <> '-1'
GROUP BY industry
HAVING cnt >= 20
ORDER BY avg_salary DESC
LIMIT 10;

SELECT sector,
       COUNT(*) AS cnt,
       ROUND(AVG(avg_salary), 0) AS avg_salary
FROM jobs
WHERE sector <> '-1'
GROUP BY sector
HAVING cnt >= 20
ORDER BY avg_salary DESC;


-- --------------------------------------------
-- 6. COMPANY CHARACTERISTICS
-- --------------------------------------------

-- Salary by company size
SELECT size,
       COUNT(*) AS cnt,
       ROUND(AVG(avg_salary), 0) AS avg_salary
FROM jobs
GROUP BY size
ORDER BY avg_salary DESC;

-- Salary by revenue category
SELECT
    CASE
        WHEN revenue LIKE '%billion%' THEN 'Billion+'
        WHEN revenue LIKE '%million%' THEN 'Million range'
        ELSE 'Unknown'
    END AS revenue_group,
    COUNT(*) AS cnt,
    ROUND(AVG(avg_salary), 0) AS avg_salary
FROM jobs
GROUP BY revenue_group
ORDER BY avg_salary DESC;


-- --------------------------------------------
-- 7. MULTI-FACTOR ANALYSIS
-- --------------------------------------------

-- Salary by City & Industry
SELECT city,
       industry,
       COUNT(*) AS cnt,
       ROUND(AVG(avg_salary), 0) AS avg_salary
FROM jobs
WHERE industry <> '-1'
  AND city IN ('New York', 'San Francisco', 'Chicago')
GROUP BY city, industry
HAVING cnt >= 10
ORDER BY avg_salary DESC;