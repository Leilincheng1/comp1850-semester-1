.headers on
.mode column

-- Write your sql for each task here - you can use comment (start with --) to add notes or number them. Remember your ; at the end of each query!
-- with multiple queries in the file, sql will run then one after the other and print them all out, so I recommend testing after each one.

-- To see all the tables in a database
.tables

-- To see the attributes belonging to each table
.schema customers

-- And to see a count of the total number of tuples
SELECT COUNT(*) as Cardinality FROM customers;

-- Degree counts attributes, while cardinality counts rows in the current data.
WITH counts(table_name, cardinality) AS (
    SELECT 'customers', COUNT(*) FROM customers UNION ALL
    SELECT 'drivers', COUNT(*) FROM drivers UNION ALL
    SELECT 'restaurants', COUNT(*) FROM restaurants UNION ALL
    SELECT 'menu_items', COUNT(*) FROM menu_items UNION ALL
    SELECT 'orders', COUNT(*) FROM orders UNION ALL
    SELECT 'order_items', COUNT(*) FROM order_items UNION ALL
    SELECT 'reviews', COUNT(*) FROM reviews
)
SELECT table_name, (SELECT COUNT(*) FROM pragma_table_info(table_name)) AS degree, cardinality
FROM counts ORDER BY table_name;
