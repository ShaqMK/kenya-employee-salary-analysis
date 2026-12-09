-- =====================================================================
-- Kenya Employee Salary Analysis
-- 02_top_of_the_payroll.sql
-- Milestone 2: the highest earners overall and within each department.
--
-- Business questions:
--   * Who is the second highest paid employee, and what happens to the
--     query if two people share the top salary?
--   * Who are the top three earners in each department?
-- =====================================================================


-- ---------------------------------------------------------------------
-- Task 4: The second highest paid employee
-- ---------------------------------------------------------------------

-- Approach A: sort and skip one row with OFFSET (submitted answer).
-- Simple, but it counts ROWS: if two people shared the top salary,
-- this would return the second of them, not the next salary down.
SELECT
    full_name,
    department,
    salary_kes
FROM employees
ORDER BY salary_kes DESC
OFFSET 1
LIMIT 1;

-- Approach B: the largest salary below the maximum (subquery).
-- Counts distinct SALARIES, so a tie at the top is skipped correctly.
SELECT
    full_name,
    department,
    salary_kes
FROM employees
WHERE salary_kes < (SELECT MAX(salary_kes) FROM employees)
ORDER BY salary_kes DESC
LIMIT 1;

-- In this dataset the top salary (585,000) is held by one person,
-- so both approaches return the same employee: Diana Onyango, Finance, 540,000.


-- ---------------------------------------------------------------------
-- Task 14: Everyone on the fourth highest salary
-- LIMIT 1 OFFSET 3 is not enough: it counts rows, not distinct salaries,
-- and can only return one person. DENSE_RANK gives tied salaries the same
-- rank with no gaps, so every person on that salary is returned.
-- Result: Ann Odhiambo and Ruth Gitau, both on 498,000.
-- ---------------------------------------------------------------------
WITH ranked_salary AS (
    SELECT
        full_name,
        department,
        salary_kes,
        DENSE_RANK() OVER (ORDER BY salary_kes DESC) AS salary_rank
    FROM employees
)
SELECT
    full_name,
    department,
    salary_kes
FROM ranked_salary
WHERE salary_rank = 4
ORDER BY full_name;


-- ---------------------------------------------------------------------
-- Task 7: Top three earners in each department
-- ROW_NUMBER numbers people within each department without collapsing
-- rows the way GROUP BY would. A window function cannot be used in
-- WHERE, so the numbering happens in a CTE and the filter outside it.
-- ---------------------------------------------------------------------
WITH ranked_salary AS (
    SELECT
        department,
        full_name,
        salary_kes,
        ROW_NUMBER() OVER (
            PARTITION BY department
            ORDER BY salary_kes DESC
        ) AS rank_in_department
    FROM employees
)
SELECT
    department,
    full_name,
    salary_kes,
    rank_in_department
FROM ranked_salary
WHERE rank_in_department <= 3
ORDER BY department, rank_in_department;


-- ---------------------------------------------------------------------
-- Task 15: The top earner in each department
-- If two people tie for the top salary in a department, both appear,
-- which is why this uses DENSE_RANK rather than ROW_NUMBER.
-- ---------------------------------------------------------------------
WITH highest_dept_salary AS (
    SELECT
        full_name,
        department,
        salary_kes,
        DENSE_RANK() OVER (
            PARTITION BY department
            ORDER BY salary_kes DESC
        ) AS salary_rank
    FROM employees
)
SELECT
    department,
    full_name,
    salary_kes
FROM highest_dept_salary
WHERE salary_rank = 1
ORDER BY department, full_name;


-- ---------------------------------------------------------------------
-- Task 19: Second highest salary in each department
-- Combines PARTITION BY with DENSE_RANK: the second highest DISTINCT
-- salary per department, keeping ties.
-- ---------------------------------------------------------------------
WITH ranked_salary AS (
    SELECT
        full_name,
        department,
        salary_kes,
        DENSE_RANK() OVER (
            PARTITION BY department
            ORDER BY salary_kes DESC
        ) AS salary_rank
    FROM employees
)
SELECT
    department,
    full_name,
    salary_kes
FROM ranked_salary
WHERE salary_rank = 2
ORDER BY department, full_name;
