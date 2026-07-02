-- Total Sales
SELECT SUM(sales) AS tot_sales
FROM store_report
-- Total Profit
SELECT SUM(profit) AS tot_profit
FROM store_report
-- Total orders
SELECT COUNT(order_id) AS tot_orders
FROM store_report
-- Avarage Discount 
SELECT AVG(discount)*100 AS avg_discount
FROM store_report
-- Avarage shipping cost
SELECT AVG(shipping_cost) AS avg_shipping_cost
FROM store_report
-- Highest Single Order Value
SELECT
MAX(sales) AS highest_order_value
FROM store_report;
-- Lowest Profit Order
SELECT
MIN(profit) AS lowest_profit
FROM store_report;