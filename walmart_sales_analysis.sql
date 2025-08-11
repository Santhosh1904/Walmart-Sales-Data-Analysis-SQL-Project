-- Walmart Sales Data Analysis Project
-- Author: Santhosh
-- Description: SQL project to analyze Walmart sales trends, profitability, and performance across products, customers, and locations.

-- Create Database
CREATE DATABASE walmart;
USE walmart;


-- Create Table
CREATE TABLE IF NOT EXISTS walmart_sales (
    Order_ID VARCHAR(20),
    Order_Date DATE,
    Ship_Date DATE,
    Ship_Mode VARCHAR(50),
    Customer_ID VARCHAR(20),
    Customer_Name VARCHAR(100),
    Segment VARCHAR(50),
    Country VARCHAR(50),
    City VARCHAR(50),
    State VARCHAR(50),
    Postal_Code VARCHAR(20),
    Region VARCHAR(50),
    Product_ID VARCHAR(50),
    Product_Name VARCHAR(255),
    Category VARCHAR(50),
    Sub_Category VARCHAR(50),
    Sales DECIMAL(10,2),
    Quantity INT,
    Discount DECIMAL(5,2),
    Profit DECIMAL(10,2)
);


-- Load Data from CSV
-- Change the path based on your system before running
LOAD DATA INFILE '/path/to/walmart_sales.csv'
INTO TABLE walmart_sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


-- Yearly Sales Trend
SELECT YEAR(Order_Date) AS Year,
       ROUND(SUM(Sales), 2) AS Total_Sales
FROM walmart_sales
GROUP BY Year
ORDER BY Year;
-- Insight: Tracks sales performance across different years.


--  Monthly Seasonality
SELECT MONTHNAME(Order_Date) AS Month,
       ROUND(SUM(Sales), 2) AS Total_Sales
FROM walmart_sales
GROUP BY MONTH(Order_Date), Month
ORDER BY MONTH(Order_Date);
-- Insight: Reveals high-demand months for better inventory planning.


--  Top 10 Products by Sales
SELECT Product_Name,
       ROUND(SUM(Sales), 2) AS Total_Sales
FROM walmart_sales
GROUP BY Product_Name
ORDER BY Total_Sales DESC
LIMIT 10;
-- Insight: Products contributing most to revenue.


--  Top 10 Customers by Sales
SELECT Customer_Name,
       ROUND(SUM(Sales), 2) AS Total_Sales
FROM walmart_sales
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 10;
-- Insight: Identify and retain high-value customers.


--  Yearly Profit Trend
SELECT YEAR(Order_Date) AS Year,
       ROUND(SUM(Profit), 2) AS Total_Profit
FROM walmart_sales
GROUP BY Year
ORDER BY Year;
-- Insight: Helps assess profit stability over time.


--  Category-wise Sales & Profit
SELECT Category,
       ROUND(SUM(Sales), 2) AS Total_Sales,
       ROUND(SUM(Profit), 2) AS Total_Profit
FROM walmart_sales
GROUP BY Category
ORDER BY Total_Sales DESC;
-- Insight: Compares sales and profit margins between categories.


--  State-wise Sales Performance
SELECT State,
       ROUND(SUM(Sales), 2) AS Total_Sales
FROM walmart_sales
GROUP BY State
ORDER BY Total_Sales DESC;
-- Insight: Identifies top-performing states for targeted promotions.


-- Profitability by Product
SELECT Product_Name,
       ROUND(SUM(Profit), 2) AS Total_Profit
FROM walmart_sales
GROUP BY Product_Name
ORDER BY Total_Profit DESC
LIMIT 10;
-- Insight: Most profitable products for the business.


-- Loss-making Products
SELECT Product_Name,
       ROUND(SUM(Profit), 2) AS Total_Profit
FROM walmart_sales
GROUP BY Product_Name
HAVING Total_Profit < 0
ORDER BY Total_Profit ASC
LIMIT 10;
-- Insight: Products incurring losses, need review.
