-- Creates the transactions table for the cleaned financial transactions dataset
CREATE TABLE transactions (
    Transaction_ID TEXT,
    Transaction_Date TEXT,
    Transaction_Date_Valid TEXT,
    Customer_ID TEXT,
    Product_Name TEXT,
    Quantity INTEGER,
    Quantity_Missing TEXT,
    Price REAL,
    Price_Missing TEXT,
    Payment_Method TEXT,
    Transaction_Status TEXT
);

-- To import cleaned CSV data into this table (run in sqlite3 CLI):
-- .mode csv
-- .import --skip 1 financial_transactions.csv transactions(skip headers)
