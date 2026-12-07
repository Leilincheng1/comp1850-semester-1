.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

-- YOU SHOULD RUN ANY 'UPDATES' AS SELECTS FIRST - it's very easy to accidentally update more than you intended..

BEGIN;

SELECT customer_id, postcode, UPPER(TRIM(postcode)) AS cleaned FROM customers
WHERE postcode <> UPPER(TRIM(postcode));
UPDATE customers SET postcode = UPPER(TRIM(postcode)) WHERE postcode <> UPPER(TRIM(postcode));

SELECT restaurant_id, postcode, UPPER(TRIM(postcode)) AS cleaned FROM restaurants
WHERE postcode <> UPPER(TRIM(postcode));
UPDATE restaurants SET postcode = UPPER(TRIM(postcode)) WHERE postcode <> UPPER(TRIM(postcode));

-- Inspect each distinct spelling before standardising the cuisine labels.
SELECT DISTINCT cuisine, UPPER(SUBSTR(TRIM(cuisine), 1, 1)) || LOWER(SUBSTR(TRIM(cuisine), 2)) AS cleaned
FROM restaurants WHERE cuisine <> UPPER(SUBSTR(TRIM(cuisine), 1, 1)) || LOWER(SUBSTR(TRIM(cuisine), 2));
UPDATE restaurants SET cuisine = UPPER(SUBSTR(TRIM(cuisine), 1, 1)) || LOWER(SUBSTR(TRIM(cuisine), 2))
WHERE cuisine <> UPPER(SUBSTR(TRIM(cuisine), 1, 1)) || LOWER(SUBSTR(TRIM(cuisine), 2));
COMMIT;

-- Flag possible duplicates for review, retaining their linked orders and menu items.
SELECT name, postcode, COUNT(*) AS records FROM restaurants GROUP BY name, postcode HAVING COUNT(*) > 1;
SELECT order_id FROM orders WHERE delivery_fee IS NULL;
