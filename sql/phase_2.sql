-- * TASK 4: Column Constraints
ALTER TABLE customers
ADD CONSTRAINT UNIQUE(email);

ALTER TABLE customers
MODIFY COLUMN email VARCHAR(50) UNIQUE NOT NULL;

ALTER TABLE products
ADD CONSTRAINT chk_price CHECK(price >0);

ALTER TABLE employees
ADD CONSTRAINT chk_hourly_pay CHECK(hourly_pay >=10);

ALTER TABLE employees
MODIFY hourly_pay decimal(7,2) DEFAULT 15.00;

ALTER TABLE orders
MODIFY status VARCHAR(25) DEFAULT 'pending';

ALTER TABLE products
ADD CONSTRAINT chk_stock CHECK(stock >= 0);


-- * TASK 5: Link the tables

ALTER TABLE orders
ADD CONSTRAINT fk_customer_id
FOREIGN KEY (customer_id) REFERENCES customers(id);

ALTER TABLE order_items
ADD CONSTRAINT fk_order_id
FOREIGN KEY (order_id) REFERENCES orders(id)
ON DELETE CASCADE;

ALTER TABLE order_items
ADD CONSTRAINT fk_product_id
FOREIGN KEY (product_id) REFERENCES products(id)
ON DELETE SET NULL;