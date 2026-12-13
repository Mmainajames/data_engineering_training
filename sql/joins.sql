--Using innner join for customers and orders
SELECT o.order_id, c.customer_id, c.name, o.amount
FROM orders AS o
JOIN customers AS c
ON o.customer_id = c.customer_id
LIMIT 5; 

--Calculating the number of rows joined using the inner join
SELECT COUNT(*) AS joined_rows
FROM customers AS c
JOIN orders AS o 
ON o.customer_id=c.customer_id;

--Finding rows that were not joined by the inner join
SELECT o.order_id, o.customer_id 
FROM orders AS o
LEFT JOIN customers AS c
ON o.customer_id=c.customer_id
WHERE c.customer_id IS NULL;

--Finding customers who signedup but have never ordered
SELECT COUNT(*) AS never_ordered
FROM customers AS c
LEFT JOIN orders as o
ON c.customer_id=o.customer_id
WHERE order_id IS NULL;

-- List customers who signed up but have never ordered
SELECT c.name
FROM customers AS c
LEFT JOIN orders AS o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

--Showing how fanout can cause wrong sum totals,averages and counts in one-many joins
SELECT ROUND(sum(amount),2) AS total FROM orders;

SELECT ROUND(sum(o.amount),2) AS TOTAL 
FROM orders AS o
JOIN order_items AS i ON o.order_id=i.order_id;

-- Order items against product name and their categories
SELECT i.order_id, p.name, p.category, i.quantity
FROM order_items AS i
JOIN products AS p
ON i.product_id=p.product_id
LIMIT 5;