-- Top 10 Customer
SELECT customer_name,SUM(sales) AS customer_sales
FROM store_report
GROUP BY customer_name
ORDER BY customer_sales DESC
LIMIT 10;

-- Customer Count
SELECT COUNT(DISTINCT customer_id) AS unique_customers 
FROM store_report;

-- Sales By Segment
SELECT segment,SUM(sales) AS segment_sales
FROM store_report
GROUP BY segment
ORDER BY segment_sales DESC

-- Avarage Sales Per Customer
SELECT SUM(sales) / COUNT(DISTINCT customer_id) AS avg_sales_per_customer
FROM store_report;

--Customers spending above average
SELECT
customer_name,
SUM(sales) AS total_sales
FROM store_report
GROUP BY customer_name
HAVING SUM(sales) >
(
SELECT AVG(sales)
FROM store_report
)
ORDER BY total_sales DESC;
