# Findings: summary for the CEO

All figures below come from the queries in [`/sql`](../sql) run against the project dataset. Salaries are monthly gross pay in Kenyan shillings (KES) unless stated otherwise.

## 1. The register at a glance

| Metric | Value |
|---|---|
| Employees | 420 (no duplicate IDs, no missing salaries) |
| Departments | 8 |
| Counties with staff | 11 |
| Hire dates | 4 Jan 2014 to 30 Nov 2025 |
| Gender split | 210 female, 210 male |
| Lowest monthly salary | 41,000 |
| Highest monthly salary | 585,000 |
| Median monthly salary | 166,000 |
| Mean monthly salary | 190,280 |
| Paid above the company mean | 182 employees (43%) |

The mean is about KES 24,000 above the median, so a group of high earners pulls the average up. The median is the fairer "typical salary" for the board.

## 2. Headcount and pay by department

| Department | Headcount | Avg salary | Median salary | Share of monthly payroll |
|---|---:|---:|---:|---:|
| Engineering | 103 | 268,801 | 253,000 | 34.6% |
| Sales | 76 | 173,967 | 153,250 | 16.5% |
| Data | 45 | 211,933 | 204,000 | 11.9% |
| Operations | 60 | 144,583 | 101,000 | 10.9% |
| Finance | 32 | 246,297 | 205,500 | 9.9% |
| Marketing | 38 | 159,171 | 132,250 | 7.6% |
| Customer Support | 46 | 86,120 | 76,500 | 5.0% |
| Human Resources | 20 | 145,300 | 110,500 | 3.6% |

Controlling for headcount, Engineering employs 24.5% of staff and takes 34.6% of the payroll. Operations, Finance and HR have the widest gaps between mean and median, so a few senior salaries dominate those averages.

## 3. The top of the payroll

| Rank | Employee | Department | Job title | Monthly salary |
|---:|---|---|---|---:|
| 1 | Beatrice Auma | Engineering | Senior Software Engineer | 585,000 |
| 2 | Diana Onyango | Finance | Finance Manager | 540,000 |
| 3 | James Jepkosgei | Engineering | Senior Software Engineer | 512,000 |
| 4= | Ruth Gitau | Engineering | Senior Software Engineer | 498,000 |
| 4= | Ann Odhiambo | Engineering | Senior Software Engineer | 498,000 |

Four of the five highest earners are Senior Software Engineers. The tie at 498,000 shows why ranking needs `DENSE_RANK`: `LIMIT 1 OFFSET 3` would return only one of the two people on the fourth highest salary.

## 4. Salary distribution

| Band | Employees |
|---|---:|
| Under 80k | 57 |
| 80k to 150k | 133 |
| 150k to 250k | 119 |
| 250k and above | 111 |

## 5. Salary bill against budget

| Department | Annual salary bill | Annual budget | Bill as % of budget |
|---|---:|---:|---:|
| Sales | 158,658,000 | 70,000,000 | **226.7%** |
| Data | 114,444,000 | 52,000,000 | **220.1%** |
| Engineering | 332,238,000 | 165,000,000 | **201.4%** |
| Finance | 94,578,000 | 48,000,000 | **197.0%** |
| Marketing | 72,582,000 | 40,000,000 | **181.5%** |
| Operations | 104,100,000 | 58,000,000 | **179.5%** |
| Customer Support | 47,538,000 | 30,000,000 | **158.5%** |
| Human Resources | 34,872,000 | 26,000,000 | **134.1%** |

**Answer to the board question:** all eight departments spend more than 60% of their annual budget on salaries. In fact, every department's salary bill on its own is larger than its whole approved budget, which is meant to cover salaries *and* everything else.

## 6. Gender pay by department

Women's average pay is higher than men's in six of eight departments (largest gap: Data, where women average KES 33,575 more). Men's average is higher in Finance (+11,991) and Marketing (+13,658). These are raw averages that do not control for job title or tenure, so they are a starting point for a review, not a conclusion.

## 7. Hiring and coverage

- Hiring has been steady at 30 to 43 people a year since 2015, peaking in 2015 (43 hires). The company has grown from 22 staff hired in 2014 to 420 by the end of 2025.
- Meru is the only county with employees but nobody in the Data team.

## Recommendation

**Reconcile every department's approved budget with its actual payroll before the pay review starts, beginning with Sales and Data.**

The supporting query is *Annual salary bill against budget* (`sql/04_budgets_and_the_board.sql`). It shows salaries alone running at 134% to 227% of approved budgets. A pay review that negotiates raises against these budgets will be working from numbers that are already out of date. Sales and Data are the furthest over, at more than double their budgets, so they should be reconciled first. After that, the review can set raises against a realistic baseline and use the same query each quarter to track the gap.

## Caveats

- Salaries are a snapshot of current gross monthly pay, so the annual bill assumes a full year at today's salaries.
- Budgets are taken as supplied by HR. The size of the gap suggests the budget figures may be out of date or may not cover the full headcount, which should be confirmed with Finance.
- Gender comparisons are unadjusted averages.
