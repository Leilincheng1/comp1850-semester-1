-- To un-comment the later tasks remove /* and */.


-- 1
SELECT o.restaurant_id, r.name
FROM orders o
JOIN restaurants r
  ON o.restaurant_id = r.restaurant_id;


-- 2
/*
SELECT o.order_id, d.name
FROM orders o
JOIN drivers d
  ON o.customer_id = d.driver_id;
  */
SELECT o.order_id, d.name FROM orders AS o
LEFT JOIN drivers AS d ON o.driver_id = d.driver_id;

-- 3
/*
SELECT o.order_id, c.name
FROM orders o
JOIN customers c;
*/
SELECT o.order_id, c.name FROM orders AS o
JOIN customers AS c ON o.customer_id = c.customer_id;


-- 4
/*
SELECT o.order_id, m.name
FROM orders o
JOIN menu_items m
  ON o.order_id = m.item_id;
  */
SELECT oi.order_id, m.name FROM order_items AS oi
JOIN menu_items AS m ON m.item_id = oi.item_id;

-- 5
/*
SELECT r.name, COUNT(*)
FROM orders o
JOIN restaurants r
  ON o.restaurant_id = r.restaurant_id;
  */
SELECT r.name, COUNT(o.order_id) AS orders FROM restaurants AS r
LEFT JOIN orders AS o ON o.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_id;
