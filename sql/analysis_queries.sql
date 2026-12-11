CREATE DATABASE ecommerce;
USE ecommerce;

SHOW DATABASES;

SELECT * FROM cleaned_data
LIMIT 10;

-- total revenue
SELECT SUM(Revenue) AS Total_Revenue
FROM cleaned_data;

-- Top 10 products
SELECT
    Description,
    SUM(Revenue) AS Total_Revenue
FROM cleaned_data
GROUP BY Description
ORDER BY Total_Revenue DESC
LIMIT 10;

-- Revenue by country
SELECT
    Country,
    SUM(Revenue) AS Total_Revenue
FROM cleaned_data
GROUP BY Country
ORDER BY Total_Revenue DESC;

-- number of unique customers
SELECT
    COUNT(DISTINCT CustomerID) AS Total_Customers
FROM cleaned_data
WHERE CustomerID IS NOT NULL;

-- top 10 customers
SELECT
    CustomerID,
    SUM(Revenue) AS Total_Revenue
FROM cleaned_data
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY Total_Revenue DESC
LIMIT 10;

-- monthly revenue
SELECT
    Year,
    Month,
    SUM(Revenue) AS Monthly_Revenue
FROM cleaned_data
GROUP BY Year, Month
ORDER BY Year, Month;

-- average order value
SELECT
    AVG(Order_Total) AS Average_Order_Value
FROM (
    SELECT
        InvoiceNo,
        SUM(Revenue) AS Order_Total
    FROM cleaned_data
    GROUP BY InvoiceNo
) AS orders;

-- repeated customers
SELECT
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM cleaned_data
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
HAVING COUNT(DISTINCT InvoiceNo) > 1
ORDER BY Total_Orders DESC;

from sqlalchemy import create_engine
import pandas as pd

engine = create_engine(
    "mysql+pymysql://username:password@localhost/ecommerce"
)

-- database into pandas
data = pd.read_sql(
    "SELECT * FROM sales",
    engine
)

print(data.head())

-- DataFrames to MySQL using Pandas:
sales_df.to_sql(
    name="sales",
    con=engine,
    if_exists="replace",
    index=False
)