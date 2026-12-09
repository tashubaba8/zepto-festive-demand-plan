# Zepto Festive Demand Planning

## Project Overview
This project analyses simulated festive demand data to support inventory planning and stock-up decisions for Zepto.

The project uses SQL, Python, SQLite and Google Sheets to identify demand patterns, calculate category-level uplifts, estimate stock coverage and recommend additional inventory.

## Tools Used
- Python
- SQLite
- SQL
- Google Sheets
- GitHub

## Project Structure
- `generate_data.py` — Generates the simulated dataset.
- `zepto_festive.db` — SQLite database.
- `verify.sql` — Database verification.
- `01_foundations.sql` — SQL fundamentals.
- `02_aggregation_joins.sql` — Aggregations and joins.
- `03_ranking_windows.sql` — Ranking and window functions.
- `04_plan.sql` — Demand planning.
- `05_holdback.sql` — Holdback analysis.
- `06_index.sql` — Index and query plan analysis.
- `cross_check.py` — Python validation.
- `sku_plan.csv` — SKU-level demand plan.
- `focus_weeks.csv` — Focus-week data.
- `committed_orders.csv` — Committed order data.
- `Zepto_Festive_Demand_analysis.xlsx` — Spreadsheet analysis.
- `docs/decision_memo.md` — Decision memo.
- `ai_log.md` — AI usage documentation.

## Key Findings
- Highest category uplift: Pooja & Decor (3.0651×).
- Lowest category uplift: Snacks & Beverages (1.4270×).
- Recommended additional stock-up: approximately 2,119 units across 8 priority SKUs.
- SKU 19 has approximately 26% cover probability.

## Methodology
1. Generate deterministic simulated data.
2. Analyse demand using SQL.
3. Identify priority SKUs.
4. Validate calculations using Python.
5. Estimate cover probability and stock-up quantities in Google Sheets.
6. Prepare inventory recommendations.

## Important Note
This is an educational project based on simulated data. It does not represent actual Zepto operational data.

## Author
Created as a data analytics learning project.