-- Average price of a menu item and the full price range.
SELECT ROUND(AVG(price), 2) AS average_price, MIN(price) AS cheapest, MAX(price) AS dearest
FROM menu_items;

-- COUNT(column) only counts orders with an assigned driver.
SELECT COUNT(*) AS total_orders, COUNT(driver_id) AS assigned_orders,
       COUNT(*) - COUNT(driver_id) AS unassigned_orders FROM orders;
