-- * TASK 13: JOIN queries
SELECT orders.id, orders.order_date, orders.total_amount, orders.status, CONCAT(first_name, ' ', last_name) AS 'Customer Name'
FROM orders
INNER JOIN customers
ON orders.customer_id = customers.id;

SELECT CONCAT(first_name, ' ', last_name) AS 'Customer Name', orders.id, orders.order_date, orders.total_amount, orders.status
FROM customers
LEFT JOIN orders
ON orders.customer_id = customers.id;

SELECT  order_items.order_id,
        products.name AS product_name,
        order_items.quantity,
        order_items.unit_price
FROM order_items
INNER JOIN products
ON order_items.product_id = products.id;

SELECT  orders.id AS order_id,
        CONCAT(customers.first_name , ' ', customers.last_name) AS customer_full_name,
        products.name AS product_name,
        order_items.quantity,
        order_items.unit_price
FROM orders
INNER JOIN order_items ON orders.id = order_items.order_id
INNER JOIN products ON order_items.product_id = products.id
INNER JOIN customers ON orders.customer_id = customers.id;



-- * TASK 14: Self Join

ALTER TABLE employees
MODIFY manager_id INT;

UPDATE employees
SET manager_id = NULL;

ALTER TABLE employees
ADD CONSTRAINT fk_manager_id
FOREIGN KEY(manager_id) REFERENCES employees(id);

UPDATE employees SET manager_id = 1 WHERE id = 2; 
UPDATE employees SET manager_id = 1 WHERE id = 3; 
UPDATE employees SET manager_id = 2 WHERE id IN(4, 5);

SELECT
  a.first_name, a.last_name, a.hire_date, a.job_title, a.salary,
  CONCAT(b.first_name, ' ', b.last_name) AS "Manager Name"
FROM employees AS a
LEFT JOIN
employees AS b
ON a.manager_id = b.id;

-- * TASK 15: Views
CREATE VIEW custom_order_summary AS
SELECT
  CONCAT(customers.first_name, ' ' ,customers.last_name) AS full_name,
  COUNT(orders.id) AS total_orders,
  SUM(orders.total_amount) AS total_spent
FROM customers
LEFT JOIN orders
ON customers.id = orders.customer_id
GROUP BY customers.id, customers.first_name, customers.last_name;

SELECT * FROM custom_order_summary;

CREATE VIEW low_stock_products AS
SELECT * FROM products
WHERE stock < 5;

SELECT * FROM low_stock_products;

CREATE VIEW active_orders AS
SELECT * FROM orders
WHERE status != 'delivered';

SELECT * FROM active_orders;

-- * TASK 16: Union
SELECT CONCAT(first_name, ' ', last_name) AS full_name, 'Customer' AS type FROM customers
UNION
SELECT CONCAT(first_name, ' ', last_name) AS full_name, "Employee" AS type FROM employees;

