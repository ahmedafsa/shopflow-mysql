# 🛒 ShopFlow — MySQL E-Commerce Database Project

## About This Project

This project is the final hands-on implementation of my self-study through a **MySQL crash course** covering 29 topics — from basic table creation all the way to stored procedures, triggers, and indexes.

Instead of just taking notes, I built a real, fully functional database from scratch for a fictional electronics store called **ShopFlow**. Every task in this project was designed to apply a specific concept from the course in a practical, progressive way — each phase builds directly on top of the previous one.

By the end of this project the database has:

- A fully normalized schema with 5 related tables
- Constraints, foreign keys, and referential integrity rules
- Sample data, queries, joins, views, and aggregation reports
- Automated salary calculation via triggers
- Reusable stored procedures
- Performance indexes

> This project covers everything taught in the crash course: `CREATE/ALTER TABLE`, `INSERT`, `SELECT`, `WHERE`, `UPDATE`, `DELETE`, `ROLLBACK`, `COMMIT`, `JOIN`, `GROUP BY`, `HAVING`, `ROLLUP`, `UNION`, `SUBQUERIES`, `VIEWS`, `INDEXES`, `STORED PROCEDURES`, and `TRIGGERS`.

---

## Database Schema

```
customers ──< orders ──< order_items >── products
employees (self-referencing via manager_id)
```

---

## 📁 Project Structure

```
shopflow-mysql/
│
├── README.md
└── sql/
    ├── phase_1.sql
    ├── phase_2.sql
    ├── phase_3.sql
    ├── phase_4.sql
    ├── phase_5.sql
    ├── phase_6.sql
    ├── phase_7.sql
    └── final_challenge.sql
```

---

## Phase 1 — Foundation

> Covers: `CREATE TABLE`, `ALTER TABLE`, Data Types

- [x] **Task 1 — Create the core tables**

  Create these 5 tables with appropriate column names and data types (no constraints yet):

  | Table         | Columns                                                             |
  | ------------- | ------------------------------------------------------------------- |
  | `customers`   | id, first_name, last_name, email, phone, join_date                  |
  | `products`    | id, name, category, price, stock_quantity                           |
  | `employees`   | id, first_name, last_name, job_title, hourly_pay, hire_date, salary |
  | `orders`      | id, customer_id, order_date, total_amount, status                   |
  | `order_items` | id, order_id, product_id, quantity, unit_price                      |

- [x] **Task 2 — Restructure the tables**

  After reviewing the design, make these changes using `ALTER TABLE`:
  - Add a `city` column to `customers`
  - Rename `stock_quantity` to `stock` in `products`
  - Change `phone` in `customers` to `VARCHAR(15)`
  - Move `email` to appear right after `last_name` in `customers`
  - Drop the `phone` column from `customers` entirely

---

## Phase 2 — Constraints & Integrity

> Covers: `PRIMARY KEY`, `AUTO_INCREMENT`, `UNIQUE`, `NOT NULL`, `CHECK`, `DEFAULT`, `FOREIGN KEY`

- [x] **Task 3 — Add primary keys and auto-increment**

  Set a `PRIMARY KEY` + `AUTO_INCREMENT` on the `id` column of every table.

- [x] **Task 4 — Add column constraints**

  | Column                 | Constraint                                   |
  | ---------------------- | -------------------------------------------- |
  | `customers.email`      | `UNIQUE` + `NOT NULL`                        |
  | `products.price`       | `CHECK (price > 0)` named `chk_price`        |
  | `employees.hourly_pay` | `CHECK (hourly_pay >= 10)` + `DEFAULT 15.00` |
  | `orders.status`        | `DEFAULT 'pending'`                          |
  | `products.stock`       | `CHECK (stock >= 0)` + `NOT NULL`            |

- [x] **Task 5 — Link the tables with foreign keys**

  Add named foreign key constraints:
  - `orders.customer_id` → references `customers(id)`
  - `order_items.order_id` → references `orders(id)` with `ON DELETE CASCADE`
  - `order_items.product_id` → references `products(id)` with `ON DELETE SET NULL`

  > 💡 **Think about it:** Why does `order_items → orders` use `CASCADE` but `order_items → products` uses `SET NULL`?  
  > Because if an order is deleted, its items are meaningless and should be deleted too. But if a product is deleted, the order item record (for historical/reporting purposes) should remain — just with a NULL product reference.

---

## Phase 3 — Populating & Querying Data

> Covers: `INSERT`, `SELECT`, `WHERE`, Logical Operators, Wildcards, `ORDER BY`, `LIMIT`

- [x] **Task 6 — Insert sample data**
  - 6 customers — leave `city` as `NULL` for 2 of them
  - 8 products across 3 categories (Phones, Laptops, Accessories)
  - 5 employees with different job titles and pay rates
  - 6 orders linked to real customer IDs
  - Order items linking each order to its products

- [x] **Task 7 — Query the data**

  Write `SELECT` queries for each of the following:
  - All customers who joined after a specific date
  - All products with price between 100 and 500 using `BETWEEN`
  - Products whose name starts with `"S"` using `LIKE`
  - Customers whose `city` is `NULL`
  - The 3 most expensive products
  - Orders with status of either `'pending'` or `'shipped'` using `IN`
  - Employees hired in 2024 using a wildcard on `hire_date`

---

## Phase 4 — Updating, Deleting & Transactions

> Covers: `UPDATE`, `DELETE`, `ROLLBACK`, `COMMIT`

- [x] **Task 8 — Update records**
  - Increase price of all products in the `"Accessories"` category by 10%
  - Set a specific order's status to `'delivered'`
  - Set `city` to `'Cairo'` for all customers where it is `NULL`

- [x] **Task 9 — Practice safe deletes with transactions**
  1. Turn off `AUTOCOMMIT`
  2. `COMMIT` a safe checkpoint
  3. Delete a customer who has no orders
  4. Try deleting a customer who **has** orders — observe the FK error
  5. `ROLLBACK` to undo the test deletes
  6. Re-`COMMIT` when satisfied

---

## Phase 5 — Aggregation & Reporting

> Covers: Aggregate Functions, `GROUP BY`, `HAVING`, `ROLLUP`, `ORDER BY`, `LIMIT`, Subqueries

- [x] **Task 10 — Aggregate queries**
  - Total revenue from all orders using `SUM`
  - Average product price per category using `AVG` + `GROUP BY`
  - Number of orders per customer — only customers with more than 1 order using `HAVING`
  - The highest and lowest priced product using `MAX` / `MIN`
  - Full name of every employee using `CONCAT`

- [x] **Task 11 — ROLLUP report**

  Generate a sales summary showing total order amount grouped by `status`, with a grand total row at the bottom using `WITH ROLLUP`. Use `COALESCE` to label the grand total row.

- [x] **Task 12 — Subquery challenge**
  - Find all products priced above the average product price
  - Find all customers who have placed at least one order using a subquery in `WHERE`

---

## Phase 6 — Joins & Views

> Covers: `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `SELF JOIN`, `VIEW`, `UNION`

- [x] **Task 13 — JOIN queries**
  - `INNER JOIN` orders with customers to show each order alongside the customer's full name
  - `LEFT JOIN` customers with orders to find customers who have **never** placed an order
  - `INNER JOIN` order_items with products to show what products are in each order and their unit prices
  - Three-table JOIN combining orders + order_items + products in one query

- [x] **Task 14 — SELF JOIN**

  Add a `manager_id` column to `employees` that references `employees(id)`. Assign a manager to each employee. Write a `SELF JOIN` query to display each employee alongside their manager's full name.

- [x] **Task 15 — Views**

  Create the following views:

  | View                     | Description                                            |
  | ------------------------ | ------------------------------------------------------ |
  | `customer_order_summary` | Customer full name + total orders + total amount spent |
  | `low_stock_products`     | All products where `stock < 5`                         |
  | `active_orders`          | All orders where status is not `'delivered'`           |

  Query each view. Then update a product's stock value and verify that `low_stock_products` reflects the change automatically.

- [x] **Task 16 — UNION**

  Write a query that lists the full names of everyone in the database — both customers and employees — with a `'Customer'` / `'Employee'` label column, combined using `UNION`.

---

## Phase 7 — Performance & Automation

> Covers: `INDEX`, Stored Procedures, Triggers

- [x] **Task 17 — Indexes**
  - Create a single-column index on `customers.last_name`
  - Create a composite index on `(last_name, first_name)`
  - Run `SHOW INDEXES FROM customers` to confirm
  - Test a search query on `last_name` — reflect on how this would scale with millions of rows
  - Drop the single-column index (keep the composite one)

- [x] **Task 18 — Stored Procedures**

  | Procedure                                                   | Description                                                         |
  | ----------------------------------------------------------- | ------------------------------------------------------------------- |
  | `get_all_orders()`                                          | Returns all orders with customer names using a JOIN                 |
  | `find_customer_orders(IN cust_id INT)`                      | Returns all orders for a given customer ID                          |
  | `apply_discount(IN catg VARCHAR(50), IN disc DECIMAL(5,2))` | Reduces price of all products in a category by the given percentage |

- [x] **Task 19 — Triggers**
  - `before_insert_employee` — auto-calculates `salary = hourly_pay * 2080` on `INSERT`
  - `before_update_employee` — recalculates `salary` whenever `hourly_pay` is updated
  - Test both triggers by inserting a new employee and then updating their hourly pay
  - **Bonus:** Create an `orders_log` table and write an `AFTER INSERT` trigger on `orders` that logs the new order's id, customer id, and timestamp

---

## 🏁 Final Challenge

Write a **single query** using `JOIN`, `GROUP BY`, `ORDER BY`, and `LIMIT` that answers:

> _"Who are the top 3 customers by total amount spent, and what is their order count?"_

---

## Concepts Covered

| Phase | Topics                                                                                   |
| ----- | ---------------------------------------------------------------------------------------- |
| 1     | `CREATE TABLE`, `ALTER TABLE`, data types                                                |
| 2     | `PRIMARY KEY`, `AUTO_INCREMENT`, `UNIQUE`, `NOT NULL`, `CHECK`, `DEFAULT`, `FOREIGN KEY` |
| 3     | `INSERT`, `SELECT`, `WHERE`, `BETWEEN`, `IN`, `LIKE`, `ORDER BY`, `LIMIT`                |
| 4     | `UPDATE`, `DELETE`, `COMMIT`, `ROLLBACK`, transactions                                   |
| 5     | `COUNT`, `SUM`, `AVG`, `MAX`, `MIN`, `GROUP BY`, `HAVING`, `ROLLUP`, subqueries          |
| 6     | `INNER JOIN`, `LEFT JOIN`, `SELF JOIN`, `VIEW`, `UNION`                                  |
| 7     | `INDEX`, stored procedures, triggers                                                     |
