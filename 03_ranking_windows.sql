-- 03 RANKING AND WINDOW FUNCTIONS

-- (a) Rank SKUs by total units sold
WITH sku_totals AS (
    SELECT
        s.sku_id,
        s.sku_name,
        s.category,
        SUM(ws.units_sold) AS total_units
    FROM skus AS s
    JOIN weekly_sales AS ws
        ON s.sku_id = ws.sku_id
    GROUP BY s.sku_id, s.sku_name, s.category
)
SELECT
    sku_id,
    sku_name,
    category,
    total_units,
    RANK() OVER (ORDER BY total_units DESC) AS sales_rank
FROM sku_totals
ORDER BY sales_rank;

-- (b) Running total of weekly sales value
WITH weekly_values AS (
    SELECT
        ws.week_no,
        SUM(ws.units_sold * s.unit_price_inr) AS weekly_sales_value
    FROM weekly_sales AS ws
    JOIN skus AS s
        ON ws.sku_id = s.sku_id
    GROUP BY ws.week_no
)
SELECT
    week_no,
    weekly_sales_value,
    SUM(weekly_sales_value) OVER (
        ORDER BY week_no
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_sales_value
FROM weekly_values
ORDER BY week_no;

-- (c) Top 2 SKUs in each category
WITH sku_totals AS (
    SELECT
        s.category,
        s.sku_id,
        s.sku_name,
        SUM(ws.units_sold) AS total_units
    FROM skus AS s
    JOIN weekly_sales AS ws
        ON s.sku_id = ws.sku_id
    GROUP BY s.category, s.sku_id, s.sku_name
),
ranked_skus AS (
    SELECT
        category,
        sku_id,
        sku_name,
        total_units,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY total_units DESC, sku_id
        ) AS category_rank
    FROM sku_totals
)
SELECT *
FROM ranked_skus
WHERE category_rank <= 2
ORDER BY category, category_rank;