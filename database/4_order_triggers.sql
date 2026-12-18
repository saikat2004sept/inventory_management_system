
-- =========================================================
-- PROJECT: INVENTORY MANAGEMENT SYSTEM
-- DATABASE: MySQL
-- FILE: 04_order_triggers.sql
-- DESCRIPTION: Order validation and inventory management
-- =========================================================

USE inventory_management_system;


-- =========================================================
-- 1. VALIDATE ORDER STOCK
-- Checks whether sufficient stock is available
-- =========================================================

DELIMITER //

CREATE TRIGGER validate_order_stock
BEFORE INSERT ON orders
FOR EACH ROW
BEGIN
    DECLARE available_stock INT;

    SELECT stock INTO available_stock
    FROM products
    WHERE product_id = NEW.product_id;

    IF NEW.quantity <= 0 OR NEW.quantity > available_stock THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid order quantity or insufficient stock';

    END IF;

END //

DELIMITER ;


-- =========================================================
-- 2. REDUCE PRODUCT STOCK
-- Automatically deducts stock after inserting an order
-- =========================================================

DELIMITER //

CREATE TRIGGER reduce_product_stock
AFTER INSERT ON orders
FOR EACH ROW
BEGIN
    DECLARE ordered_quantity INT;

    SET ordered_quantity = NEW.quantity;

    UPDATE products
    SET stock = stock - ordered_quantity
    WHERE product_id = NEW.product_id;

END //

DELIMITER ;


-- =========================================================
-- 3. RESTORE STOCK AFTER ORDER DELETION
-- Restores stock and records deleted order information
-- =========================================================

DELIMITER //

CREATE TRIGGER restore_stock_after_order_delete
AFTER DELETE ON orders
FOR EACH ROW
BEGIN

    UPDATE products
    SET stock = stock + OLD.quantity
    WHERE product_id = OLD.product_id;


    INSERT INTO order_deletion_log (
        order_deletion_product_id,
        order_deletion_order_id,
        order_deletion_quantity,
        order_deletion_status,
        order_date
    )
    VALUES (
        OLD.product_id,
        OLD.order_id,
        OLD.quantity,
        OLD.status,
        OLD.order_date
    );

END //

DELIMITER ;


-- =========================================================
-- END OF ORDER TRIGGERS
-- =========================================================
