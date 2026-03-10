-- * TASK 8: Update records

UPDATE products
SET price = price * 1.1 -- OR price + (0.1 * price)
WHERE category = 'Accessories';

UPDATE orders
SET status = 'delivered'
WHERE id = 3;

UPDATE customers
SET city = 'Cairo'
WHERE city is NULL;

-- * TASK 9: Safe deletes
SET AUTOCOMMIT = OFF;
COMMIT;

DELETE FROM customers
WHERE id NOT IN(SELECT customer_id FROM orders);

DELETE FROM customers
WHERE id = 1;

ROLLBACK;

COMMIT;