-- Load schema.sql into an empty practice database before running this file.
PRAGMA foreign_keys = ON;
SAVEPOINT constraint_demo;
INSERT INTO restaurants (name, hygiene_rating) VALUES ('Practice kitchen', 5);
SELECT changes() AS valid_rows;
-- An ordinary insert would fail the CHECK. OR IGNORE shows zero rows added.
INSERT OR IGNORE INTO restaurants (name, hygiene_rating) VALUES ('Practice kitchen', 6);
SELECT changes() AS invalid_rows;
ROLLBACK TO constraint_demo;
RELEASE constraint_demo;
