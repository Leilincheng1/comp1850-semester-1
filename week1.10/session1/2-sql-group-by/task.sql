-- Count vegetarian dishes at each restaurant that offers them.
SELECT restaurant_id, COUNT(*) AS vegetarian_items FROM menu_items
WHERE is_vegetarian = 1 GROUP BY restaurant_id;

-- Five highest average vegetarian prices among menus with at least three vegetarian dishes.
SELECT restaurant_id, ROUND(AVG(price), 2) AS average_price FROM menu_items
WHERE is_vegetarian = 1 GROUP BY restaurant_id HAVING COUNT(*) >= 3
ORDER BY AVG(price) DESC, restaurant_id LIMIT 5;
