.headers on
.mode column

-- 1. How many restaurants?
SELECT COUNT(*) AS num_restaurants FROM restaurants;

-- 2. Most expensive and cheapest menu item price
SELECT MAX(price) AS most_expensive, MIN(price) AS cheapest FROM menu_items;

-- 3. Average review rating, 2dp (ratings are in reviews, not orders)
SELECT ROUND(AVG(rating), 2) AS avg_rating FROM reviews;

-- 4. How many vegetarian menu items?
SELECT COUNT(*) AS veg_items FROM menu_items WHERE is_vegetarian = 1;

-- 5. Total of all delivery fees (NULLs are ignored)
SELECT SUM(delivery_fee) AS total_fees FROM orders;

-- 6. Orders placed in November 2026
SELECT COUNT(*) AS nov_orders FROM orders WHERE order_time LIKE '2026-11%';

-- 7. COUNT(*) vs COUNT(phone)
SELECT COUNT(*) AS all_customers, COUNT(phone) AS with_phone FROM customers;
-- Not the same: COUNT(phone) skips NULLs.
-- The difference = customers with no phone number (phone is optional).

-- 8. Stretch: number of different cuisines
SELECT COUNT(DISTINCT cuisine) AS num_cuisines FROM restaurants;