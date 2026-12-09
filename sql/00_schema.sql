-- =====================================================================
-- Kenya Employee Salary Analysis
-- 00_schema.sql: table definitions for the two source CSV files
-- Dialect: PostgreSQL / DuckDB
-- =====================================================================

DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- One row per department: its head, annual budget, office and founding year.
CREATE TABLE departments (
    department          TEXT PRIMARY KEY,
    head_of_department  TEXT,
    annual_budget_kes   BIGINT,      -- approved ANNUAL budget, salaries included
    office              TEXT,        -- county of the main office
    founded_year        INTEGER
);

-- One row per employee: the payroll register.
CREATE TABLE employees (
    employee_id         INTEGER PRIMARY KEY,
    full_name           TEXT,
    gender              TEXT,        -- 'Female' or 'Male'
    department          TEXT REFERENCES departments (department),
    job_title           TEXT,
    county              TEXT,
    hire_date           DATE,
    salary_kes          INTEGER,     -- gross MONTHLY salary in KES
    age                 INTEGER,
    performance_rating  INTEGER      -- 1 (lowest) to 5 (highest)
);

-- Load the data (PostgreSQL, from psql):
--   \copy departments FROM 'data/departments.csv' CSV HEADER
--   \copy employees   FROM 'data/employees.csv'   CSV HEADER
--
-- Load the data (DuckDB):
--   COPY departments FROM 'data/departments.csv' (HEADER);
--   COPY employees   FROM 'data/employees.csv'   (HEADER);
