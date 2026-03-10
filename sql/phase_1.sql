CREATE DATABASE store_db;

USE store_db;

-- * TASK 1: CREATING TABLES
CREATE TABLE customers(
  id INT PRIMARY KEY AUTO_INCREMENT,
  first_name VARCHAR(25) NOT NULL,
  last_name VARCHAR(25) NOT NULL,
  email VARCHAR(50) NOT NULL,
  phone VARCHAR(20) NOT NULL,
  join_date DATE NOT NULL DEFAULT ((CURRENT_DATE()))
);

CREATE TABLE products(
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(25) NOT NULL,
  category VARCHAR(25) NOT NULL,
  price DECIMAL(10,2) NOT NULL DEFAULT 0.0,
  stock_quantity INT NOT NULL DEFAULT 0
);

CREATE TABLE employees(
  id INT PRIMARY KEY AUTO_INCREMENT,
  first_name VARCHAR(25) NOT NULL,
  last_name VARCHAR(25) NOT NULL,
  job_title VARCHAR(25) NOT NULL,
  hourly_pay DECIMAL (7,2) NOT NULL DEFAULT 0.0,
  hire_date DATETIME NOT NULL DEFAULT NOW(),
  salary DECIMAL(10,2)
);

CREATE TABLE orders(
  id INT PRIMARY KEY AUTO_INCREMENT,
  customer_id INT NOT NULL,
  order_date DATE NOT NULL DEFAULT ((CURRENT_DATE())),
  total_amount DECIMAL(10,2) NOT NULL DEFAULT 0.0,
  status VARCHAR(25) NOT NULL DEFAULT 'pending'
);

CREATE TABLE order_items(
  id INT PRIMARY KEY AUTO_INCREMENT,
  order_id INT NOT NULL,
  product_id INT,
  quantity INT NOT NULL DEFAULT 1,
  unit_price DECIMAL(10,2) NOT NULL DEFAULT 0.0
);

-- * TASK 2: RESTRUCTURING
ALTER TABLE customers
ADD COLUMN city VARCHAR(25) NOT NULL;

ALTER TABLE products
RENAME COLUMN stock_quantity TO stock;

ALTER TABLE customers
MODIFY phone VARCHAR(15) NOT NULL;

ALTER TABLE customers
MODIFY email VARCHAR(50) NOT NULL AFTER last_name;

ALTER TABLE customers
DROP COLUMN phone;