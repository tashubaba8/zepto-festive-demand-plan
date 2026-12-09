import sqlite3

conn = sqlite3.connect("zepto_festive.db")

print("ZEPTO FESTIVE DEMAND CROSS-CHECK")
print("--------------------------------")

# Check database row counts
checks = [
    ("SKUs", "SELECT COUNT(*) FROM skus"),
    ("Calendar weeks", "SELECT COUNT(*) FROM calendar_weeks"),
    ("Weekly sales rows", "SELECT COUNT(*) FROM weekly_sales"),
    ("Committed orders", "SELECT COUNT(*) FROM committed_orders")
]

for label, query in checks:
    print(label + ":", conn.execute(query).fetchone()[0])

# Check stockout incidence by season
print("\nSTOCKOUT INCIDENCE")

query = """
SELECT
    c.season,
    COUNT(*) AS total_rows,
    SUM(CASE WHEN ws.stockout_days > 0 THEN 1 ELSE 0 END) AS affected_rows,
    ROUND(
        100.0 * SUM(CASE WHEN ws.stockout_days > 0 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS incidence_pct
FROM weekly_sales ws
JOIN calendar_weeks c ON ws.week_no = c.week_no
GROUP BY c.season
ORDER BY c.season
"""

for row in conn.execute(query):
    print(row)

# Check festive units by category
print("\nFESTIVE CATEGORY UNITS")

query = """
SELECT
    s.category,
    SUM(ws.units_sold) AS festive_units
FROM weekly_sales ws
JOIN skus s ON ws.sku_id = s.sku_id
JOIN calendar_weeks c ON ws.week_no = c.week_no
WHERE c.season = 'Festive'
GROUP BY s.category
ORDER BY s.category
"""

for row in conn.execute(query):
    print(row)

conn.close()
print("\nCross-check completed.")