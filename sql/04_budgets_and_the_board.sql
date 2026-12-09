-- =====================================================================
-- Kenya Employee Salary Analysis
-- 04_budgets_and_the_board.sql
-- Milestone 4: join the register to the departments table and compare
-- each department's annual salary bill with its budget.
--
-- Business questions:
--   * Which departments spend more than 60% of their annual budget
--     on salaries?
--   * What one change would you recommend, and which query supports it?
--     (see docs/findings.md)
-- =====================================================================


-- ---------------------------------------------------------------------
-- Task 8: Annual salary bill against budget
-- Salaries are MONTHLY and budgets are ANNUAL, so the bill is x12.
-- 100.0 forces decimal division before rounding.
-- Result: every department is above 60%; in fact all are above 100%,
--         from Human Resources (134.1%) to Sales (226.7%).
-- ---------------------------------------------------------------------
SELECT
    e.department,
    SUM(e.salary_kes) * 12                                            AS annual_salary_bill,
    ROUND(100.0 * SUM(e.salary_kes) * 12 / d.annual_budget_kes, 1)    AS budget_share_pct
FROM employees   AS e
JOIN departments AS d
  ON e.department = d.department
GROUP BY e.department, d.annual_budget_kes
ORDER BY budget_share_pct DESC;


-- ---------------------------------------------------------------------
-- 4.1 Departments over the 60% threshold (the board question, filtered)
-- ---------------------------------------------------------------------
SELECT
    e.department,
    d.head_of_department,
    COUNT(*)                                                          AS headcount,
    SUM(e.salary_kes) * 12                                            AS annual_salary_bill,
    d.annual_budget_kes,
    ROUND(100.0 * SUM(e.salary_kes) * 12 / d.annual_budget_kes, 1)    AS budget_share_pct
FROM employees   AS e
JOIN departments AS d
  ON e.department = d.department
GROUP BY e.department, d.head_of_department, d.annual_budget_kes
HAVING 100.0 * SUM(e.salary_kes) * 12 / d.annual_budget_kes > 60
ORDER BY budget_share_pct DESC;


-- ---------------------------------------------------------------------
-- Task 11: Each department's share of the payroll (two CTEs)
-- CTE 1 totals salaries per department; CTE 2 totals the whole company.
-- CROSS JOIN attaches the single company total to every department row.
-- Result: Engineering has 34.6% of the payroll with 24.5% of the staff.
-- ---------------------------------------------------------------------
WITH dept_totals AS (
    SELECT
        department,
        SUM(salary_kes) AS monthly_bill
    FROM employees
    GROUP BY department
),
company_total AS (
    SELECT
        SUM(salary_kes) AS total_bill
    FROM employees
)
SELECT
    d.department,
    d.monthly_bill,
    ROUND(100.0 * d.monthly_bill / c.total_bill, 1) AS share_pct,
    RANK() OVER (ORDER BY d.monthly_bill DESC)      AS bill_rank
FROM dept_totals         AS d
CROSS JOIN company_total AS c
ORDER BY bill_rank;
