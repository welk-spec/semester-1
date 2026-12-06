-- W1
SELECT m.membership, COUNT(t.trip_id) AS trips, ROUND(SUM(t.cost), 2) AS cost
FROM members m
JOIN trips t ON m.member_id = t.member_id
GROUP BY m.membership
ORDER BY trips DESC;
-- W2
SELECT m.first_name, m.last_name, COUNT(t.trip_id) AS trips
FROM members m
JOIN trips t ON m.member_id = t.member_id
GROUP BY m.member_id, m.last_name
HAVING trips > 10
ORDER BY trips DESC, m.last_name, m.first_name;
-- W3
SELECT t.trip_id, m.last_name, s.name AS start_station, t.duration_mins
FROM trips t
JOIN members m ON t.member_id = m.member_id
JOIN stations s ON t.start_station = s.station_id
WHERE t.duration_mins > 60
ORDER BY t.duration_mins DESC, m.last_name, t.trip_id;
-- W4
SELECT s.name AS station_name, COUNT(t.trip_id) AS trips
FROM stations s
JOIN trips t ON s.station_id = t.start_station
WHERE t.start_time LIKE '2026-11%'
GROUP BY s.station_id, s.name
HAVING trips > 5
ORDER BY trips DESC, s.name;
-- W5
SELECT m.last_name, ROUND(SUM(t.cost), 2) AS total_cost
FROM trips t
JOIN members m ON t.member_id = m.member_id
JOIN bikes b ON t.bike_id = b.bike_id
WHERE b.bike_type = 'electric'
GROUP BY m.member_id, m.last_name
HAVING total_cost > 50
ORDER BY total_cost DESC, m.last_name;