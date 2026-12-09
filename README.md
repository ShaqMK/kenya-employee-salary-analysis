# Kenya Employee Salary Analysis (SQL)

![SQL](https://img.shields.io/badge/SQL-PostgreSQL%20%7C%20DuckDB-336791?logo=postgresql&logoColor=white)
![Level](https://img.shields.io/badge/level-beginner%20→%20advanced-informational)
![Exercises](https://img.shields.io/badge/graded%20SQL%20exercises-22%2F22%20passed-success)

A people-analytics project answering a CEO's payroll questions for **Savanna Tech Group**, a Nairobi company with 420 staff across eight departments. Using SQL only, I profile the payroll, rank the top earners, compare individuals with group averages and test every department's salary bill against its budget.

> **Project source:** [DSEAfrica Data Lab: Kenya Employee Salary Analysis](https://www.dataeast.africa/projects/kenya-employee-salaries). The scenario and dataset are provided by DSEAfrica for training. The queries and the analysis in this repository are my own work.

---

## The business problem

Leadership sets pay by instinct and department heads argue from anecdotes. Before the next board meeting, the CEO wants straight answers from the payroll extract:

- headcount and pay by department
- the highest earners, overall and within each department
- who is paid above their department's average
- whether any department's salary bill has outgrown its budget

The aim is a **clear, repeatable set of queries** so that the next pay review is based on numbers rather than negotiation. Full brief: [`docs/project-brief.md`](docs/project-brief.md).

## Headline findings

| | |
|---|---|
| **Headcount** | 420 employees, 8 departments, 11 counties, hired between Jan 2014 and Nov 2025 |
| **Monthly salary** | KES 41,000 to 585,000; median KES 166,000; mean KES 190,280 |
| **Above the company average** | 182 employees (43%). The mean sits above the median, so pay is skewed by a high-earning tail |
| **Largest payroll** | Engineering: 24.5% of staff but 34.6% of the monthly salary bill |
| **Budget check** | Every department's annual salary bill is **above 100%** of its approved budget, from 134% (HR) to 227% (Sales) |

The budget result is the main point for the board: on these figures, all eight departments clear the 60% threshold, and none could pay its staff from its stated budget. Either the budgets are understated or the payroll has grown well past what was approved. Details and the recommendation: [`docs/findings.md`](docs/findings.md).

## Repository structure

```
kenya-employee-salary-analysis/
├── README.md                         ← you are here
├── docs/
│   ├── project-brief.md              scenario, business questions, data dictionary
│   └── findings.md                   CEO summary: results, insights, recommendation
├── sql/
│   ├── 00_schema.sql                 table definitions for both CSV files
│   ├── 01_know_the_register.sql      profiling, headcount, averages, filters
│   ├── 02_top_of_the_payroll.sql     top earners, Nth highest, ties, ranking
│   ├── 03_above_and_below_the_line.sql  subqueries, CTEs, salary bands, duplicates
│   ├── 04_budgets_and_the_board.sql  joins to departments, budget share, payroll share
│   └── 05_further_analysis.sql       gender pay, medians, hiring trend, anti-join, LAG
└── data/
    └── README.md                     where to get the two CSV files
```

## Business questions and where they are answered

| # | Business question | Technique | File |
|---|---|---|---|
| 1 | How many employees are there, and how many per department? | `GROUP BY`, `COUNT` | [01](sql/01_know_the_register.sql) |
| 2 | What are the lowest, highest and median monthly salaries? | aggregates, `PERCENTILE_CONT` | [01](sql/01_know_the_register.sql) |
| 3 | Who is the second highest paid employee, and what if two people share the top salary? | `OFFSET`, subquery, `DENSE_RANK` | [02](sql/02_top_of_the_payroll.sql) |
| 4 | Who are the top three earners in each department? | `ROW_NUMBER() OVER (PARTITION BY …)` | [02](sql/02_top_of_the_payroll.sql) |
| 5 | How many employees earn more than the company average? | scalar subquery | [03](sql/03_above_and_below_the_line.sql) |
| 6 | Which employees earn more than their department's average, and by how much? | CTE + join | [03](sql/03_above_and_below_the_line.sql) |
| 7 | Which departments spend more than 60% of their annual budget on salaries? | `JOIN`, calculated ratio | [04](sql/04_budgets_and_the_board.sql) |
| 8 | What one change would you recommend, and which query supports it? | — | [findings](docs/findings.md) |

### All 22 Tasks

| # | Task | Level | Key concept | File |
|---|---|---|---|---|
| 1 | Engineers based in Nairobi | Beginner | `WHERE`, multi-column `ORDER BY` | 01 |
| 2 | Headcount by department | Beginner | `GROUP BY` | 01 |
| 3 | Average salary by department | Beginner | `AVG`, `ROUND` | 01 |
| 4 | The second highest paid employee | Intermediate | `OFFSET` vs subquery | 02 |
| 5 | Paid above the company average | Intermediate | scalar subquery | 03 |
| 6 | Departments averaging above 150,000 | Intermediate | `HAVING` | 03 |
| 7 | Top three earners in each department | Intermediate | `ROW_NUMBER` | 02 |
| 8 | Annual salary bill against budget | Intermediate | `JOIN`, ratios | 04 |
| 9 | CTE: paid above their own department's average | Advanced | CTE | 03 |
| 10 | CTE: salary bands | Advanced | `CASE` in a CTE | 03 |
| 11 | Two CTEs: each department's share of the payroll | Advanced | chained CTEs, `CROSS JOIN`, `RANK` | 04 |
| 12 | Long-serving top performers | Beginner | date filters | 01 |
| 13 | Salaries paid to three or more people | Beginner | duplicates with `HAVING` | 03 |
| 14 | Everyone on the fourth highest salary | Intermediate | `DENSE_RANK`, ties | 02 |
| 15 | The top earner in each department | Intermediate | ties per group | 02 |
| 16 | Most recent hire in each department | Intermediate | latest record per group | 05 |
| 17 | Counties with no one in the Data team | Intermediate | anti-join with `EXCEPT` | 05 |
| 18 | Average pay by gender in each department | Intermediate | conditional aggregation | 05 |
| 19 | Second highest salary in each department | Advanced | `DENSE_RANK` + `PARTITION BY` | 02 |
| 20 | Hires per year with a running total | Advanced | CTE + `SUM() OVER` | 05 |
| 21 | Median salary by department | Advanced | `PERCENTILE_CONT` | 05 |
| 22 | Compare each hire with the one before | Advanced | `LAG` | 05 |

## Skills demonstrated

- **Filtering, sorting and aggregation:** `WHERE`, `ORDER BY`, `GROUP BY`, `HAVING`
- **Subqueries:** scalar subqueries for company-wide benchmarks
- **Common table expressions:** single and chained CTEs that turn a multi-step analysis into readable stages
- **Window functions:** `ROW_NUMBER`, `RANK`, `DENSE_RANK`, `LAG`, running `SUM() OVER`
- **Joins and set operations:** `INNER JOIN`, `CROSS JOIN`, `EXCEPT` as an anti-join
- **Handling ties correctly:** why `LIMIT … OFFSET` counts rows while `DENSE_RANK` counts distinct values
- **Business translation:** turning query output into a board-level summary and recommendation

## How to run

The queries use standard SQL that runs on **PostgreSQL** and **DuckDB**, and were tested in the DSEAfrica SQL workspace.

**DuckDB (quickest):**

```bash
# put employees.csv and departments.csv in data/ (see data/README.md)
duckdb salaries.duckdb
```

```sql
CREATE TABLE employees   AS SELECT * FROM read_csv_auto('data/employees.csv');
CREATE TABLE departments AS SELECT * FROM read_csv_auto('data/departments.csv');
.read sql/01_know_the_register.sql
```

**PostgreSQL:**

```bash
psql -d salaries -f sql/00_schema.sql
psql -d salaries -c "\copy employees   FROM 'data/employees.csv'   CSV HEADER"
psql -d salaries -c "\copy departments FROM 'data/departments.csv' CSV HEADER"
psql -d salaries -f sql/01_know_the_register.sql
```

## Author

**Shaquille Mburu**, Data Engineer · Nairobi, Kenya
GitHub: [@ShaqMK](https://github.com/ShaqMK)
