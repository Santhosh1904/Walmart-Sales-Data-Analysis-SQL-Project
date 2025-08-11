# Walmart Sales Data Analysis – SQL Project

## 📌 Project Overview
This project analyzes Walmart's retail sales dataset using MySQL to uncover key business insights.  
The analysis focuses on **sales trends, profitability, top-performing products, and customer segmentation** to support data-driven decision-making for marketing, pricing, and inventory strategies.

---

## 📂 Dataset
- **File:** `walmart_sales.csv`
- **Columns:**
  - `Order_ID` – Unique order identifier
  - `Order_Date` – Date of purchase
  - `Ship_Date` – Date of shipment
  - `Customer_ID`, `Customer_Name` – Customer details
  - `Country`, `City`, `State` – Geographic data
  - `Product_Name` – Product details
  - `Category`, – Product classification
  - `Sales`, `Quantity`, `Profit` – Transaction metrics

---

## 🛠️ Tools & Technologies
- **Database:** MySQL  
- **IDE:** MySQL Workbench  
- **Language:** SQL  

---

## 📊 Analysis Performed
1. **Yearly Sales Trend** – Track overall sales growth over the years.  
2. **Monthly Seasonality** – Identify peak and off-peak sales months.  
3. **Top 10 Products by Sales** – Determine products contributing most to revenue.  
4. **Top 10 Customers by Sales** – Highlight high-value customers.  
5. **Yearly Profit Trend** – Assess profit fluctuations over time.  
6. **Category-wise Sales & Profit** – Compare profitability across categories.  
7. **State-wise Sales Performance** – Find top-performing locations.  
8. **Profitability by Product** – Identify products with the highest profit.  
9. **Loss-making Products** – Detect products causing financial losses.

---

## 📈 Business Insights
- Certain months have consistently higher sales, indicating seasonal demand patterns.
- A small percentage of customers contribute significantly to total sales.
- Some high-selling products are not profitable, requiring pricing strategy review.
- Electronics and Furniture categories lead in sales, but Office Supplies offer higher margins.

---

## 🚀 How to Run
1. Create a database in MySQL:
   ```sql
   CREATE DATABASE walmart;
   USE walmart;

2. Create the table structure:
   ```sql
   Use the script in walmart_sales_analysis.sql

3. Import the dataset:
   ```sql
   LOAD DATA INFILE '/path/to/walmart_sales.csv'
   INTO TABLE walmart_sales
   FIELDS TERMINATED BY ','
   ENCLOSED BY '"'
   LINES TERMINATED BY '\n'
   IGNORE 1 ROWS;


