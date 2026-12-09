-- DATABASE VERIFICATION RESULTS
-- SKUs: 21
-- Calendar weeks: 92
-- Weekly sales: 1760
-- Committed orders: 20
-- Festive weeks: 8
-- Regular weeks: 84

-- 1. Count SKUs
SELECT COUNT(*) AS total_skus
FROM skus;

-- 2. Count calendar weeks
SELECT COUNT(*) AS total_calendar_weeks
FROM calendar_weeks;

-- 3. Count weekly sales
SELECT COUNT(*) AS total_sales_rows
FROM weekly_sales;

-- 4. Count committed orders
SELECT COUNT(*) AS total_committed_orders
FROM committed_orders;

-- 5. Count weeks by season
SELECT season, COUNT(*) AS total_weeks
FROM calendar_weeks
GROUP BY season
ORDER BY season;