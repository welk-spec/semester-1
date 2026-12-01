.headers on
.mode column
PRAGMA foreign_keys = ON;

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries
PRAGMA foreign_keys = ON;

-- clean up from earlier runs (child rows first)
DELETE FROM order_items WHERE order_id IN (5001, 5002, 5003);
DELETE FROM orders WHERE order_id IN (5001, 5002, 5003);

-- Part 1: ROLLBACK
BEGIN;
INSERT INTO orders (order_id, customer_id, restaurant_id) VALUES (5001, 12, 3);
INSERT INTO order_items VALUES (5001, 87, 2);
ROLLBACK;
SELECT 'Part 1', * FROM orders WHERE order_id = 5001;

-- Part 2: COMMIT
BEGIN;
INSERT INTO orders (order_id, customer_id, restaurant_id) VALUES (5002, 12, 3);
INSERT INTO order_items VALUES (5002, 87, 2);
COMMIT;
SELECT 'Part 2', * FROM orders WHERE order_id = 5002;
SELECT 'Part 2', * FROM order_items WHERE order_id = 5002;

-- Part 3: bad menu item
BEGIN;
INSERT INTO orders (order_id, customer_id, restaurant_id) VALUES (5003, 12, 3);
INSERT INTO order_items VALUES (5003, 99999, 1);
SELECT 'Part 3 before deciding', * FROM orders WHERE order_id = 5003;
ROLLBACK;
SELECT 'Part 3 after', * FROM orders WHERE order_id = 5003;