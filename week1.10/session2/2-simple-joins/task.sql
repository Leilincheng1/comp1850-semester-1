-- How many loyalty account holders are there in each tier? Show the tier and the count.
SELECT tier, COUNT(*) AS accounts FROM loyalty_accounts GROUP BY tier;

-- Show each order's ID next to the name of the restaurant it came from.
SELECT o.order_id, r.name FROM orders AS o
JOIN restaurants AS r ON r.restaurant_id = o.restaurant_id;

-- Show each menu item's name next to its restaurant's name.
SELECT m.name, r.name FROM menu_items AS m
JOIN restaurants AS r ON r.restaurant_id = m.restaurant_id;

-- Show each loyalty account's tier next to the customer's name.
SELECT a.tier, c.name FROM loyalty_accounts AS a
JOIN customers AS c ON c.customer_id = a.customer_id;

-- List all orders from Italian restaurants, newest first.
SELECT o.* FROM orders AS o
JOIN restaurants AS r ON r.restaurant_id = o.restaurant_id
WHERE r.cuisine = 'Italian' ORDER BY o.order_time DESC, o.order_id DESC;

-- Show every reward transaction with the reward's name instead of its ID.
SELECT t.order_id, r.name, t.points_cost FROM reward_transactions AS t
JOIN rewards AS r ON r.reward_id = t.reward_id;

-- How many menu items does each restaurant offer? Show the restaurant's name.
SELECT r.name, COUNT(m.item_id) AS items FROM restaurants AS r
LEFT JOIN menu_items AS m ON m.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_id;

-- How many orders has each driver delivered? Show the driver's name, busiest first.
SELECT d.name, COUNT(o.order_id) AS deliveries FROM drivers AS d
LEFT JOIN orders AS o ON o.driver_id = d.driver_id AND o.status = 'delivered'
GROUP BY d.driver_id ORDER BY deliveries DESC, d.name;

-- Which reward has been used the most? Show its name.
WITH uses AS (
    SELECT reward_id, COUNT(*) AS n FROM reward_transactions GROUP BY reward_id
)
SELECT r.name FROM rewards AS r JOIN uses ON uses.reward_id = r.reward_id
WHERE n = (SELECT MAX(n) FROM uses);

-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.
SELECT r.name, ROUND(AVG(v.rating), 1) AS average_rating
FROM restaurants AS r LEFT JOIN orders AS o ON o.restaurant_id = r.restaurant_id
LEFT JOIN reviews AS v ON v.order_id = o.order_id
GROUP BY r.restaurant_id;
