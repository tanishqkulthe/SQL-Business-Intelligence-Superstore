-- ================================================
-- Project  : Superstore Sales Analysis
-- Author   : Tanishq
-- Date     : 2026
-- Step 1   : Create the raw table
-- ================================================

CREATE TABLE superstore (
    ship_mode       VARCHAR(50),
    segment         VARCHAR(50),
    country         VARCHAR(50),
    city            VARCHAR(50),
    state           VARCHAR(50),
    postal_code     VARCHAR(20),
    region          VARCHAR(20),
    category        VARCHAR(50),
    sub_category    VARCHAR(50),
    sales           DECIMAL(10,2),
    quantity        INTEGER,
    discount        DECIMAL(5,2),
    profit          DECIMAL(10,2)
);
