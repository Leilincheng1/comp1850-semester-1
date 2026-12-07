.headers on
.mode column

-- Write your sql for each task here - you can use comment (start with --) to add notes or number them. Remember your ; at the end of each query!
-- with multiple queries in the file, sql will run then one after the other and print them all out, so I recommend testing after each one.

-- Predict: AND binds more tightly than OR, so the first query can include
-- Thai restaurants with any hygiene rating. The second requires 5 for both cuisines.
SELECT name, cuisine, hygiene_rating FROM restaurants
WHERE cuisine = 'Thai' OR cuisine = 'Indian' AND hygiene_rating = 5;

SELECT name, cuisine, hygiene_rating FROM restaurants
WHERE (cuisine = 'Thai' OR cuisine = 'Indian') AND hygiene_rating = 5;
