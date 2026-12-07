PRAGMA foreign_keys = ON;
BEGIN;

-- 1. Branch addresses are required.
CREATE TABLE IF NOT EXISTS Branch (
    branch_id INTEGER PRIMARY KEY,
    street TEXT NOT NULL,
    city TEXT NOT NULL,
    postcode TEXT NOT NULL
);
SELECT * FROM Branch;
INSERT INTO Branch VALUES (1, 'Shaw Lane', 'Leeds', 'LS6 5UL') ON CONFLICT(branch_id) DO NOTHING;
SELECT * FROM Branch;

-- 2. Staff may join before a role or branch is assigned.
CREATE TABLE IF NOT EXISTS Staff (
    staff_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    role TEXT CHECK (role IN ('Manager', 'Cashier')),
    branch INTEGER REFERENCES Branch(branch_id)
);
SELECT * FROM Staff;
INSERT INTO Staff VALUES (101, 'Tom', NULL, NULL) ON CONFLICT(staff_id) DO NOTHING;
SELECT * FROM Staff;

-- 3
UPDATE Staff SET role = 'Manager' WHERE staff_id = 101;
UPDATE Staff SET branch = 1 WHERE staff_id = 101;
SELECT * FROM Staff WHERE staff_id = 101;

-- 4
INSERT INTO Branch VALUES (2, 'Park Row', 'Leeds', 'LS1 5HD') ON CONFLICT(branch_id) DO NOTHING;
INSERT INTO Staff VALUES (102, 'Aisha', 'Cashier', 1), (103, 'Sam', 'Manager', 2),
                         (104, 'Jo', 'Cashier', 2) ON CONFLICT(staff_id) DO NOTHING;
SELECT * FROM Branch;
SELECT * FROM Staff;

-- PRIMARY KEY rejects duplicate IDs and NOT NULL rejects a missing city.
-- OR IGNORE lets the exercise continue and changes() confirms zero inserts.
INSERT OR IGNORE INTO Branch VALUES (1, 'High Street', 'Leeds', 'LS1 1AA');
SELECT changes() AS duplicate_id_rows_inserted;
INSERT OR IGNORE INTO Branch VALUES (3, 'High Street', NULL, 'LS1 1AA');
SELECT changes() AS null_city_rows_inserted;
COMMIT;

-- 5
SELECT * FROM Staff WHERE role = 'Manager';
SELECT * FROM Staff WHERE branch = 1;
