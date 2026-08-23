-- Tracks each customer's spend change transaction-to-transaction using LAG()

SELECT 
    Customer_ID,
    Transaction_Date,
    Price,
    LAG(Price) OVER(
        PARTITION BY Customer_ID
        ORDER BY Transaction_Date
    ) AS Previous_Price,
    Price - LAG(Price) OVER(
        PARTITION BY Customer_ID
        ORDER BY Transaction_Date
    ) AS Price_Change
FROM transactions
WHERE 
    Price_Missing = 'No'
    AND Transaction_Date_Valid = 'Valid'
    AND Customer_ID LIKE 'C%'
ORDER BY Customer_ID, Transaction_Date;