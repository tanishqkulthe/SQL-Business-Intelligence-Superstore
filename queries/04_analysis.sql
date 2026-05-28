-- ================================================
-- Project  : Superstore Sales Analysis
-- Author   : Tanishq
-- Date     : 2026
-- Step 4   : Data Analysis
-- ================================================

-- A1: Which region generates the most profit?
SELECT 
    region,
    ROUND(SUM(sales)::NUMERIC, 2)  AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2) AS total_profit,
    ROUND(AVG(profit)::NUMERIC, 2) AS avg_profit_per_order
FROM superstore
GROUP BY region
ORDER BY total_profit DESC;

-- A2: Which category is most profitable?
SELECT 
    category,
    ROUND(SUM(sales)::NUMERIC, 2)  AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2) AS total_profit,
    ROUND(AVG(profit)::NUMERIC, 2) AS avg_profit_per_order
FROM superstore
GROUP BY category
ORDER BY total_profit DESC;

-- A3: Which sub-category loses the most money?
SELECT 
    sub_category,
    ROUND(SUM(sales)::NUMERIC, 2)  AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2) AS total_profit,
    COUNT(*) AS total_orders
FROM superstore
GROUP BY sub_category
ORDER BY total_profit ASC;

-- A4: How do discounts destroy profit?
SELECT 
    CASE 
        WHEN discount = 0    THEN '0% no discount'
        WHEN discount <= 0.2 THEN 'up to 20% safe'
        WHEN discount <= 0.4 THEN '21-40% warning'
        ELSE                      'above 40% danger'
    END AS discount_level,
    COUNT(*)                       AS total_orders,
    ROUND(SUM(profit)::NUMERIC, 2) AS total_profit,
    ROUND(AVG(profit)::NUMERIC, 2) AS avg_profit
FROM superstore
GROUP BY discount_level
ORDER BY avg_profit DESC;

-- A5: Which customer segment is most valuable?
SELECT 
    segment,
    ROUND(SUM(sales)::NUMERIC, 2)  AS total_sales,
    ROUND(SUM(profit)::NUMERIC, 2) AS total_profit,
    COUNT(*)                        AS total_orders,
    ROUND(AVG(profit)::NUMERIC, 2) AS avg_profit_per_order
FROM superstore
GROUP BY segment
ORDER BY total_profit DESC;
