--- 1. Sales By Category
SELECT category , SUM(sales) AS category_sales
FROM store_report
GROUP BY category
ORDER BY category_sales DESC
--- 2. Sales By Region
SELECT region , SUM(sales) AS region_sales
FROM store_report
GROUP BY region
ORDER BY region_sales DESC
--- 3. Sales By Year
SELECT Year , SUM(sales) AS year_sales
FROM store_report
GROUP BY year
ORDER BY year_sales DESC
--- 4. Sales By Market
SELECT market, SUM(sales) AS market_sales
FROM store_report
GROUP BY market
ORDER BY market_sales DESC
--- 5. Sales By Market
SELECT segment, SUM(sales) AS segment_sales
FROM store_report
GROUP BY segment
ORDER BY segment_sales DESC
--- 6. Sales By Country
SELECT country, SUM(sales) AS country_sales
FROM store_report
GROUP BY country
ORDER BY country_sales DESC
--- 7. Sales By State
SELECT state, SUM(sales) AS state_sales
FROM store_report
GROUP BY state
ORDER BY state_sales DESC
--- 8. Sales By City
SELECT city, SUM(sales) AS city_sales
FROM store_report
GROUP BY city
ORDER BY city_sales DESC
-- 9.Categories having sales above average
SELECT
category,
SUM(sales) AS total_sales
FROM store_report
GROUP BY category
HAVING SUM(sales) >
(
SELECT AVG(sales)
FROM store_report
);


