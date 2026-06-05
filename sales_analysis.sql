-- ============================================================
-- Sales Analysis Project
-- Author: Mina Taavoni
-- Dataset: Superstore Sales Data (2015-2018)
-- Description: Exploring revenue patterns, top products,
--              and regional performance using SQL
-- ============================================================


-- Query 1: Total Sales by Region
-- Goal: Identify which regions generate the most revenue

SELECT
    Region,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM Sales_Analysis_project2
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Result: West leads with $725,457 | East $678,781 | Central $501,240 | South $391,722
-- Insight: West + East together account for ~85% of total revenue


-- ============================================================

-- Query 2: Total Profit by Category
-- Goal: Understand which product categories are most profitable

SELECT
    Category,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM Sales_Analysis_project2
GROUP BY Category
ORDER BY Total_Profit DESC;

-- Result: Technology $145,454 | Office Supplies $122,490 | Furniture $18,451
-- Insight: Furniture has low profit despite decent sales volume — a cost issue worth investigating


-- ============================================================

-- Query 3: Top 10 Products by Total Sales
-- Goal: Identify the highest-revenue individual products

SELECT
    "Product Name",
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM Sales_Analysis_project2
GROUP BY "Product Name"
ORDER BY Total_Sales DESC
LIMIT 10;

-- Result: Canon imageCLASS leads at $61,599
-- Insight: Technology products dominate the top 10 list


-- ============================================================

-- Query 4: Average Order Value by Category
-- Goal: Compare typical transaction size across categories

SELECT
    Category,
    ROUND(AVG(Sales), 2) AS Average_Sales
FROM Sales_Analysis_project2
GROUP BY Category
ORDER BY Average_Sales DESC;

-- Result: Technology $452 avg | Furniture $348 avg | Office Supplies $119 avg
-- Insight: Technology orders are nearly 4x larger than Office Supplies on average


-- ============================================================

-- Query 5: Total Profit by Region
-- Goal: See which regions are most profitable, not just highest in sales

SELECT
    Region,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM Sales_Analysis_project2
GROUP BY Region
ORDER BY Total_Profit DESC;

-- Result: West $108,418 | East $91,523 | South $46,748 | Central $39,706
-- Insight: Profit ranking matches sales ranking — West and East are both top revenue and profit regions
