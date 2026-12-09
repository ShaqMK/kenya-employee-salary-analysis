-- =====================================================================
-- Kenya Employee Salary Analysis
-- 01_know_the_register.sql
-- Milestone 1: confirm the headcount and check the data before trusting it.
--
-- Business questions:
--   * How many employees are there, and how many per department?
--   * What are the lowest, highest and median monthly salaries?
-- =====================================================================


-- ---------------------------------------------------------------------
-- 1.1 Data quality check
-- Row count, unique IDs, missing salaries and the salary range.
-- Result: 420 rows, 420 unique IDs, 0 missing salaries,
--         KES 41,000 to 585,000. Nothing odd to clean.
-- ---------------------------------------------------------------------
SELECT
    COUNT(*)                              AS total_rows,
    COUNT(DISTINCT employee_id)           AS unique_ids,
    COUNT(*) - COUNT(salary_kes)          AS missing_salaries,
    COUNT(DISTINCT department)            AS departments,
    COUNT(DISTINCT county)                AS counties,
    MIN(hire_date)                        AS first_hire,
    MAX(hire_date)                        AS latest_hire
FROM employees;


-- ---------------------------------------------------------------------
-- 1.2 Lowest, highest, median and mean monthly salary
-- Result: min 41,000 | max 585,000 | median 166,000 | mean 190,280
-- ---------------------------------------------------------------------
SELECT
    MIN(salary_kes)                                                  AS lowest_salary,
    MAX(salary_kes)                                                  AS highest_salary,
    ROUND(PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY salary_kes))   AS median_salary,
    ROUND(AVG(salary_kes))                                           AS mean_salary
FROM employees;


-- ---------------------------------------------------------------------
-- Exercise 2: Headcount by department
-- How many people work in each department? Largest department first.
-- ---------------------------------------------------------------------
SELECT
    department,
    COUNT(*) AS headcount
FROM employees
GROUP BY department
ORDER BY headcount DESC;


-- ---------------------------------------------------------------------
-- Task 3: Average salary by department
-- Average monthly salary rounded to the nearest shilling,
-- from the best-paid department to the least.
-- ---------------------------------------------------------------------
SELECT
    department,
    ROUND(AVG(salary_kes)) AS avg_salary
FROM employees
GROUP BY department
ORDER BY avg_salary DESC;


-- ---------------------------------------------------------------------
-- Task 1: Engineers based in Nairobi
-- Everyone in Engineering based in Nairobi county, highest salary first.
-- full_name is a tie-breaker so the row order is deterministic.
-- ---------------------------------------------------------------------
SELECT
    full_name,
    job_title,
    salary_kes
FROM employees
WHERE department = 'Engineering'
  AND county = 'Nairobi'
ORDER BY salary_kes DESC, full_name;


-- ---------------------------------------------------------------------
-- Task 12: Long-serving top performers
-- Hired before 1 January 2016 with a performance rating of 5.
-- Earliest hire first.
-- ---------------------------------------------------------------------
SELECT
    full_name,
    department,
    hire_date
FROM employees
WHERE hire_date < DATE '2016-01-01'
  AND performance_rating = 5
ORDER BY hire_date, full_name;
