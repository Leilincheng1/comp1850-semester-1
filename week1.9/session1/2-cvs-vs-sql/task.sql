-- Count orders, rather than individual dish rows in the export.
SELECT COUNT(*) AS italian_orders FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN restaurants AS r ON r.restaurant_id = o.restaurant_id
WHERE c.name = 'Amara Okafor' AND r.cuisine = 'Italian';

-- The restaurant address is stored once in the relational database.
BEGIN;
SELECT restaurant_id, name, postcode FROM restaurants WHERE name = 'Bella Napoli';
UPDATE restaurants SET postcode = 'LS6 3QR' WHERE name = 'Bella Napoli';
SELECT restaurant_id, name, postcode FROM restaurants WHERE name = 'Bella Napoli';
ROLLBACK;
