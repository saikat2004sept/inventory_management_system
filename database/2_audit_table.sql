
-- =========================================================
-- PROJECT: INVENTORY MANAGEMENT SYSTEM
-- DATABASE: MySQL
-- FILE: 02_audit_tables.sql
-- DESCRIPTION: Creation of audit and history tables
-- =========================================================

USE inventory_management_system;


-- 1. Product Stock History Table

CREATE TABLE IF NOT EXISTS product_stock_history (
    history_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    old_stock INT NOT NULL,
    new_stock INT NOT NULL,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- 2. Product Deletion Log Table

CREATE TABLE IF NOT EXISTS log_delete_history (
    deletion_id INT AUTO_INCREMENT PRIMARY KEY,
    deleted_product_id INT NOT NULL,
    deleted_product_name VARCHAR(100) NOT NULL,
    deleted_product_price DECIMAL(10,2) NOT NULL,
    deletion_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- 3. Order Deletion Log Table

CREATE TABLE IF NOT EXISTS order_deletion_log (
    order_deletion_id INT AUTO_INCREMENT PRIMARY KEY,
    order_deletion_product_id INT NOT NULL,
    order_deletion_order_id INT NOT NULL,
    order_deletion_quantity INT NOT NULL,
    order_deletion_status VARCHAR(30),
    order_date DATE,
    deleted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- =========================================================
-- END OF AUDIT TABLE CREATION
-- =========================================================
