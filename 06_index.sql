-- 06 INDEX PERFORMANCE CHECK

-- Check query plan before creating index
EXPLAIN QUERY PLAN
SELECT *
FROM weekly_sales
WHERE sku_id = 19;

-- Create index
CREATE INDEX IF NOT EXISTS idx_weekly_sales_sku
ON weekly_sales(sku_id);

-- Check query plan after creating index
EXPLAIN QUERY PLAN
SELECT *
FROM weekly_sales
WHERE sku_id = 19;