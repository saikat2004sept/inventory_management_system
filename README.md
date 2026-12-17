# Inventory Management System Using MySQL

## Project Overview

The Inventory Management System is a database-driven project developed using MySQL to manage products, customers, orders, and inventory stock.

The primary objective of this project is to maintain data integrity, automate inventory operations, validate business rules, and maintain audit records using SQL triggers.

## Objectives

- Design a relational database for inventory management.
- Maintain relationships between customers, products, and orders.
- Implement automated stock management.
- Prevent invalid product and order operations.
- Maintain stock history and deletion audit logs.

## Technologies Used

- MySQL
- SQL
- Database Triggers
- Primary Keys and Foreign Keys
- Constraints
- DDL and DML Operations

## Database Tables

| Table | Purpose |
|---|---|
| customers | Stores customer information |
| products | Stores product details and available stock |
| orders | Stores customer orders |
| product_stock_history | Tracks changes in product stock |
| log_delete_history | Records product deletion history |
| order_deletion_log | Maintains deleted order records |

## Key Features

### 1. Data Validation
- Prevents negative product prices.
- Prevents negative stock values.
- Validates order quantities.
- Prevents orders exceeding available inventory.

### 2. Automated Inventory Management
- Automatically deducts product stock when an eligible order is placed.
- Restores stock when an eligible order is deleted.

### 3. Audit Management
- Tracks changes in product stock.
- Maintains records of deleted products.
- Maintains records of deleted orders.

### 4. SQL Triggers
Implemented BEFORE INSERT, BEFORE UPDATE, BEFORE DELETE, AFTER INSERT, AFTER UPDATE, and AFTER DELETE triggers to automate database operations.

## Project Structure

See the database and documentation folders for the SQL scripts, sample data, testing queries, and database diagram.

## How to Run

1. Install MySQL Server.
2. Clone or download this repository.
3. Execute the SQL scripts in the numbered order.
4. Run the testing queries to verify trigger functionality.

## Learning Outcomes

Through this project, I gained practical experience in:

- Relational database design.
- Implementing SQL triggers.
- Maintaining referential integrity.
- Automating inventory operations.
- Creating audit tables.
- Validating database operations.

## Future Improvements

- Implement transaction management.
- Improve concurrency handling during stock updates.
- Add order status management.
- Develop stored procedures for inventory reports.
- Add analytical SQL queries for inventory insights.

---

**Project Type:** SQL Database Project

**Author:** Saikat Ghosh 
