-- 1. SELECT
SELECT * FROM customers;

-- 2. WHERE
SELECT * FROM customers
WHERE city = 'Hyderabad';

-- 3. ORDER BY
SELECT * FROM customer_orders
ORDER BY amount ASC;

-- 4. LIMIT
SELECT * FROM customer_orders
LIMIT 5;

-- 5. COUNT
SELECT COUNT(*) FROM customer_orders;

-- 6. SUM
SELECT SUM(amount) FROM customer_orders;

-- 7. AVG
SELECT AVG(amount) FROM customer_orders;

-- 8. GROUP BY
SELECT customer_id, COUNT(*) AS total_orders
FROM customer_orders
GROUP BY customer_id;

-- 9. HAVING
SELECT customer_id, COUNT(*) AS total_orders
FROM customer_orders
GROUP BY customer_id
HAVING COUNT(*) >= 2;

-- 10. INNER JOIN
SELECT customers.customer_name,
       customer_orders.order_id,
       customer_orders.amount
FROM customers
INNER JOIN customer_orders
ON customers.customer_id = customer_orders.customer_id;

-- 11. LEFT JOIN
SELECT customers.customer_name,
       customer_orders.order_id,
       customer_orders.amount
FROM customers
LEFT JOIN customer_orders
ON customers.customer_id = customer_orders.customer_id;

-- 12. TOP CUSTOMERS
SELECT customers.customer_name,
       SUM(customer_orders.amount) AS total_spent
FROM customers
INNER JOIN customer_orders
ON customers.customer_id = customer_orders.customer_id
GROUP BY customers.customer_name
ORDER BY total_spent DESC;
