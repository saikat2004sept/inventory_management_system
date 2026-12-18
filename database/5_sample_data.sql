
-- =========================================================
-- PROJECT: INVENTORY MANAGEMENT SYSTEM
-- DATABASE: MySQL
-- FILE: 05_insert_sample_data.sql
-- DESCRIPTION: Inserting sample customers, products and orders
-- =========================================================

USE inventory_management_system;


-- =========================================================
-- 1. INSERT SAMPLE CUSTOMERS
-- =========================================================

INSERT INTO customers
(customer_id, customer_name, city, registration_date)
VALUES
(1, 'Rahul Sharma', 'Kolkata', '2024-01-15'),
(2, 'Priya Das', 'Mumbai', '2024-02-20'),
(3, 'Amit Roy', 'Delhi', '2024-03-10'),
(4, 'Sneha Patel', 'Bangalore', '2024-04-05'),
(5, 'Arjun Singh', 'Chennai', '2024-05-12'),
(6, 'Neha Gupta', 'Kolkata', '2024-06-18'),
(7, 'Rohan Mehta', 'Mumbai', '2024-07-22'),
(8, 'Ananya Bose', 'Delhi', '2024-08-14');


-- =========================================================
-- 2. INSERT SAMPLE PRODUCTS
-- =========================================================

INSERT INTO products
(product_id, product_name, product_category, product_price, stock)
VALUES
(101, 'Laptop', 'Electronics', 55000.00, 100),
(102, 'Smartphone', 'Electronics', 25000.00, 80),
(103, 'Keyboard', 'Accessories', 1500.00, 120),
(104, 'Mouse', 'Accessories', 800.00, 150),
(105, 'Monitor', 'Electronics', 12000.00, 60),
(106, 'Office Chair', 'Furniture', 7500.00, 40),
(107, 'Desk', 'Furniture', 9500.00, 35),
(108, 'Headphones', 'Accessories', 2500.00, 90),
(109, 'Printer', 'Electronics', 18000.00, 25),
(110, 'Webcam', 'Accessories', 3500.00, 50);


-- =========================================================
-- 3. INSERT SAMPLE ORDERS
-- NOTE:
-- The AFTER INSERT trigger automatically deducts stock.
-- =========================================================

INSERT INTO orders
(order_id, customer_id, product_id, order_date, quantity, status)
VALUES
(1001, 1, 101, '2026-01-05', 2, 'pending'),
(1002, 2, 102, '2026-01-08', 3, 'pending'),
(1003, 3, 103, '2026-01-10', 5, 'delivered'),
(1004, 4, 104, '2026-01-12', 4, 'delivered'),
(1005, 5, 105, '2026-01-15', 2, 'pending'),
(1006, 6, 106, '2026-01-18', 3, 'delivered'),
(1007, 7, 107, '2026-01-20', 2, 'pending'),
(1008, 8, 108, '2026-01-22', 4, 'delivered'),
(1009, 1, 109, '2026-01-25', 1, 'pending'),
(1010, 2, 110, '2026-01-28', 3, 'delivered');



