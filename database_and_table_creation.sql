
-- =========================================================
-- PROJECT: INVENTORY MANAGEMENT SYSTEM
-- DATABASE: MySQL
-- FILE: 01_database_tables.sql
-- DESCRIPTION: Database and table creation
-- =========================================================

-- 1. Create Database

CREATE DATABASE IF NOT EXISTS inventory_management_system;

USE inventory_management_system;


-- 2. Create Customers Table

CREATE TABLE IF NOT EXISTS customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    registration_date DATE
);


-- 3. Create Products Table

CREATE TABLE IF NOT EXISTS products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    product_category VARCHAR(50) NOT NULL,
    product_price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,

    CONSTRAINT chk_product_price
    CHECK (product_price >= 0),

    CONSTRAINT chk_product_stock
    CHECK (stock >= 0)
);


-- 4. Create Orders Table

CREATE TABLE IF NOT EXISTS orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    order_date DATE NOT NULL,
    quantity INT NOT NULL,
    status VARCHAR(30) DEFAULT 'pending',

    CONSTRAINT chk_order_quantity
    CHECK (quantity > 0),

    CONSTRAINT fk_orders_customers
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),

    CONSTRAINT fk_orders_products
    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);


-- =========================================================
-- END OF DATABASE AND TABLE CREATION
-- =========================================================
