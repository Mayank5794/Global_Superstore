-- Top 10 Product
SELECT product_name, SUM(sales) AS product_sales
FROM store_report
GROUP BY product_name
ORDER BY product_sales DESC
LIMIT 10;
-- Most Profitable Product
SELECT product_name, SUM(profit) AS product_profit
FROM store_report
GROUP BY product_name
ORDER BY product_profit DESC
-- Most selling Sub-Cetegories
SELECT sub_category, SUM(sales) AS sub_category_sales
FROM store_report
GROUP BY sub_category
ORDER BY sub_category_sales DESC
-- Most Profitable Sub-Cetegories
SELECT sub_category, SUM(profit) AS sub_category_profit
FROM store_report
GROUP BY sub_category
ORDER BY sub_category_profit DESC
-- Quantity Sold by Product
SELECT product_name, SUM(quantity) AS product_quantity
FROM store_report
GROUP BY product_name
ORDER BY product_quantity DESC
-- Top Product in Every Category 
WITH ProductSales AS
(
SELECT
category,
product_name,
SUM(sales) AS total_sales,
ROW_NUMBER() OVER
(
PARTITION BY category
ORDER BY SUM(sales) DESC
) AS rn
FROM store_report
GROUP BY category, product_name
)

SELECT
category,
product_name,
total_sales
FROM ProductSales
WHERE rn = 1;