-- =====================================================================
-- Kenya Employee Salary Analysis
-- 03_above_and_below_the_line.sql
-- Milestone 3: compare each person with the company average and with
-- their own department's average.
--
-- Business questions:
--   * How many employees earn more than the company average?
--   * Which employees earn more than their department's average,
--     and by how much?
-- =====================================================================


-- ---------------------------------------------------------------------
-- Task 5: Paid above the company average (subquery)
-- The scalar subquery computes one number, the company-wide mean,
-- which every row is then compared with.
-- Result: 182 employees.
-- ---------------------------------------------------------------------
SELECT
    COUNT(*) AS above_average
FROM employees
WHERE salary_kes > (SELECT AVG(salary_kes) FROM employees);


-- ---------------------------------------------------------------------
-- Task 9: Paid above their own department's average (CTE)
-- The CTE gives the department average a name, so the main query reads
-- like a sentence. The same CTE could be joined more than once, and it
-- can be run on its own to check it while building the query.
-- ---------------------------------------------------------------------
WITH dept_avg AS (
    SELECT
        department,
        ROUND(AVG(salary_kes)) AS avg_salary
    FROM employees
    GROUP BY department
)
SELECT
    e.full_name,
    e.department,
    e.salary_kes,
    e.salary_kes - d.avg_salary AS above_avg_by
FROM employees AS e
JOIN dept_avg  AS d
  ON e.department = d.department
WHERE e.salary_kes > d.avg_salary
ORDER BY above_avg_by DESC, e.full_name;


-- ---------------------------------------------------------------------
-- Task 6: Departments averaging above 150,000
-- WHERE cannot filter on an aggregate because it runs before grouping;
-- HAVING runs after.
-- ---------------------------------------------------------------------
SELECT
    department,
    COUNT(*)               AS headcount,
    ROUND(AVG(salary_kes)) AS avg_salary
FROM employees
GROUP BY department
HAVING AVG(salary_kes) > 150000
ORDER BY avg_salary DESC;


-- ---------------------------------------------------------------------
-- Task 10: Salary bands (CTE)
-- Banding is done once in the CTE; the main query only counts.
-- Without the CTE, the whole CASE expression would have to be repeated
-- in both SELECT and GROUP BY.
-- Result: 80k-150k 133 | 150k-250k 119 | 250k+ 111 | under 80k 57
-- ---------------------------------------------------------------------
WITH banded AS (
    SELECT
        CASE
            WHEN salary_kes <  80000 THEN 'Under 80k'
            WHEN salary_kes < 150000 THEN '80k to 150k'
            WHEN salary_kes < 250000 THEN '150k to 250k'
            ELSE '250k and above'
        END AS salary_band
    FROM employees
)
SELECT
    salary_band,
    COUNT(*) AS employees
FROM banded
GROUP BY salary_band
ORDER BY employees DESC;


-- ---------------------------------------------------------------------
-- Task 13: Salaries paid to three or more people
-- A classic duplicates question: group by the value, keep groups of 3+.
-- ---------------------------------------------------------------------
SELECT
    salary_kes,
    COUNT(*) AS employees
FROM employees
GROUP BY salary_kes
HAVING COUNT(*) >= 3
ORDER BY employees DESC, salary_kes DESC;
