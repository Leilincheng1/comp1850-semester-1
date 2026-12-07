.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

PRAGMA foreign_keys = ON;

-- Create an order and its line item as one unit, then undo the demonstration.
BEGIN;
INSERT INTO orders (customer_id, restaurant_id) VALUES (12, 3);
INSERT INTO order_items (order_id, item_id, quantity)
SELECT last_insert_rowid(), MIN(item_id), 2 FROM menu_items WHERE restaurant_id = 3;
SELECT o.order_id, i.item_id, i.quantity FROM orders AS o
JOIN order_items AS i ON i.order_id = o.order_id
WHERE o.order_id = (SELECT MAX(order_id) FROM orders);
ROLLBACK;
