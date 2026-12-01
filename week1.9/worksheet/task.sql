.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

--cardinalty of the table stations
SELECT COUNT(*) AS cardinality FROM stations;

--degree of table members
SELECT COUNT(*) AS degree FROM members;

--capacity of hyde park corner station
SELECT capacity FROM stations WHERE name = 'Hyde Park Corner';

--bikes
SELECT bike_id, year_added FROM bikes
WHERE bike_id = 27;

--stations with capacity greater than 16
SELECT name, capacity FROM stations
WHERE capacity > 16;

--stations with capacity less than 12
SELECT name, capacity FROM stations
WHERE capacity < 12;