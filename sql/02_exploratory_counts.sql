-- Exploratory counts: overview of dataset scope and data quality issues before deeper analysis


-- total transactions count
SELECT COUNT(*) AS total_transactions
FROM transactions;

-- count of transactions per product
SELECT Product_Name, COUNT(*) AS transaction_count
FROM transactions
GROUP BY Product_Name
ORDER BY transaction_count DESC;

-- count of transactions per payment method
SELECT Payment_Method, COUNT(*) AS transaction_count
FROM transactions
GROUP BY Payment_Method
ORDER BY transaction_count DESC;

-- count of transactions per the status of the transaction
SELECT Transaction_Status, COUNT(*) AS transaction_count
FROM transactions
GROUP BY Transaction_Status
ORDER BY transaction_count DESC;

-- count of rows with missing data or issues
SELECT
    SUM(CASE WHEN Price_Missing = 'Yes' THEN 1 ELSE 0 END) AS missing_price_count,
    SUM(CASE WHEN Quantity_Missing = 'Yes' THEN 1 ELSE 0 END) AS missing_quantity_count,
    SUM(CASE WHEN Transaction_Date_Valid = 'Invalid' THEN 1 ELSE 0 END) AS invalid_date_count,
    SUM(CASE WHEN Transaction_Date_Valid = 'Missing' THEN 1 ELSE 0 END) AS missing_date_count
FROM transactions;