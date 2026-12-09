# Project brief

**Project:** Kenya Employee Salary Analysis
**Domain:** Finance / People analytics
**Source:** [DSEAfrica Data Lab](https://www.dataeast.africa/projects/kenya-employee-salaries)
**My role:** People Analyst, Savanna Tech Group 

## Scenario

Savanna Tech Group is a Nairobi technology company with 420 staff across eight departments and offices in five counties. The CEO has a board meeting in a week and needs clear answers from the payroll extract. HR has supplied two files: the employee register and a small departments table with each department's head, office and annual budget.

## Business problem

Pay is set by instinct, and department heads argue from anecdotes. The company needs a clear, repeatable set of queries that show where salary money goes, which departments are outliers and where the top earners sit, so that the next pay review rests on numbers rather than negotiation.

## Objectives

1. Filter, sort and aggregate a payroll table with SQL.
2. Find the top earners with `ORDER BY`, `OFFSET` and window functions, and explain why "second highest" has more than one correct approach.
3. Compare individuals with group averages using subqueries and common table expressions.
4. Join the register to the departments table to compare salary bills with budgets.
5. Write CTEs that make a multi-step analysis readable, and explain why they beat nested subqueries.

## Milestones and business questions

### 1. Know the register
Load both files, confirm the headcount, departments and counties, and check the salary column for anything odd before trusting it.
- How many employees are there, and how many per department?
- What are the lowest, highest and median monthly salaries?

### 2. The top of the payroll
Find the highest earners overall and within each department. Two people on the same salary share a rank.
- Who is the second highest paid employee, and what happens to the query if two people share the top salary?
- Who are the top three earners in each department?

### 3. Above and below the line
Compare each person with the company average and with their own department's average, once with a subquery and once with a CTE.
- How many employees earn more than the company average?
- Which employees earn more than their department's average, and by how much?

### 4. Budgets and the board
Join the register to the departments table, turn monthly salaries into an annual bill and compare it with each department's budget.
- Which departments spend more than 60% of their annual budget on salaries?
- What one change would you recommend, and which query supports it?

## Data dictionary

### `employees`: 420 rows

| Column | Type | Description | Example |
|---|---|---|---|
| `employee_id` | integer | Unique employee number | 1001 |
| `full_name` | text | Employee's full name | Mercy Wanjiru |
| `gender` | text | Female or Male | Female |
| `department` | text | One of eight departments; joins to `departments.department` | Engineering |
| `job_title` | text | Current job title | Data Analyst |
| `county` | text | County where the employee is based | Nairobi |
| `hire_date` | date | Date the employee joined | 2019-03-11 |
| `salary_kes` | integer | Gross **monthly** salary in Kenyan shillings | 145000 |
| `age` | integer | Age in years | 31 |
| `performance_rating` | integer | Last appraisal score, 1 (lowest) to 5 (highest) | 4 |

### `departments`: 8 rows

| Column | Type | Description | Example |
|---|---|---|---|
| `department` | text | Department name; matches `employees.department` | Finance |
| `head_of_department` | text | Name of the department head | Ruth Kamau |
| `annual_budget_kes` | integer | Approved **annual** budget in shillings, salaries included | 48000000 |
| `office` | text | County of the department's main office | Nairobi |
| `founded_year` | integer | Year the department was created | 2014 |

### Relationship

```
departments (1) ──────< (many) employees
        department = department
```

Note the units: salaries are **monthly**, budgets are **annual**. Any comparison multiplies salaries by 12 first.
