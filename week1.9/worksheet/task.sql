.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

--cardinalty of the table stations
SELECT COUNT(*) FROM stations;

--degree of table members
SELECT COUNT(*) AS degree FROM pragma_table_info('members');

--capacity of hyde park corner station
SELECT capacity AS ROA FROM stations WHERE name = 'Royal Armouries';

--bikes
SELECT bike_id, year_added FROM bikes
WHERE bike_id = 5;

--stations with capacity greater than 16
SELECT COUNT(*) AS GT16 FROM stations WHERE capacity > 16;

--stations with capacity less than 12
SELECT COUNT(*) FROM stations WHERE capacity = 16;