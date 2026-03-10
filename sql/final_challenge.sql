-- TODO Who are the top 3 customers by total amount spent, and what is their order count?"

SELECT
customers.id, 
CONCAT(customers.first_name, ' ', customers.last_name) AS customer_name,
customers.city,
COUNT(orders.id) AS order_count,
SUM(orders.total_amount) AS total_spent
FROM customers
INNER JOIN orders
ON orders.customer_id = customers.id
GROUP BY customers.id, customers.first_name, customers.last_name, customers.city
ORDER BY total_spent DESC LIMIT 3;