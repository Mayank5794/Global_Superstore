-- Avarage Shipping Cost
SELECT AVG(shipping_cost) AS avg_shipping_cost
FROM store_report
-- Avarage Shipping Days
SELECT AVG(shipping_days) AS avg_shipping_days
FROM store_report
-- Shipping Mode Usage 
SELECT ship_mode, 
       COUNT(order_id) AS total_usage
FROM store_report
GROUP BY ship_mode
ORDER BY total_usage DESC;
-- Shipping Cost by Region
SELECT region,
	   SUM(shipping_cost) AS ship_cost_region
FROM store_report
GROUP BY region
ORDER BY ship_cost_region DESC
--Average Shipping Days by Region
SELECT
region,
AVG(shipping_days) AS avg_shipping_days
FROM store_report
GROUP BY region
ORDER BY avg_shipping_days;