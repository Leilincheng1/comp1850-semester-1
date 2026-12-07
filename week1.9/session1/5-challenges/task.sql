.headers on
.mode column

-- Write your sql for each task here - you can use comment (start with --) to add notes or number them. Remember your ; at the end of each query!
-- with multiple queries in the file, sql will run then one after the other and print them all out, so I recommend testing after each one.

-- 1
SELECT * FROM drivers;

-- 2
SELECT name, price FROM menu_items WHERE restaurant_id = 3;

-- 3
SELECT name FROM restaurants WHERE cuisine = 'Indian';

-- 4
SELECT COUNT(*) AS customers FROM customers;

-- 5
SELECT name, restaurant_id, price FROM menu_items
WHERE is_vegetarian = 1 AND price <= 8 ORDER BY price, name;

-- 6
SELECT name, hygiene_rating FROM restaurants WHERE hygiene_rating < 4 ORDER BY hygiene_rating, name;

-- 7. Match the outward postcode exactly. A postal district covers an area:
-- addresses within it may be farther away than a restaurant across its boundary.
SELECT name, postcode, hygiene_rating FROM restaurants
WHERE postcode LIKE 'LS6 %' ORDER BY hygiene_rating DESC, name;

-- 8. A university address does not establish marketing consent.
-- Check each customer's permission and opt-out status before sending.
SELECT name, email, joined_date FROM customers WHERE email LIKE '%@leeds.ac.uk'
ORDER BY joined_date DESC, customer_id;

-- 9
SELECT * FROM orders WHERE status = 'cancelled' ORDER BY order_time DESC, order_id DESC LIMIT 10;

-- 10
SELECT name FROM menu_items WHERE restaurant_id = 4 AND is_vegetarian = 1;
SELECT name, price FROM menu_items WHERE restaurant_id = 4
AND price = (SELECT MAX(price) FROM menu_items WHERE restaurant_id = 4);

-- 11. The order ID locates the case. Customer and restaurant IDs identify who
-- to contact, and the timestamp shows how long the order has been waiting.
SELECT order_id, customer_id, restaurant_id, order_time FROM orders
WHERE status = 'placed' AND order_time >= '2026-10-01' AND order_time < '2026-11-01'
ORDER BY order_time;

-- 12. WHERE belongs before ORDER BY and LIMIT. Without ORDER BY, the first
-- five qualifying rows need not be the cheapest.
SELECT name, price FROM menu_items WHERE is_vegetarian = 1 ORDER BY price, item_id LIMIT 5;

-- 13. The first five tie at 3.50. Offer every dish tied at the minimum.
SELECT name, price FROM menu_items ORDER BY price, item_id LIMIT 1;
SELECT name, price FROM menu_items ORDER BY price, item_id LIMIT 5;
SELECT name, restaurant_id, price FROM menu_items WHERE price = (SELECT MIN(price) FROM menu_items);

-- 14. Compare late demand by weekday, dish and area, and check which
-- restaurants and drivers are available before deciding whether to launch.
SELECT COUNT(CASE WHEN time(order_time) >= '21:00:00' THEN 1 END) AS late_orders,
       COUNT(*) AS all_orders FROM orders;

-- 15. As a restaurant owner, which of my dishes sells the most units on delivered orders?
SELECT m.name, SUM(i.quantity) AS units FROM orders AS o
JOIN order_items AS i ON i.order_id = o.order_id JOIN menu_items AS m ON m.item_id = i.item_id
WHERE o.restaurant_id = 4 AND o.status = 'delivered'
GROUP BY m.item_id ORDER BY units DESC, m.name;
