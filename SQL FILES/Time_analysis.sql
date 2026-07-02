-- Total Sales in each year
SELECT year,SUM(sales) AS year_sales
FROM store_report
GROUP BY year
ORDER BY year_sales DESC
-- Total Profit in each year
SELECT year,SUM(profit) AS year_profit
FROM store_report
GROUP BY year
ORDER BY year_profit DESC
-- Total Order in each year
SELECT year,COUNT(order_id) AS tot_orders
FROM store_report
GROUP BY year
ORDER BY tot_orders DESC
-- Sales By Months
SELECT month_name,SUM(sales) AS month_sales
FROM store_report
GROUP BY month_name
ORDER BY month_sales DESC
-- Profit by Quater
SELECT quarter,SUM(profit) AS quarter_profit
FROM store_report
GROUP BY quarter
ORDER BY quarter_profit DESC
-- Year-over-Year Sales Growth
SELECT
year,
SUM(sales) AS yearly_sales,
LAG(SUM(sales))
OVER
(
ORDER BY year
) AS previous_year_sales
FROM store_report
GROUP BY year;