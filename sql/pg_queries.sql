SELECT date_trunc('month',order_date)::date AS month,
    COUNT(*) AS orders, SUM(amount) AS revenue
FROM orders WHERE status='completed'
GROUP BY month ORDER BY month DESC LIMIT 3; 

-- Using Explain to understand the plan without running the query
EXPLAIN SELECT * FROM orders WHERE customer_id=7;

-- Another Way of explain with indexing
CREATE INDEX IF NOT EXISTS orders_customer_idx ON orders (customer_id);
ANALYZE orders;
EXPLAIN SELECT * FROM orders WHERE customer_id=7;