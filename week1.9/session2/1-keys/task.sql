.headers on
.mode column

.tables

.schema table_name

-- Identify primary keys (including both parts of the order_items key).
SELECT t.name AS table_name, p.name AS key_column, p.pk AS key_position
FROM sqlite_schema AS t JOIN pragma_table_info(t.name) AS p
WHERE t.type = 'table' AND p.pk > 0 ORDER BY t.name, p.pk;

-- Match each foreign key to its referenced primary key.
SELECT t.name AS child_table, f."from" AS child_column, f."table" AS parent_table, f."to" AS parent_column
FROM sqlite_schema AS t JOIN pragma_foreign_key_list(t.name) AS f
WHERE t.type = 'table' ORDER BY t.name, f.id;
