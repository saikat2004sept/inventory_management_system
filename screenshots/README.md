# Inventory Management System – Screenshot Documentation

This folder contains visual demonstrations of my MySQL Inventory Management System. The screenshots explain the database structure, order processing, automatic inventory management, trigger validation, and audit logging.

## 1. Database and Table Creation

### 1.1 Database Structure

The database contains six tables: customers, products, orders, product_stock_history, log_delete_history, and order_deletion_log.

![Database Tables](1_table_database_creation_screenshots/database_tables.png)

[Open Original PNG](1_table_database_creation_screenshots/database_tables.png)

### 1.2 Order Table and Triggers

This screenshot shows the orders table and the triggers implemented to automate order-related inventory operations.

![Order Table Triggers](1_table_database_creation_screenshots/order_table_triggers.png)

[Open Original PNG](1_table_database_creation_screenshots/order_table_triggers.png)

### 1.3 Product Table and Triggers

This screenshot demonstrates the products table and its associated triggers for product validation, stock tracking, and deletion management.

![Product Table Triggers](1_table_database_creation_screenshots/product_table_triggers.png)

[Open Original PNG](1_table_database_creation_screenshots/product_table_triggers.png)

---

## 2. Trigger Functionality Demonstration

### 2.1 Initial Product Stock

After inserting sample customer and product records, the products table displays the initial available stock quantities.

![Initial Product Stock](triggers_functioning_check/1_initial_product_stocks.png)

[Open Original PNG](triggers_functioning_check/1_initial_product_stocks.png)

### 2.2 Orders Placed

After placing orders, the order details are inserted into the orders table, including customer ID, product ID, order date, quantity, and status.

![Orders Placed](triggers_functioning_check/2_orders_placed.png)

[Open Original PNG](triggers_functioning_check/2_orders_placed.png)

### 2.3 Automatic Stock Maintenance

An AFTER INSERT trigger automatically deducts the ordered quantity from the available product stock whenever a new order is placed.

![Automatic Stock Maintenance](triggers_functioning_check/3_automatic_stock_maintainance%20.png)

[Open Original PNG](triggers_functioning_check/3_automatic_stock_maintainance%20.png)

### 2.4 Trigger Validation

Validation triggers prevent invalid operations, such as inserting products with negative prices and placing orders with invalid quantities or insufficient stock.

![Trigger Validation](triggers_functioning_check/4_trigger_validation.png)

[Open Original PNG](triggers_functioning_check/4_trigger_validation.png)

---

## 3. Audit Table Demonstration

Audit tables maintain historical records of important changes made to the database.

### 3.1 Product Stock Before Update

This screenshot shows the product's stock quantity before performing an update operation.

![Stock Before Update](3_audit_table_demonstration/1_stock_update_before.png)

[Open Original PNG](3_audit_table_demonstration/1_stock_update_before.png)

### 3.2 Product Stock Update Audit Log

After updating product stock, the stock tracking trigger records the previous stock quantity, new stock quantity, and timestamp in the product_stock_history table.

![Stock Update Audit Log](3_audit_table_demonstration/2_stock_update_audit_log.png)

[Open Original PNG](3_audit_table_demonstration/2_stock_update_audit_log.png)

### 3.3 Product Before Deletion

The system prevents product deletion while stock is available. For this demonstration, a separate test product was used after setting its stock quantity to zero.

![Product Before Deletion](3_audit_table_demonstration/3_product_before_deletion.png)

[Open Original PNG](3_audit_table_demonstration/3_product_before_deletion.png)

### 3.4 Product Deletion Audit Log

After deleting the test product, the deletion trigger records the deleted product's details in the log_delete_history table.

![Product Deletion Audit Log](3_audit_table_demonstration/4_product_deletion_audit_log.png)

[Open Original PNG](3_audit_table_demonstration/4_product_deletion_audit_log.png)

---

## Conclusion

These screenshots demonstrate the practical implementation of database management, SQL triggers, automatic inventory updates, validation, and audit logging in MySQL.
