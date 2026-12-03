--how many restaurants are there in each cuisine
SELECT cuisine, COUNT(*) AS restaurant_count
FROM restaurants
GROUP BY cuisine;

--How many menu items does each restaurant offer? Show restaurant_id and the count
SELECT restaurant_id, COUNT(*) AS item_count
FROM menu_items
GROUP BY restaurant_id;

--average menu item price at each restaurant
SELECT restaurant_id, ROUND(AVG(price), 2) AS average_price
FROM menu_items
GROUP BY restaurant_id;

--restaurant that offers the most menu items
SELECT restaurant_id, COUNT(*) AS item_count
FROM menu_items
GROUP BY restaurant_id
HAVING item_count = (
    SELECT COUNT(*) FROM menu_items
    GROUP BY restaurant_id
    ORDER BY COUNT(*) DESC LIMIT 1
);

--how many orders are there of each status
SELECT status, COUNT(*) AS order_count
FROM orders
GROUP BY status
ORDER BY order_count DESC;

-- how many orders has each driver delivered
SELECT driver_id, COUNT(*) AS delivered_orders
FROM orders
WHERE status = 'delivered'
GROUP BY driver_id
ORDER BY delivered_orders DESC;

SELECT driver_id, COUNT(*) AS num_orders
FROM orders
GROUP BY driver_id
ORDER BY num_orders DESC;

--7
SELECT restaurant_id, COUNT(*), COUNT(driver_id)
FROM orders
GROUP BY restaurant_id;
--the difference between the two counts is the number of orders that have not been assigned to a driver yet

--8
SELECT cuisine, COUNT(*) AS restaurant_count
FROM restaurants
GROUP BY cuisine;

SELECT name
FROM restaurants
WHERE cuisine = 'Italian';

--stretch
--how many vegetarian items does each restaurant offer
SELECT restaurant_id, COUNT(*) AS vegetarian_item_count
FROM menu_items
WHERE is_vegetarian = TRUE
GROUP BY restaurant_id
ORDER BY vegetarian_item_count DESC;

--query
SELECT order_id, COUNT(*) AS review_count
FROM reviews
GROUP BY order_id
HAVING review_count > 1;
--no rows back, so no order has more than one review