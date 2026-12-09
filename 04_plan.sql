-- 04 FESTIVE DEMAND PLAN

-- Category-level festive uplift
WITH festive AS (
    SELECT
        s.category,
        SUM(ws.units_sold * 1.0) AS festive_units
    FROM weekly_sales ws
    JOIN skus s ON ws.sku_id = s.sku_id
    JOIN calendar_weeks c ON ws.week_no = c.week_no
    WHERE c.season = 'Festive'
    GROUP BY s.category
),
regular AS (
    SELECT
        s.category,
        SUM(ws.units_sold * 1.0) AS regular_units
    FROM weekly_sales ws
    JOIN skus s ON ws.sku_id = s.sku_id
    JOIN calendar_weeks c ON ws.week_no = c.week_no
    WHERE c.season = 'Regular'
    GROUP BY s.category
)
SELECT
    f.category,
    ROUND(f.festive_units / 8.0, 2) AS festive_avg_weekly_units,
    ROUND(r.regular_units / 84.0, 2) AS regular_avg_weekly_units,
    ROUND(
        (f.festive_units / 8.0) /
        NULLIF(r.regular_units / 84.0, 0), 4
    ) AS festive_uplift
FROM festive f
JOIN regular r ON f.category = r.category
ORDER BY f.category;

-- SKU-level festive demand plan
WITH festive_sku AS (
    SELECT
        s.sku_id,
        s.sku_name,
        s.category,
        SUM(ws.units_sold) / 8.0 AS festive_avg
    FROM weekly_sales ws
    JOIN skus s ON ws.sku_id = s.sku_id
    JOIN calendar_weeks c ON ws.week_no = c.week_no
    WHERE c.season = 'Festive'
    GROUP BY s.sku_id, s.sku_name, s.category
),
regular_sku AS (
    SELECT
        s.sku_id,
        SUM(ws.units_sold) / 84.0 AS regular_avg
    FROM weekly_sales ws
    JOIN skus s ON ws.sku_id = s.sku_id
    JOIN calendar_weeks c ON ws.week_no = c.week_no
    WHERE c.season = 'Regular'
    GROUP BY s.sku_id
)
SELECT
    f.sku_id,
    f.sku_name,
    f.category,
    ROUND(f.festive_avg, 2) AS planned_weekly_units,
    ROUND(f.festive_avg / NULLIF(r.regular_avg, 0), 4) AS festive_uplift
FROM festive_sku f
JOIN regular_sku r ON f.sku_id = r.sku_id
ORDER BY planned_weekly_units DESC;