-- 05 HOLDBACK VALIDATION

WITH category_weekly AS (
    SELECT
        s.category,
        c.season,
        SUM(ws.units_sold) * 1.0 AS weekly_units
    FROM weekly_sales ws
    JOIN skus s ON ws.sku_id = s.sku_id
    JOIN calendar_weeks c ON ws.week_no = c.week_no
    GROUP BY s.category, c.week_no, c.season
),
season_average AS (
    SELECT
        category,
        season,
        AVG(weekly_units) AS avg_weekly_units
    FROM category_weekly
    GROUP BY category, season
)
SELECT
    f.category,
    ROUND(f.avg_weekly_units, 2) AS festive_avg,
    ROUND(r.avg_weekly_units, 2) AS regular_avg,
    ROUND(f.avg_weekly_units - r.avg_weekly_units, 2) AS avg_gap
FROM season_average f
JOIN season_average r
    ON f.category = r.category
WHERE f.season = 'Festive'
  AND r.season = 'Regular'
ORDER BY f.category;