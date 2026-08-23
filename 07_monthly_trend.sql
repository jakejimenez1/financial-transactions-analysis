-- Revenue trends over time, viewed two ways: chronological and seasonal

-- Total spend by year and month (chronological trend over time)
SELECT
    strftime('%Y-%m', Transaction_Date) as Year_Month,
    SUM(Price) as Total_Spend
FROM transactions
WHERE
    Transaction_Date_Valid = 'Valid'
    AND Price_Missing = 'No'
GROUP BY Year_Month
ORDER BY Year_Month ASC;

-- Total spend by calendar month only, combined across all years (seasonal pattern)
SELECT
    CASE strftime('%m', Transaction_Date)
        WHEN '01' THEN 'January'
        WHEN '02' THEN 'February'
        WHEN '03' THEN 'March'
        WHEN '04' THEN 'April'
        WHEN '05' THEN 'May'
        WHEN '06' THEN 'June'
        WHEN '07' THEN 'July'
        WHEN '08' THEN 'August'
        WHEN '09' THEN 'September'
        WHEN '10' THEN 'October'
        WHEN '11' THEN 'November'
        WHEN '12' THEN 'December'
    END as Month,
    SUM(Price) as Total_Spend
FROM transactions
WHERE
    Transaction_Date_Valid = 'Valid'
    AND Price_Missing = 'No'
GROUP BY strftime('%m', Transaction_Date)
ORDER BY strftime('%m', Transaction_Date);