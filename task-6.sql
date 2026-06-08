CREATE DATABASE sales_analysis;
USE sales_analysis;
CREATE TABLE online_sales (order_id INT PRIMARY KEY,order_date DATE,product_id INT,amount DECIMAL(10,2));

INSERT INTO online_sales VALUES
(1,'2025-01-05',101,1200.00),
(2,'2025-01-10',102,800.00),
(3,'2025-01-15',103,1500.00),
(4,'2025-02-02',101,1000.00),
(5,'2025-02-08',104,2200.00),
(6,'2025-02-20',102,900.00),
(7,'2025-03-05',105,3000.00),
(8,'2025-03-12',103,1800.00),
(9,'2025-03-18',101,1100.00),
(10,'2025-04-01',104,2500.00),
(11,'2025-04-09',105,2700.00),
(12,'2025-04-25',102,1300.00),
(13,'2025-05-04',101,1400.00),
(14,'2025-05-15',103,2100.00),
(15,'2025-05-28',104,1900.00),
(16,'2025-06-03',105,3500.00),
(17,'2025-06-12',102,1000.00),
(18,'2025-06-20',101,1700.00);

SELECT * FROM online_sales;
SELECT YEAR(order_date) AS year,MONTH(order_date) AS month,SUM(amount) AS total_revenue FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;

SELECT YEAR(order_date) AS year,MONTH(order_date) AS month,COUNT(DISTINCT order_id) AS total_orders
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;

SELECT YEAR(order_date) AS year,MONTH(order_date) AS month,SUM(amount) AS total_revenue,COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;

SELECT YEAR(order_date) AS year,MONTH(order_date) AS month,SUM(amount) AS total_revenue
FROM online_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY total_revenue DESC
LIMIT 3;

SELECT YEAR(order_date) AS year,MONTH(order_date) AS month,SUM(amount) AS total_revenue,COUNT(DISTINCT order_id) AS order_volume
FROM online_sales
WHERE order_date BETWEEN '2025-01-01' AND '2025-03-31'
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;