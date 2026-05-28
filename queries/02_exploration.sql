-- ================================================
-- Project  : Superstore Sales Analysis
-- Author   : Tanishq
-- Date     : 2026
-- Step 2   : Explore the data
-- ================================================

-- Q1: See first 5 rows to understand the data
SELECT * FROM superstore LIMIT 5;

-- Q2: Count total number of rows
SELECT COUNT(*) AS total_rows FROM superstore;

-- Q3: See all unique regions
SELECT DISTINCT region FROM superstore;

-- Q4: See all unique categories
SELECT DISTINCT category FROM superstore;

-- Q5: See all unique segments
SELECT DISTINCT segment FROM superstore;

-- Q6: Check the range of sales numbers
SELECT 
    MIN(sales) AS lowest_sale,
    MAX(sales) AS highest_sale,
    ROUND(AVG(sales)::NUMERIC, 2) AS average_sale
FROM superstore;

-- Q7: Check the range of profit numbers
SELECT 
    MIN(profit) AS lowest_profit,
    MAX(profit) AS highest_profit,
    ROUND(AVG(profit)::NUMERIC, 2) AS average_profit
FROM superstore;

-- Q8: Count orders by region
SELECT region, COUNT(*) AS total_orders
FROM superstore
GROUP BY region
ORDER BY total_orders DESC;

-- Q9: Count orders by category
SELECT category, COUNT(*) AS total_orders
FROM superstore
GROUP BY category
ORDER BY total_orders DESC;

-- Q10: Count orders by segment
SELECT segment, COUNT(*) AS total_orders
FROM superstore
GROUP BY segment
ORDER BY total_orders DESC;