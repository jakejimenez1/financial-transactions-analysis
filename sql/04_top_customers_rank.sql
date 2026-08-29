-- Ranks top 5 customers by total spend within each product category

WITH customers_ranked AS(   
    SELECT
        ROUND(SUM(Price),2) as Total_Spend,
        Product_Name,
        Customer_ID,
        RANK() OVER(
            PARTITION BY Product_Name
            ORDER BY SUM(Price) DESC
        ) AS customer_spending_rank
    FROM transactions
    WHERE Price_Missing = 'No' AND Customer_ID LIKE 'C%'
    GROUP BY Product_Name, Customer_ID
) 

SELECT Customer_ID, Product_Name, customer_spending_rank, Total_Spend
FROM customers_ranked
WHERE customer_spending_rank <= 5;


