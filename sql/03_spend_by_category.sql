-- Revenue analysis by product, payment method, and transaction status


-- Total spend by payment method
SELECT Payment_Method, SUM(Price) as Total_Spend
FROM transactions
WHERE Price_Missing = 'No'
GROUP BY Payment_Method
ORDER BY Total_Spend DESC, Payment_Method DESC;

-- Total spend by product
SELECT Product_Name, SUM(Price) as Total_Spend
FROM transactions
WHERE Price_Missing = 'No'
GROUP BY Product_Name
ORDER BY Total_Spend DESC, Product_Name DESC;

-- Total spend by transaction status
SELECT Transaction_Status, SUM(Price) as Total_Spend
FROM transactions
WHERE Price_Missing = 'No'
GROUP BY Transaction_Status
ORDER BY Total_Spend DESC, Transaction_Status DESC;

-- Total spend by product and payment method combined
SELECT Product_Name, Payment_Method, SUM(Price) as Total_Spend
FROM transactions
WHERE Price_Missing = 'No'
GROUP BY Product_Name, Payment_Method
ORDER BY Product_Name, Total_Spend DESC;

-- Average spend per transaction, by product
SELECT Product_Name, AVG(Price) as Avg_Spend
FROM transactions
WHERE Price_Missing = 'No'
GROUP BY Product_Name
ORDER BY Avg_Spend DESC;