-- * TASK 17: Indexes
create INDEX last_name_idx
ON customers(last_name);

create INDEX last_first_name_idx
ON customers(last_name, first_name);

SHOW INDEXES FROM customers;

SELECT * FROM customers
WHERE last_name = 'Mohamed';

ALTER TABLE customers
DROP INDEX last_name_idx;

-- * TASK 18: Stored Procedures
DELIMITER $$

CREATE PROCEDURE get_all_orders()
BEGIN
  SELECT  orders.id,
          CONCAT(customers.first_name, ' ', customers.last_name) AS customer_name,
          orders.order_date,
          orders.total_amount,
          orders.status
  FROM orders
  INNER JOIN customers
  ON orders.customer_id = customers.id;
END $$
DELIMITER ;

CALL get_all_orders();

DELIMITER $$
CREATE PROCEDURE find_customer_orders(IN cus_id INT)
BEGIN
  SELECT * FROM orders
  WHERE customer_id = cus_id;
END $$
DELIMITER ;

CALL find_customer_orders(1);

DELIMITER $$
CREATE PROCEDURE apply_discount(IN catg VARCHAR(50), IN disc DECIMAL(5,2))
BEGIN
  UPDATE products
  SET price = price * (1- (disc / 100))
  WHERE category = (catg);
END $$
DELIMITER ;

CALL apply_discount('Phones', 10);

-- * TASK 19: Triggers

CREATE TRIGGER before_insert_employee
BEFORE INSERT ON employees
FOR EACH ROW
SET NEW.salary = NEW.hourly_pay * 2080;

CREATE TRIGGER before_update_employee
BEFORE UPDATE ON employees
FOR EACH ROW
SET NEW.salary = NEW.hourly_pay * 2080;

INSERT INTO employees(first_name, last_name, job_title, hourly_pay, manager_id)
VALUES  ('Omar', 'Taima', 'Software Engineer', 25.00, 1);

UPDATE employees
SET hourly_pay = 30.0
WHERE first_name = "Omar";

SELECT * FROM employees;

CREATE TABLE orders_log(
  log_id INT PRIMARY KEY AUTO_INCREMENT,
  order_id INT NOT NULL,
  customer_id INT NOT NULL,
  logged_at DATETIME NOT NULL DEFAULT NOW()
);


CREATE TRIGGER after_insert_order
AFTER INSERT ON orders
FOR EACH ROW
INSERT INTO orders_log(order_id, customer_id, logged_at)
VALUES(NEW.id, NEW.customer_id, NOW());

INSERT INTO orders(customer_id, order_date, total_amount, status)
VALUES  (2, '2026-3-10', 2000.00, 'processing');

SELECT * FROM orders_log;