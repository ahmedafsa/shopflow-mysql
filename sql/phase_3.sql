-- * TASK 6: Inserting Sample data

-- CUSTOMERS (city is NULL for customers 5 and 6)
INSERT INTO customers (first_name, last_name, email, phone, join_date, city)
VALUES
  ('Ahmed',   'Mohamed',   'ahmed.mohamed@email.com',   '01012345678', '2023-03-15', 'Cairo'),
  ('Sara',    'Ali',      'sara.ali@email.com',        '01098765432', '2023-07-22', 'Alexandria'),
  ('Omar',    'Mohamed',  'omar.mohamed@email.com',    '01123456789', '2024-01-10', 'Giza'),
  ('Nour',    'Khaled',   'nour.khaled@email.com',     '01234567890', '2024-05-18', 'Cairo'),
  ('Tarek',   'Ibrahim',  'tarek.ibrahim@email.com',   '01056781234', '2024-08-30', NULL),
  ('Mona',    'Youssef',  'mona.youssef@email.com',    '01187654321', '2025-01-05', NULL);

-- PRODUCTS (3 categories: Phones, Laptops, Accessories)
INSERT INTO products (name, category, price, stock)
VALUES
  ('iPhone 15',         'Phones',      999.99,  30),
  ('Samsung Galaxy S24','Phones',      849.99,  25),
  ('MacBook Pro',       'Laptops',    1299.99,  15),
  ('Dell XPS 15',       'Laptops',    1099.99,  10),
  ('Lenovo ThinkPad',   'Laptops',     899.99,  12),
  ('AirPods Pro',       'Accessories', 249.99,  50),
  ('USB-C Hub',         'Accessories',  49.99, 100),
  ('Phone Case',        'Accessories',  19.99, 200);

-- EMPLOYEES
INSERT INTO employees (first_name, last_name, job_title, hourly_pay, hire_date)
VALUES
  ('Karim',   'Sayed',   'Store Manager',    45.00, '2021-06-01'),
  ('Layla',   'Farouk',  'Sales Associate',  18.00, '2022-09-15'),
  ('Youssef', 'Nasser',  'IT Specialist',    35.00, '2023-02-20'),
  ('Dina',    'Mostafa', 'Accountant',       28.00, '2023-11-08'),
  ('Hany',    'Adel',    'Warehouse Staff',  15.00, '2024-04-12');

-- ORDERS (linked to real customer IDs 1–6)
INSERT INTO orders (customer_id, order_date, total_amount, status)
VALUES
  (1, '2025-01-10', 1249.98, 'delivered'),
  (2, '2025-02-14',  849.99, 'delivered'),
  (3, '2025-03-05', 1349.98, 'shipped'),
  (1, '2025-04-20',  269.98, 'delivered'),
  (4, '2025-05-15',  899.99, 'processing'),
  (6, '2025-06-01',   69.98, 'pending');

-- ORDER ITEMS (linking orders to products)
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
  (1, 1, 1,  999.99),   -- Order 1: iPhone 15
  (1, 6, 1,  249.99),   -- Order 1: AirPods Pro        → total: 1249.98 ✓
  (2, 2, 1,  849.99),   -- Order 2: Samsung Galaxy S24 → total:  849.99 ✓
  (3, 3, 1, 1299.99),   -- Order 3: MacBook Pro
  (3, 7, 1,   49.99),   -- Order 3: USB-C Hub          → total: 1349.98 ✓
  (4, 6, 1,  249.99),   -- Order 4: AirPods Pro
  (4, 8, 1,   19.99),   -- Order 4: Phone Case         → total:  269.98 ✓
  (5, 5, 1,  899.99),   -- Order 5: Lenovo ThinkPad    → total:  899.99 ✓
  (6, 7, 1,   49.99),   -- Order 6: USB-C Hub
  (6, 8, 1,   19.99);   -- Order 6: Phone Case         → total:   69.98 ✓

-- * TASK 7: Query The Data
SELECT * FROM customers
WHERE join_date >= '2024-06-14';

SELECT * FROM products
WHERE price BETWEEN 100 AND 500;

SELECT * FROM products
WHERE name LIKE 'S%';

SELECT * FROM customers
WHERE city IS NULL;

SELECT * FROM products
ORDER BY price DESC LIMIT 3;

SELECT * FROM orders
WHERE status IN ('pending', 'shipped');

SELECT * FROM employees
WHERE hire_date LIKE '2024-__-__ __:__:__';