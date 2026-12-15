# Retail KPI Query Collection
A local beginner SQLite project using fictional retail data.

## Prerequisites and execution
Python 3.9+ with standard-library sqlite3; no packages, passwords or network needed.
Open a terminal in this folder and run `python run_queries.py` (or `python3 run_queries.py`). The script rebuilds outputs/retail.sqlite and regenerates CSV reports and outputs/report.md. Open the Markdown report to view results.

## Inputs and grain
- schema.sql: categories (one row per category, category_id primary key), products (one row per product, product_id primary key, category_id foreign key), sales (one row per single-product sale, sale_id primary key, product_id foreign key). A sale is not necessarily a complete customer basket. Prices are integer rupees; sale price is recorded independently of catalog price. Region may be NULL. Dates are ISO text.
- queries.sql: numbered analytical reports, in execution order.
- run_queries.py: database creation, integrity tests, CSV exports and reconciliation.

## Stages and evidence
1. Schema and integrity: outputs/stage1_integrity.txt; deliberate invalid foreign key and negative price rejected.
2. Basic reports: report_01.csv and report_02.csv; explicit January date range and deterministic tie-breaking by sale ID.
3. Metrics: report_03.csv and report_04.csv; missing region shown as Unknown.
4. Joins: report_05.csv and report_06.csv; LEFT JOIN retains unsold products and categories.
5. Testing: report_07.csv and report.md; HAVING example, manual checks and reconciliation. report_08.csv is the optional monthly extension.

## Limitations
Small fictional dataset covering one month only; no customer IDs, returns, tax, discounts, inventory or multi-item basket identifiers. Revenue is gross quantity times recorded unit price. Unknown is a display label for NULL regions; no actual region is named Unknown in this dataset. SQLite date functions and substr syntax may differ in other engines. The runner splits SQL on semicolons and is intended only for these supplied queries. Reports 2–8 use the entire dataset.
