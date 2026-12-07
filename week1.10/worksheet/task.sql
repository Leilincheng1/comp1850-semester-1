-- W1
SELECT m.membership, COUNT(*) AS trips, ROUND(SUM(t.cost), 2) AS total_cost
FROM members AS m JOIN trips AS t ON t.member_id = m.member_id
GROUP BY m.membership
ORDER BY trips DESC;

-- W2
SELECT m.first_name, m.last_name, COUNT(*) AS trips
FROM members AS m JOIN trips AS t ON t.member_id = m.member_id
GROUP BY m.member_id
HAVING COUNT(*) > 10
ORDER BY trips DESC, m.last_name;

-- W3
SELECT t.trip_id, m.last_name, s.name, t.duration_mins
FROM trips AS t
JOIN members AS m ON m.member_id = t.member_id
JOIN stations AS s ON s.station_id = t.start_station
WHERE t.duration_mins > 60
ORDER BY t.duration_mins DESC;

-- W4
SELECT s.name, COUNT(*) AS starts
FROM stations AS s JOIN trips AS t ON t.start_station = s.station_id
WHERE t.start_time >= '2026-11-01' AND t.start_time < '2026-12-01'
GROUP BY s.station_id
HAVING COUNT(*) > 5
ORDER BY starts DESC, s.name;

-- W5
SELECT m.last_name, ROUND(SUM(t.cost), 2) AS total_cost
FROM trips AS t
JOIN members AS m ON m.member_id = t.member_id
JOIN bikes AS b ON b.bike_id = t.bike_id
WHERE b.bike_type = 'electric'
GROUP BY m.member_id
HAVING SUM(t.cost) > 50
ORDER BY SUM(t.cost) DESC;
