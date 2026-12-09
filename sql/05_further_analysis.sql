-- =====================================================================
-- Kenya Employee Salary Analysis
-- 05_further_analysis.sql
-- Extra questions that go beyond the four milestones: gender pay,
-- medians, hiring trends, coverage gaps and hire-by-hire comparisons.
-- =====================================================================


-- ---------------------------------------------------------------------
-- Task 18: Average pay by gender in each department
-- Conditional aggregation: several differently filtered averages in one
-- pass over the table, instead of one query per gender.
-- gap = avg_male - avg_female, using the rounded figures.
-- ---------------------------------------------------------------------
SELECT
    department,
    ROUND(AVG(CASE WHEN gender = 'Female' THEN salary_kes END)) AS avg_female,
    ROUND(AVG(CASE WHEN gender = 'Male'   THEN salary_kes END)) AS avg_male,
    ROUND(AVG(CASE WHEN gender = 'Male'   THEN salary_kes END))
      - ROUND(AVG(CASE WHEN gender = 'Female' THEN salary_kes END)) AS gap
FROM employees
GROUP BY department
ORDER BY department;


-- ---------------------------------------------------------------------
-- Task 21: Median salary by department
-- A few very high salaries pull an average up; the median is what a
-- typical person in the department earns.
-- ---------------------------------------------------------------------
SELECT
    department,
    ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY salary_kes)) AS median_salary
FROM employees
GROUP BY department
ORDER BY median_salary DESC, department;


-- ---------------------------------------------------------------------
-- Task 20: Hires per year with a running total
-- Step 1 (CTE): count hires per year.
-- Step 2: run a cumulative SUM over those yearly counts.
-- ---------------------------------------------------------------------
WITH hires_per_year AS (
    SELECT
        DATE_PART('year', hire_date) AS hire_year,
        COUNT(*)                     AS hires
    FROM employees
    GROUP BY hire_year
)
SELECT
    hire_year,
    hires,
    SUM(hires) OVER (ORDER BY hire_year) AS cumulative_hires
FROM hires_per_year
ORDER BY hire_year;


-- ---------------------------------------------------------------------
-- Task 16: Most recent hire in each department
-- "Latest record per group": number rows within each department from
-- newest to oldest and keep row 1.
-- ---------------------------------------------------------------------
WITH recent_dept_hire AS (
    SELECT
        full_name,
        department,
        hire_date,
        ROW_NUMBER() OVER (
            PARTITION BY department
            ORDER BY hire_date DESC
        ) AS hire_order
    FROM employees
)
SELECT
    department,
    full_name,
    hire_date
FROM recent_dept_hire
WHERE hire_order = 1
ORDER BY department;


-- ---------------------------------------------------------------------
-- Task 17: Counties with no one in the Data team
-- An anti-join: every county with staff, minus the counties that have
-- someone in Data.
-- ---------------------------------------------------------------------
SELECT county
FROM employees

EXCEPT

SELECT county
FROM employees
WHERE department = 'Data'

ORDER BY county;


-- ---------------------------------------------------------------------
-- Task 22: Compare each hire with the one before (Data department)
-- LAG looks back one row in hire order. The first hire has no one
-- before them, so their change is NULL.
-- ---------------------------------------------------------------------
SELECT
    full_name,
    hire_date,
    salary_kes,
    salary_kes - LAG(salary_kes) OVER (ORDER BY hire_date) AS change_from_previous
FROM employees
WHERE department = 'Data'
ORDER BY hire_date;
