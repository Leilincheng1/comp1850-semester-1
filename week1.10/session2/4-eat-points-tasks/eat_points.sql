PRAGMA foreign_keys = ON;

-- 1
SELECT name, points_cost FROM rewards WHERE points_cost <= 300 ORDER BY points_cost, name;

-- 2
SELECT COUNT(*) AS november_accounts FROM loyalty_accounts
WHERE date_created >= '2026-11-01' AND date_created < '2026-12-01';

-- 3
INSERT INTO rewards (name, points_cost, tier_required)
SELECT 'Free garlic bread', 150, 'bronze'
WHERE NOT EXISTS (SELECT 1 FROM rewards WHERE name = 'Free garlic bread');

-- 4
SELECT account_id, tier FROM loyalty_accounts WHERE account_id = 5;
UPDATE loyalty_accounts SET tier = 'silver' WHERE account_id = 5;
SELECT account_id, tier FROM loyalty_accounts WHERE account_id = 5;

-- 5. An ordinary UPDATE raises a CHECK constraint error because the allowed
-- tiers are bronze, silver and gold. OR IGNORE skips the invalid row.
UPDATE OR IGNORE loyalty_accounts SET tier = 'platinum' WHERE account_id = 6;
SELECT account_id, tier, changes() AS rows_changed FROM loyalty_accounts WHERE account_id = 6;

-- 6
SELECT SUM(points_cost) AS total_spent, ROUND(AVG(points_cost), 1) AS average_spent
FROM reward_transactions;

-- 7
SELECT tier, COUNT(*) AS accounts FROM loyalty_accounts GROUP BY tier HAVING COUNT(*) > 10;

-- 8
SELECT c.name FROM customers AS c JOIN loyalty_accounts AS a ON a.customer_id = c.customer_id
WHERE a.tier = 'gold' ORDER BY c.name;

-- 9
SELECT r.name, COUNT(t.order_id) AS uses, COALESCE(SUM(t.points_cost), 0) AS points_spent
FROM rewards AS r LEFT JOIN reward_transactions AS t ON t.reward_id = r.reward_id
GROUP BY r.reward_id ORDER BY uses DESC, r.name;

-- 10
SELECT t.order_id, r.name, o.order_time, t.points_cost FROM reward_transactions AS t
JOIN rewards AS r ON r.reward_id = t.reward_id JOIN orders AS o ON o.order_id = t.order_id;

-- 11
SELECT c.name, SUM(t.points_cost) AS spent FROM reward_transactions AS t
JOIN orders AS o ON o.order_id = t.order_id JOIN customers AS c ON c.customer_id = o.customer_id
GROUP BY c.customer_id HAVING SUM(t.points_cost) > 500 ORDER BY spent DESC, c.name;

-- 12. Compare tier ranks using the currently recorded tier.
WITH ranks(tier, level) AS (VALUES ('bronze', 1), ('silver', 2), ('gold', 3))
SELECT t.order_id, r.name, a.tier, r.tier_required FROM reward_transactions AS t
JOIN rewards AS r ON r.reward_id = t.reward_id
JOIN orders AS o ON o.order_id = t.order_id
LEFT JOIN loyalty_accounts AS a ON a.customer_id = o.customer_id
LEFT JOIN ranks AS actual ON actual.tier = a.tier
JOIN ranks AS required ON required.tier = r.tier_required
WHERE a.account_id IS NULL OR actual.level < required.level;

-- 13. Count each qualifying order once, even when it has several rewards.
CREATE TEMP VIEW IF NOT EXISTS earned_points AS
SELECT a.account_id, COUNT(o.order_id) * 50 AS earned FROM loyalty_accounts AS a
LEFT JOIN orders AS o ON o.customer_id = a.customer_id AND date(o.order_time) >= a.date_created
GROUP BY a.account_id;
SELECT * FROM earned_points ORDER BY account_id;

CREATE TEMP VIEW IF NOT EXISTS spent_points AS
SELECT a.account_id, COALESCE(SUM(t.points_cost), 0) AS spent FROM loyalty_accounts AS a
LEFT JOIN orders AS o ON o.customer_id = a.customer_id
LEFT JOIN reward_transactions AS t ON t.order_id = o.order_id
GROUP BY a.account_id;
SELECT * FROM spent_points ORDER BY account_id;

SELECT e.account_id, e.earned, s.spent, e.earned - s.spent AS balance
FROM earned_points AS e JOIN spent_points AS s USING (account_id)
ORDER BY balance, e.account_id;
-- Account 49 earned 350 and spent 2150, account 14 earned 250 and spent 1400,
-- and account 44 earned 300 and spent 1350. All three balances are negative.
-- The recorded redemptions exceed accruals under this rule. Validate the
-- available balance in the same transaction that records each redemption.

-- 14. One loyalty account has many dated tier changes. Each change belongs
-- to exactly one account. Record the starting tier and every subsequent change.
CREATE TABLE IF NOT EXISTS account_tier_history (
    account_id INTEGER NOT NULL REFERENCES loyalty_accounts(account_id),
    effective_at TEXT NOT NULL,
    tier TEXT NOT NULL CHECK (tier IN ('bronze', 'silver', 'gold')),
    PRIMARY KEY (account_id, effective_at)
);
