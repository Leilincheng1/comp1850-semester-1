-- Email 1
SELECT ROUND(AVG(delivery_fee), 2) AS average_fee FROM orders;
-- The average delivery fee is £2.37.

-- Email 2
SELECT COUNT(*) AS missing_phones FROM customers WHERE NULLIF(TRIM(phone), '') IS NULL;
-- There are 56 customers without a phone number.

-- Email 3
SELECT cuisine, COUNT(*) AS restaurants FROM restaurants GROUP BY cuisine ORDER BY cuisine;
-- Indian and Italian have four restaurants each, and the other eleven cuisines have two each.

-- Email 4
SELECT COUNT(*) AS unassigned_orders FROM orders WHERE driver_id IS NULL;
-- There are 51 orders with no driver assigned.

-- Email 5
WITH volume AS (
    SELECT restaurant_id, COUNT(*) AS n FROM orders GROUP BY restaurant_id
)
SELECT restaurant_id, n FROM volume WHERE n = (SELECT MAX(n) FROM volume);
-- Restaurant 1 has the most orders, with 200.

-- Email 6
SELECT MAX(n) AS most_deliveries FROM (
    SELECT COUNT(*) AS n FROM orders WHERE driver_id IS NOT NULL AND status = 'delivered'
    GROUP BY driver_id
);
-- The busiest driver has delivered 87 orders.

-- Email 7
WITH ratings AS (
    SELECT rating, COUNT(*) AS n FROM reviews WHERE rating IS NOT NULL GROUP BY rating
)
SELECT rating, n FROM ratings WHERE n = (SELECT MAX(n) FROM ratings);
-- Five stars is the most common rating, appearing in 158 reviews.

-- Email 8
SELECT cuisine, COUNT(*) AS restaurants FROM restaurants GROUP BY cuisine
HAVING COUNT(*) > 3 ORDER BY restaurants DESC, cuisine;
-- Indian and Italian each have four restaurants and are the only cuisines above three.

-- Email 9
WITH menus AS (
    SELECT r.restaurant_id, r.name, COUNT(m.item_id) AS items
    FROM restaurants AS r LEFT JOIN menu_items AS m ON m.restaurant_id = r.restaurant_id
    GROUP BY r.restaurant_id
)
SELECT name, items FROM menus WHERE items = (SELECT MIN(items) FROM menus) ORDER BY name;
-- Every restaurant has a menu, and the nine restaurants listed above tie for the smallest with eight items each.

-- Email 10
-- Each customer row has a single referred_by field, so it can record at most one referrer.
WITH referrals AS (
    SELECT referred_by, COUNT(*) AS n FROM customers WHERE referred_by IS NOT NULL
    GROUP BY referred_by
)
SELECT c.name, n FROM referrals JOIN customers AS c ON c.customer_id = referrals.referred_by
WHERE n = (SELECT MAX(n) FROM referrals);
-- Each customer can record only one referrer, and Fatima Green and Poppy Fischer share the lead with two referrals each.
