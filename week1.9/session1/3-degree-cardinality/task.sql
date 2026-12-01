.headers on
.mode column

-- Write your sql for each task here - you can use comment (start with --) to add notes or number them. Remember your ; at the end of each query!
-- with multiple queries in the file, sql will run then one after the other and print them all out, so I recommend testing after each one.

-- To see all the tables in a database
--.tables

-- To see the attributes belonging to each table
--.schema customers

-- And to see a count of the total number of tuples



-- SELECT COUNT(*) as Cardinality FROM customers; 


--SELECT name, cuisine
--FROM restaurants;


SELECT
  (SELECT COUNT(*) FROM pragma_table_info('customers')) AS Customer_Degree,
  (SELECT COUNT(*) FROM customers) AS Customer_Cardinality;

SELECT
  (SELECT COUNT(*) FROM pragma_table_info('restaurants')) AS Restaurant_Degree,
  (SELECT COUNT(*) FROM restaurants) AS Restaurant_Cardinality;

SELECT
  (SELECT COUNT(*) FROM pragma_table_info('menu_items')) AS Menu_Item_Degree,
  (SELECT COUNT(*) FROM menu_items) AS Menu_Item_Cardinality;

SELECT
  (SELECT COUNT(*) FROM pragma_table_info('drivers')) AS Driver_Degree,
  (SELECT COUNT(*) FROM drivers) AS Driver_Cardinality;

SELECT
  (SELECT COUNT(*) FROM pragma_table_info('orders')) AS Order_Degree,
  (SELECT COUNT(*) FROM orders) AS Order_Cardinality;

SELECT
  (SELECT COUNT(*) FROM pragma_table_info('order_items')) AS Order_Item_Degree,
  (SELECT COUNT(*) FROM order_items) AS Order_Item_Cardinality;

SELECT
  (SELECT COUNT(*) FROM pragma_table_info('reviews')) AS Review_Degree,
  (SELECT COUNT(*) FROM reviews) AS Review_Cardinality;