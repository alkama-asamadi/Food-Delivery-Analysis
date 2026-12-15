
# 🍔 Food Delivery Sales & Performance Analysis

An End-to-End Data Analytics Project using **Excel, Python, MySQL, and Power BI** to analyze food delivery operations, sales performance, customer behavior, restaurant performance, and delivery efficiency.

---

## 📌 Project Overview

This project focuses on analyzing a synthetic food delivery dataset to identify business trends, evaluate operational performance, and generate meaningful insights.

The project follows an end-to-end data analytics workflow, starting with raw data inspection and cleaning in Python, followed by SQL-based analysis and an interactive Power BI dashboard.

**Objective:** Transform raw food delivery data into actionable business insights that can help understand sales trends, customer preferences, restaurant performance, and delivery operations.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data Cleaning and Exploratory Data Analysis |
| Pandas & NumPy | Data Manipulation and Transformation |
| Matplotlib & Seaborn | Data Visualization |
| MySQL | Database Management and SQL Analysis |
| Power BI | Interactive Dashboard and Data Visualization |
| GitHub | Project Documentation and Portfolio |

## 📂 Dataset Description

The project contains six related datasets:

| Dataset | Description |
|---|---|
| orders.csv | Order details, amounts, status, and payment methods |
| customers.csv | Customer information, city, and signup date |
| restaurants.csv | Restaurant details, cuisine, and ratings |
| deliveries.csv | Delivery partner, delivery time, and ratings |
| order_items.csv | Items, quantities, and item prices |
| cancellation_reasons.csv | Reasons for cancelled orders |

**Dataset Type:** Synthetic practice dataset. It does not represent actual Swiggy or Zomato company records.

## 🔄 Project Workflow

### 1. Data Cleaning & Preparation – Python

- Imported six CSV datasets using Pandas.
- Checked dataset structure, data types, and statistical summaries.
- Identified missing values and duplicate records.
- Validated primary keys and foreign key relationships.
- Converted date columns into appropriate datetime formats.
- Checked invalid values and business rule violations.
- Created new features:
  - Order Year, Month, Day, Hour, and Weekday
  - Discount Percentage
  - Net Order Amount
  - Order Value Category
  - Delivery Performance
- Exported cleaned datasets into CSV files.

### 2. SQL Analysis – MySQL

Performed SQL analysis using:

- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate Functions
- INNER JOIN and LEFT JOIN
- CASE Statements
- Common Table Expressions (CTEs)
- Subqueries
- RANK() and DENSE_RANK()
- Window Functions
- Running Total Analysis

### 3. Power BI Dashboard

Developed an interactive dashboard to monitor key business metrics and performance.

**Dashboard Features:**

- Total Orders
- Delivered Orders
- Delivered Sales
- Average Order Value
- Cancelled Orders
- Delivery Success Rate
- Monthly Sales Trend
- Order Status Distribution
- Top 10 Restaurants by Delivered Sales
- Orders by Payment Method
- Orders by Day of Week
- Interactive Year, City, and Payment Method Slicers

## 📊 Key Business Insights

### Order Performance

| Metric | Result |
|---|---:|
| Total Orders | 10,000 |
| Delivered Orders | 8,794 |
| Cancelled Orders | 973 |
| Returned Orders | 233 |
| Delivery Success Rate | 87.94% |
| Cancellation Rate | 9.73% |

### Sales Performance

| Metric | Result |
|---|---:|
| Total Delivered Sales | ₹1,581,164.51 |
| Average Order Value | ₹179.80 |
| Highest Sales Month | July |
| Lowest Sales Month | February |

### Customer & Payment Insights

- Bengaluru recorded the highest delivered sales at ₹375,795.91 based on customer city.
- UPI was the most frequently used payment method, with 4,717 orders.
- Wallet had the highest cancellation rate at approximately 10.04%.

### Restaurant & Product Insights

- Restaurant 120 recorded the highest delivered sales among restaurants.
- Healthy cuisine generated the highest delivered sales.
- Dosa was the most frequently sold item, with 3,572 units.

### Delivery Insights

- Normal delivery performance accounted for 50.16% of deliveries.
- Fast deliveries accounted for 32.82%.
- Slow deliveries accounted for 17.02%.
- Hyderabad had the lowest average delivery time among restaurant cities.

*Note: Delivery performance categories are defined for this project and are not industry-standard service-level benchmarks.*

## 📈 Power BI Dashboard Preview

The interactive dashboard provides an overview of food delivery sales, order performance, restaurant rankings, payment methods, and weekday trends.

![Food Delivery Performance Dashboard](Screenshots/Dashboard_Screenshot.png)

## 📁 Project Folder Structure

```text
Food-Delivery-Analysis/
│
├── Dataset/
│   ├── Raw/
│   └── Cleaned/
│
├── Python/
│   └── Food_Delivery_Analysis.ipynb
│
├── SQL/
│   └── Food_Delivery_Analysis.sql
│
├── PowerBI/
│   └── Food_Delivery_Dashboard.pbix
│
├── Screenshots/
│   └── Dashboard_Screenshot.png
│
├── README.md
```

## 🎯 Skills Demonstrated

- Data Cleaning and Data Preprocessing
- Exploratory Data Analysis (EDA)
- Data Validation
- Python Programming
- SQL Query Writing
- Database Relationships and Joins
- Advanced SQL and Window Functions
- Power BI Dashboard Development
- Business Intelligence
- Data Visualization
- Business Insights and Reporting

## 🚀 Conclusion

This project demonstrates an end-to-end data analytics process, from raw data preparation to SQL analysis and interactive dashboard development.

It helped develop practical skills in Excel, Python, MySQL, Power BI, data validation, and business analysis.

---

**Project Category:** Data Analytics | Business Intelligence

**Technologies:** • Excel • Python • MySQL • Power BI • Pandas • NumPy

