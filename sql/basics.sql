SELECT * FROM products LIMIT 5; --EXAMINING THE DATABASE

SELECT name,unit FROM products WHERE category='tea' ORDER BY unit DESC; --TARGETING A CATEGORY AND FILTERING BY HIGHEST UNITS

SELECT COUNT(*) AS orders, MIN(order_date) AS first_day, MAX(order_date) AS last_day FROM orders;
--SHOW PERIOD FROM START TO LAST OF THE ORDERS

SELECT * FROM orders LIMIT 5;

SELECT DISTINCT status FROM orders; --Distinct removes duplicates

SELECT order_id, status FROM orders WHERE amount IS NULL; --Shows orders with no amounts

