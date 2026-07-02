-- Profit By Category
SELECT category,SUM(profit) AS category_profit
FROM store_report
GROUP BY category
ORDER BY category_profit DESC
-- Profit By region
SELECT region,SUM(profit) AS region_profit
FROM store_report
GROUP BY region
ORDER BY region_profit DESC
-- Profit By year
SELECT year,SUM(profit) AS year_profit
FROM store_report
GROUP BY year
ORDER BY year_profit DESC
-- Loss Making Categories
SELECT category,SUM(profit) AS loss_category_profit
FROM store_report
GROUP BY category
HAVING SUM(profit) < 0
ORDER BY loss_category_profit DESC
-- Loss Making Products
SELECT product_name,SUM(profit) AS loss_product_profit
FROM store_report
GROUP BY product_name
HAVING SUM(profit) < 0
ORDER BY loss_product_profit DESC
-- Profit Ranking
SELECT
category,
SUM(profit) AS total_profit,
RANK() OVER
(
ORDER BY SUM(profit) DESC
) AS profit_rank
FROM store_report
GROUP BY category;