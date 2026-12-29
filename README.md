# ShopSmart – Retail Sales & Customer Behavior Analysis

## Project Overview

ShopSmart is a fictional online retail business. This project focuses on analyzing retail sales data to understand revenue performance, product performance, customer purchasing behavior, and monthly sales trends.

The project uses **MySQL 8.0** to perform data exploration, data quality validation, and business analysis.

## Business Objectives

The main objectives of this project are:

- Analyze overall sales revenue and average order value.
- Identify the highest-revenue products and product categories.
- Understand customer purchasing behavior.
- Identify repeat customers and customers without delivered purchases.
- Compare revenue performance across cities.
- Analyze monthly revenue trends and growth.
- Identify products contributing to changes in monthly revenue.

## Dataset Description

The project contains four relational tables:

| Table | Description |
|---|---|
| customers | Customer information, city and email |
| orders | Customer orders, dates and order status |
| products | Product names, categories and listed prices |
| order_details | Products purchased, quantities and transaction prices |

**Dataset characteristics:**
- 8 customers
- 11 orders
- 8 products
- 20 order detail records

The dataset is synthetic and created for educational and portfolio purposes.

## Database Schema

The project uses the following relationships:

- One customer can place multiple orders.
- One order can contain multiple order details.
- One product can appear in multiple order details.

**Relationships:**

`customers → orders → order_details ← products`

## Tools and Technologies

- MySQL 8.0
- MySQL Workbench
- SQL
- CSV

## SQL Concepts Used

- SELECT, WHERE, ORDER BY and LIMIT
- Aggregate functions: SUM(), COUNT(), AVG(), MAX()
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Subqueries and EXISTS
- Common Table Expressions (CTEs)
- Window functions: LAG()
- Date functions: DATE_FORMAT(), DATE_SUB()
- NULL handling using NULLIF()
- Data quality checks and validation

## Project Structure

```text
ShopSmart-Retail-Sales-Analysis/
│
├── README.md
│
├── dataset/
│   ├── customers.csv
│   ├── orders.csv
│   ├── products.csv
│   └── order_details.csv
│
├── sql/
│   ├── 01_database_creation.sql
│   ├── 02_table_creation.sql
│   ├── 03_data_insertion.sql
│   ├── 04_data_quality_checks.sql
│   └── 05_business_analysis.sql
│
└── insights/
    └── business_insights.md
```

## How to Run the Project

1. Install MySQL 8.0 and open MySQL Workbench.
2. Execute `01_database_creation.sql` to create the database.
3. Execute `02_table_creation.sql` to create the tables and relationships.
4. Execute `03_data_insertion.sql` to insert the sample records.
5. Execute `04_data_quality_checks.sql` to validate the data.
6. Execute `05_business_analysis.sql` to perform business analysis.

**Important:** Run the data insertion script only once on a freshly created database. The scripts are intended to rebuild the project from scratch.

## Key Business Insights

- Total delivered revenue was ₹1,52,540.
- Electronics was the highest-revenue category, contributing approximately 85.94% of total revenue.
- Laptop generated the highest product revenue of ₹1,02,000.
- Notebook recorded the highest quantity sold, with 15 units.
- Arun Reddy was the highest-spending customer, with ₹61,000.
- Vijayawada generated the highest city-wise revenue of ₹61,000.
- February 2026 was the strongest month, generating ₹85,800.
- March revenue declined by 84.91% compared with February.

## Business Recommendations

- Monitor demand and inventory for high-revenue products.
- Develop strategies to encourage repeat purchases.
- Explore targeted marketing opportunities in high-performing cities.
- Investigate the significant decline in March revenue.
- Monitor product-level sales trends to support business planning.

## Project Limitations

- The dataset is synthetic and relatively small.
- The analysis covers only January to March 2026.
- Profit cannot be calculated because product cost information is unavailable.
- The reasons behind monthly revenue changes cannot be established from the available data alone.

## Conclusion

This project demonstrates the use of SQL to transform structured retail data into meaningful business insights.

It highlights practical skills in relational database management, data quality validation, SQL querying, business analysis and data-driven decision-making.