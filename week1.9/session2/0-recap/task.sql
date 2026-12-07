.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

SELECT name, price FROM menu_items WHERE is_vegetarian = 1 AND price <= 8
ORDER BY price, name LIMIT 5;
