-- Calculates a running (cumulative) total of spend over time


-- Overall running total (includes all valid-price transactions, 
-- regardless of whether Customer_ID is known)
WITH daily_totals AS (
    SELECT
        Transaction_Date,
        SUM(Price) AS Daily_Spend
    FROM transactions
    WHERE Price_Missing = 'No'
        AND Transaction_Date_Valid = 'Valid'
    GROUP BY Transaction_Date
)
SELECT
    Transaction_Date,
    Daily_Spend,
    SUM(Daily_Spend) OVER (
        ORDER BY Transaction_Date
    ) AS Running_Total
FROM daily_totals
ORDER BY Transaction_Date;


-- Per-customer running total (excludes rows with missing Customer_ID,
-- since this analysis is specifically customer-level)
SELECT
    Customer_ID,
    Transaction_Date,
    Price,
    SUM(Price) OVER (
        PARTITION BY Customer_ID
        ORDER BY Transaction_Date
    ) AS Customer_Running_Total
FROM transactions
WHERE Price_Missing = 'No'
    AND Transaction_Date_Valid = 'Valid'
    AND Customer_ID LIKE  'C%'
ORDER BY Customer_ID, Transaction_Date;