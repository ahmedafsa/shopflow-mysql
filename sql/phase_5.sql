-- * TASK 10: Aggregate Queries
SELECT SUM(total_amount) FROM orders;

SELECT category, AVG(price) FROM products
GROUP BY category;

SELECT customer_id, COUNT(customer_id) FROM orders
GROUP BY customer_id
HAVING COUNT(customer_id) > 1;

SELECT * FROM products
WHERE price IN ((SELECT MAX(price) FROM products), (SELECT MIN(price) FROM products));

SELECT CONCAT(first_name, ' ', last_name) FROM employees;

-- * TASK 11: RollUp Report
SELECT status, SUM(total_amount) AS 'Total Amount' FROM orders
GROUP BY status
WITH ROLLUP;


-- * TASK 12: Subquery Challenge
SELECT * FROM products
WHERE price > (SELECT AVG(price) FROM products);

SELECT * FROM customers
WHERE id IN (SELECT customer_id FROM orders); 