
-- =========================================================
-- PROJECT: INVENTORY MANAGEMENT SYSTEM
-- DATABASE: MySQL
-- FILE: 03_product_triggers.sql
-- DESCRIPTION: Product validation and audit triggers
-- =========================================================

USE inventory_management_system;


-- =========================================================
-- 1. VALIDATE PRODUCT INSERT
-- Prevents negative product prices and stock values
-- =========================================================

DELIMITER //

CREATE TRIGGER validate_product_insert
BEFORE INSERT ON products
FOR EACH ROW
BEGIN
    IF NEW.product_price < 0 OR NEW.stock < 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Product price or stock cannot be negative';

    END IF;
END //

DELIMITER ;


-- =========================================================
-- 2. VALIDATE PRODUCT UPDATE
-- Prevents invalid price and stock updates
-- =========================================================

DELIMITER //

CREATE TRIGGER validate_product_update
BEFORE UPDATE ON products
FOR EACH ROW
BEGIN
    IF NEW.product_price < 0 OR NEW.stock < 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid product price or stock update';

    END IF;
END //

DELIMITER ;


-- =========================================================
-- 3. TRACK PRODUCT STOCK CHANGES
-- Records old and new stock whenever stock is updated
-- =========================================================

DELIMITER //

CREATE TRIGGER track_product_stock
AFTER UPDATE ON products
FOR EACH ROW
BEGIN
    IF OLD.stock <> NEW.stock THEN

        INSERT INTO product_stock_history (
            product_id,
            product_name,
            old_stock,
            new_stock
        )
        VALUES (
            NEW.product_id,
            NEW.product_name,
            OLD.stock,
            NEW.stock
        );

    END IF;
END //

DELIMITER ;


-- =========================================================
-- 4. PREVENT PRODUCT DELETION
-- Prevents deletion when available stock is greater than zero
-- =========================================================

DELIMITER //

CREATE TRIGGER prevent_product_delete
BEFORE DELETE ON products
FOR EACH ROW
BEGIN
    IF OLD.stock > 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot delete product with available stock';

    END IF;
END //

DELIMITER ;


-- =========================================================
-- 5. LOG PRODUCT DELETION
-- Records deleted product details in the audit table
-- =========================================================

DELIMITER //

CREATE TRIGGER log_product_deletion
AFTER DELETE ON products
FOR EACH ROW
BEGIN

    INSERT INTO log_delete_history (
        deleted_product_id,
        deleted_product_name,
        deleted_product_price
    )
    VALUES (
        OLD.product_id,
        OLD.product_name,
        OLD.product_price
    );

END //

DELIMITER ;


-- =========================================================
-- END OF PRODUCT TRIGGERS
-- =========================================================
