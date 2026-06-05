# Sales Analysis Project — SQL

Exploring revenue patterns, top products, and regional performance using SQL.

**Dataset:** Superstore retail sales data (2015–2018) — 9,994 transactions across the United States  
**Tool:** SQL (SQLite / compatible with PostgreSQL and MySQL)  
**Author:** Mina Taavoni | [LinkedIn](https://linkedin.com/in/mina-taavoni)

---

## Project Overview

This project answers five business questions using SQL aggregations on a unified sales dataset.

| # | Business Question | SQL Technique |
|---|---|---|
| 1 | Which regions generate the most revenue? | GROUP BY, SUM, ORDER BY |
| 2 | Which product categories are most profitable? | GROUP BY, SUM, ORDER BY |
| 3 | What are the top 10 products by sales? | GROUP BY, SUM, LIMIT |
| 4 | What is the average order value by category? | GROUP BY, AVG |
| 5 | Which regions are most profitable? | GROUP BY, SUM, ORDER BY |

---

## Dataset Columns Used

| Column | Type | Used For |
|---|---|---|
| Region | TEXT | Sales and profit by region |
| Category | TEXT | Profit and average sales by category |
| Product Name | TEXT | Top 10 products ranking |
| Sales | NUMERIC | SUM and AVG aggregations |
| Profit | NUMERIC | Profitability analysis |

---

## Key Findings

**Regional Sales**
- West leads all regions with $725,457 in total sales
- West + East together account for ~85% of total revenue
- Central and South represent clear growth opportunities

**Category Profitability**
- Technology has the highest profit at $145,454
- Furniture shows the weakest margin ($18,451) despite significant sales volume — worth a deeper cost analysis
- Office Supplies delivers consistent, high-volume margins

**Top Products**
- Canon imageCLASS leads with $61,599 in total sales
- Technology products dominate 7 of the top 10 spots

**Average Order Value**
- Technology orders average $452 — nearly 4x larger than Office Supplies ($119)

---

## How to Run

1. Import `Sales_Analysis_project.xlsx` into your SQL environment as a table named `Sales_Analysis_project2`
2. Run the queries in `sales_analysis.sql` in order
3. Each query includes a comment with the expected result and insight

---

## What's Next

- Add time-series analysis to explore monthly and quarterly sales trends
- Analyze the relationship between discounts and profitability
- Connect findings to a Tableau dashboard for visual reporting
