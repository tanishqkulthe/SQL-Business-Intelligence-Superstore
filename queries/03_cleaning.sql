-- ================================================
-- Project  : Superstore Sales Analysis
-- Author   : Tanishq
-- Date     : 2026
-- Step 3   : Data Cleaning
-- ================================================

-- C1: Check for NULL values in every column
SELECT 
    COUNT(*) - COUNT(ship_mode)    AS ship_mode_nulls,
    COUNT(*) - COUNT(segment)      AS segment_nulls,
    COUNT(*) - COUNT(country)      AS country_nulls,
    COUNT(*) - COUNT(city)         AS city_nulls,
    COUNT(*) - COUNT(state)        AS state_nulls,
    COUNT(*) - COUNT(postal_code)  AS postal_code_nulls,
    COUNT(*) - COUNT(region)       AS region_nulls,
    COUNT(*) - COUNT(category)     AS category_nulls,
    COUNT(*) - COUNT(sub_category) AS sub_category_nulls,
    COUNT(*) - COUNT(sales)        AS sales_nulls,
    COUNT(*) - COUNT(quantity)     AS quantity_nulls,
    COUNT(*) - COUNT(discount)     AS discount_nulls,
    COUNT(*) - COUNT(profit)       AS profit_nulls
FROM superstore;

-- C2: Check for duplicate rows
SELECT 
    ship_mode, segment, city, state, 
    category, sub_category, sales, profit,
    COUNT(*) AS occurrences
FROM superstore
GROUP BY ship_mode, segment, city, state, 
         category, sub_category, sales, profit
HAVING COUNT(*) > 1
ORDER BY occurrences DESC
LIMIT 10;

-- C3: Check for negative sales (impossible)
SELECT COUNT(*) AS negative_sales
FROM superstore
WHERE sales < 0;

-- C4: Check for zero sales
SELECT COUNT(*) AS zero_sales
FROM superstore
WHERE sales = 0;

-- C5: Check for discounts over 100% (impossible)
SELECT COUNT(*) AS invalid_discounts
FROM superstore
WHERE discount > 1;

-- C6: Check for negative quantity (impossible)
SELECT COUNT(*) AS negative_quantity
FROM superstore
WHERE quantity < 0;

-- C7: Check for suspicious discounts at exactly 0 vs high discounts
SELECT 
    discount,
    COUNT(*) AS total_orders,
    ROUND(AVG(profit)::NUMERIC, 2) AS avg_profit
FROM superstore
GROUP BY discount
ORDER BY discount;