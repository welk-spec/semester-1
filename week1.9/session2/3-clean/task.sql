.headers on
.mode column

-- add tasks below
-- 1. Preview: check what each cuisine will become
SELECT cuisine,
       UPPER(substr(cuisine, 1, 1)) || LOWER(substr(cuisine, 2))
FROM restaurants;
-- 2. Actually change the data
UPDATE restaurants
SET cuisine = UPPER(substr(cuisine, 1, 1)) || LOWER(substr(cuisine, 2));
-- 3. Check it worked
SELECT DISTINCT cuisine FROM restaurants;

SELECT postcode,
        UPPER(TRIM(postcode))
FROM restaurants;
UPDATE restaurants
SET postcode = UPPER(TRIM(postcode));
SELECT DISTINCT postcode FROM restaurants;


SELECT order_id, delivery_fee FROM orders WHERE delivery_fee IS NULL;
UPDATE orders
SET delivery_fee = 2.49
WHERE delivery_fee IS NULL;
SELECT DISTINCT order_id, delivery_fee FROM orders;

SELECT customer_id, name, email FROM customers WHERE email LIKE '%@test.com';
DELETE FROM customers WHERE email LIKE '%@test.com';
SELECT customer_id, name, email FROM customers WHERE email LIKE '%@test.com';

SELECT order_id, restaurant_id FROM orders WHERE restaurant_id = 99;
UPDATE orders
SET restaurant_id = 2
WHERE restaurant_id = 99;
SELECT order_id, restaurant_id FROM orders WHERE restaurant_id = 99;
SELECT * FROM menu_items WHERE restaurant_id = 2;
UPDATE menu_items
SET restaurant_id = 2
WHERE restaurant_id = 99;
SELECT * FROM restaurants WHERE restaurant_id = 99;
DELETE FROM restaurants WHERE restaurant_id = 99;
SELECT * FROM restaurants WHERE restaurant_id = 99;

-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

-- YOU SHOULD RUN ANY 'UPDATES' AS SELECTS FIRST - it's very easy to accidentally update more than you intended..

