# Financial Transactions: Data Cleaning & Analysis

An end-to-end data analytics project that takes a messy, synthetic financial transactions dataset through a full cleaning, analysis, and visualization pipeline: Excel → SQL → Power BI.

## Project Overview

This project simulates a real-world analyst workflow: starting with a deliberately "dirty" transactional dataset, cleaning and standardizing it in Excel, running deeper analysis in SQL (with a focus on window functions), and visualizing key findings in Power BI.

**Dataset:** Synthetic financial transaction records for a dummy company, containing intentional data quality issues — missing values, invalid dates, inconsistent categorical entries, malformed IDs, negative prices, and outlier quantities.

## Tools Used

- Excel — data cleaning, standardization, pivot tables
- SQL (SQLite) — window functions, aggregation, trend analysis
- Power BI — visualization of SQL query results

## Project Structure

```
financial_transactions/
├── excel/
│   └── financial_transactions_workbook.xlsx (Raw, Working, Clean_Final, Lookup_Tables, pivot tables)
├── sql/
│   ├── 01_schema.sql
│   ├── 02_exploratory_counts.sql
│   ├── 03_spend_by_category.sql
│   ├── 04_top_customers_rank.sql
│   ├── 05_running_total_spend.sql
│   ├── 06_customer_spend_changes.sql
│   ├── 07_monthly_trend.sql
│   └── financial_transactions.csv (cleaned data, exported from Excel)
├── visualizations/
│   ├── dashboard_screenshot.png
│   ├── financial_transactions_dashboard.pbix
│   ├── monthly_seasonal.csv
│   ├── monthly_trend.csv
│   ├── spend_by_product.csv
│   └── top_customers_by_product.csv
├── .gitignore
└── README.md
```

Note: financial_transactions.db is generated locally by running 01_schema.sql and importing the CSV — it is not tracked in this repository (see .gitignore).

## 1. Excel Cleaning Process

Using a Raw_Data → Working → Clean_Final sheet structure (with a separate Lookup_Tables tab), the following issues were identified and addressed:

- Missing values — Price, Quantity, Customer_ID, and Transaction_Date left blank (not zero-filled or guessed) to avoid distorting downstream aggregations; flag columns (Price_Missing, Quantity_Missing) added so missing data can be tracked without corrupting numeric fields
- Invalid dates (e.g., 2023-13-01, 2025-02-30) — validated using explicit day/month/leap-year logic, since Excel's DATE/DATEVALUE functions silently roll invalid dates forward instead of flagging them; marked Invalid in a Transaction_Date_Valid column
- Malformed/missing Transaction_IDs — flagged as MISSING_ID or INVALID_ID rather than guessed/reconstructed, preserving traceability
- Inconsistent categorical values (e.g., complete vs. Completed, creditcard vs. Credit Card) — standardized using XLOOKUP-based reference tables rather than nested IF statements, allowing new inconsistent variants to be added without rewriting formulas
- Negative prices — corrected via ABS(), treated as data entry errors based on the dataset's documentation
- Inconsistent Customer_ID formatting (e.g., C847 vs. C2205) — standardized to a consistent 4-digit format
- Truncated product names (e.g., c, co, cof, coffee) — resolved using prefix-matching logic against the known product list, rather than manually enumerating every truncation variant

Four pivot tables were built in Excel to sanity-check the cleaned data before moving to SQL: revenue by product and payment method, top customers by spend, transaction status by payment method, and top transaction dates by spend.

## 2. SQL Analysis

All queries run against a SQLite database built from the cleaned CSV. Full queries are in /sql.

Highlights:

- Window functions — RANK() OVER (PARTITION BY ...) to find the top 5 customers per product category; LAG() to track period-over-period spend changes per customer; SUM() OVER (ORDER BY ...) for running revenue totals
- CTEs used to pre-aggregate data before ranking/filtering, avoiding invalid references to window function aliases within the same query level
- Data quality-aware queries — all revenue calculations explicitly filter out missing/invalid rows (Price_Missing = 'No', Transaction_Date_Valid = 'Valid') rather than relying on SQL's default NULL-handling

## 3. Visualization (Power BI)

A focused, four-chart Power BI page visualizes the core SQL findings — intentionally scoped as a lightweight companion to the cleaning/SQL work, not a full multi-page dashboard:

- Revenue per Product — total revenue by product category
- Top Customers by Product Revenue — top spenders within each product category
- Revenue per Year — year-over-year revenue trend (2025 flagged as partial/incomplete)
- Revenue per Month — seasonal spending pattern across all years combined

![Dashboard Screenshot](visualizations/dashboard_screenshot.png)

## Key Findings

- Revenue is fairly evenly distributed across all 5 product categories (roughly $6.9M–$7.1M each)
- The top customer per product spends noticeably more than the next-highest, particularly for Laptop and Headphones
- Revenue has remained relatively stable year-over-year (2020–2024), with no major upward or downward trend
- January shows the highest seasonal revenue, with a dip through mid-year before recovering toward December

## How to Reproduce

1. Open sql/01_schema.sql in a SQLite database to create the table structure
2. Import sql/financial_transactions.csv into the transactions table
3. Run any of the numbered query files in /sql to reproduce the analysis
4. Open visualizations/financial_transactions_dashboard.pbix in Power BI to view the interactive dashboard