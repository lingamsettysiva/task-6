# task-6

#Sales Trend Analysis Using SQL Aggregations
Project Overview

This project analyzes sales trends using SQL aggregation functions in MySQL. The goal is to identify monthly revenue patterns and order volumes from an online sales dataset. By grouping sales data by month and year, the project provides insights into business performance over time.

Objective
Analyze monthly revenue trends.
Measure monthly order volume.
Practice SQL aggregation functions and date-based grouping.
Generate business insights from sales data.
Tools Used
MySQL
SQL
Dataset

Table Name: online_sales

Column Name	Description
order_id	Unique order identifier
order_date	Date of the order
product_id	Product identifier
amount	Order revenue amount
SQL Concepts Used
SUM() for revenue calculation
COUNT(DISTINCT) for order volume
YEAR() and MONTH() for date extraction
GROUP BY for aggregation
ORDER BY for sorting results
WHERE for filtering specific periods
LIMIT for top-performing months
Tasks Performed
1. Monthly Revenue Analysis

Calculated total revenue generated each month.

SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(amount) AS total_revenue
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;
2. Monthly Order Volume Analysis

Calculated the total number of orders placed each month.

SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;
3. Revenue and Order Volume Combined

Generated a monthly summary containing both revenue and order counts.

SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;
Results
Year	Month	Revenue	Orders
2025	1	3500	3
2025	2	4100	3
2025	3	5900	3
2025	4	6500	3
2025	5	5400	3
2025	6	6200	3
Key Insights
April 2025 recorded the highest revenue of ₹6,500.
Revenue showed a steady increase from January to April.
Order volume remained consistent at 3 orders per month.
Monthly sales trends can help businesses forecast future performance.
Learning Outcomes
Understanding SQL aggregation functions.
Working with date-based analysis.
Creating summarized reports using GROUP BY.
Performing trend analysis on sales data.
Extracting actionable business insights from datasets.
Author

Lingamsetty Siva
