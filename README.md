# Bank Customer Churn Analysis (SQL + Power BI)

## Objective
Analyze why customers leave a bank and identify which customer segments carry the highest churn risk.

## Dataset
Kaggle – *Bank Customer Churn* (10,000 customers, 18 columns: geography, gender, age, balance, number of products, complaints, satisfaction score, etc.).

## Tools
- **PostgreSQL / pgAdmin** – data import, cleaning checks, analysis queries
- **Power BI** – interactive dashboard (DAX measures, calculated column, slicer)

## SQL Techniques Used
`GROUP BY`, aggregate functions, `CASE WHEN` (age groups), conditional aggregation with `SUM(CASE WHEN ...)`, CTE (`WITH`), `ROUND`, `ORDER BY`.

## Key Findings
| # | Finding |
|---|---------|
| 1 | Overall churn rate is **20.38%** (2,038 of 10,000 customers). |
| 2 | **Germany** has a churn rate of **32.44%**, about double Spain (16.67%) and France (16.17%), even though German customers have the highest average balance. |
| 3 | Churn rises sharply with age: roughly **44.65% for customers over 50**, versus 7.56% for customers under 30. |
| 4 | Customers with **3 products ** churn at **82.71%** and wıth **4 products** at **100%** .This is a small but very high-risk group. |
| 5 | Female customers churn more (**25.07%**) than male customers (**16.46%**). |

## Recommendations
- Investigate the German market (pricing, service quality, competition).
- Build a retention program for customers aged 50+.
- Review why customers holding 3+ products leave. Cross-selling may be creating dissatisfaction.

## Files
- `create_table.sql` – table definition
- `bank_churn_analysis.sql` – analysis queries
- `bank_churn_dashboard.pbix` – Power BI dashboard
- `dashboard.png` – dashboard screenshot

![Dashboard](dashboard.png)
