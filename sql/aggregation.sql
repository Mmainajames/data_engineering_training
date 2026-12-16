-- Find the revenue based on order status
SELECT status,
COUNT(*) AS orders,
COUNT(amount) AS with_amount,
ROUND(SUM(amount),2) AS revenue
FROM orders
GROUP BY status;

--Revenue reporting based on months
SELECT strftime('%Y-%m',order_date) AS month,
COUNT(*) AS orders,
ROUND(SUM(amount),2) AS revenue
FROM orders
WHERE status='completed'
GROUP BY month;

--Finding customers with the highest spending
SELECT customer_id, COUNT(*) orders, ROUND(SUM(amount),2) AS spent
FROM orders
WHERE status='completed'
GROUP BY customer_id
HAVING COUNT(*)>=20
ORDER BY spent DESC;

--Sort orders in small, medium and large categories using CASE(If Else)
SELECT CASE 
WHEN amount < 10 THEN 'small'
WHEN amount <30 THEN 'medium'
ELSE 'large'
END AS size,
COUNT(*) AS orders
FROM orders
WHERE amount IS NOT NULL
GROUP BY size;

--Finding the revenue per product category
SELECT p.category, SUM(i.quantity) AS units, ROUND(SUM(i.quantity * i.unit_price),2) AS revenue
FROM order_items AS i
JOIN products AS p ON p.product_id=i.product_id
JOIN orders AS o ON o.order_id=i.order_id
WHERE o.status='completed'
GROUP BY p.category
ORDER BY revenue DESC;

--Find the number of customers based on country
SELECT country, COUNT (DISTINCT c.customer_id) AS total_customers
FROM customers AS c
JOIN orders AS o ON o.customer_id=c.customer_id
GROUP BY country 
ORDER BY total_customers DESC;

--WHERE: filters rows before grouping 
--Having: filters groups after aggregation
--WHEN: Used in CASE to apply conditional logic
--COUNT of a column Skips no value while Count(*) counts every row
