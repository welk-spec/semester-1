.headers on
.mode column

-- Write your sql for each task here - you can use comment (start with --) to add notes or number them. Remember your ; at the end of each query!
-- with multiple queries in the file, sql will run then one after the other and print them all out, so I recommend testing after each one.

-- list every column for every driver
SELECT * FROM drivers;

-- 2. List the name and price of every dish sold by Bangkok Garden (restaurant 3).
SELECT name, price FROM dishes
WHERE restaurant_id = 3;

--3. List the names of all the Indian restaurants.
SELECT name FROM restaurants
WHERE cuisine = 'Indian';

--4. How many customers does Leeds Eats have?
SELECT COUNT(*) FROM customers


--silver
--5. **A student:** "I'm vegetarian and I've only got £8. What could I order? Cheapest first, please."
SELECT name, price FROM menu_items
WHERE is_vegetarian = 1 AND price <= 8
ORDER BY price;

--6. **A food safety officer from Leeds City Council:** "Which restaurants have a hygiene rating below 4? Show the worst first."
SELECT name, hygiene_rating FROM restaurants
WHERE hygiene_rating < 4
ORDER BY hygiene_rating;

--7. **A student who lives in LS6:** "Which restaurants are near me, best rated first?" Does a matching postcode really mean a restaurant is near? What could go wrong?
SELECT name, hygiene_rating FROM restaurants
WHERE postcode LIKE 'LS6%'
ORDER BY hygiene_rating DESC;

--8. **The marketing team:** "We want to email everyone who signed up with a University of Leeds email address, newest members first." Write the query, then say whether Leeds Eats should actually send this email.
SELECT name, email, joined_date FROM customers
WHERE email LIKE '%@leeds.ac.uk'
ORDER BY joined_date DESC;

--9. **The operations manager:** "Show me the 10 most recent cancelled orders."
SELECT * FROM orders
WHERE status = 'cancelled'
ORDER BY order_time DESC
LIMIT 10;

--10. **The owner of Pasta Pronto (restaurant 4):** "Which of my dishes are vegetarian? And what's my most expensive dish?" (Two queries.)
SELECT name, price FROM menu_items
WHERE restaurant_id = 4 AND is_vegetarian = 1;
SELECT name, price FROM menu_items
WHERE restaurant_id = 4
ORDER BY price DESC
LIMIT 1;

--gold
--11. **The operations manager:** "Some orders from October look stuck: they still say 'placed'. Find them for the support team." Choose only the columns a support agent would need, and justify each one.
SELECT order_id, customer_id, restaurant_id, order_time, status FROM orders
WHERE status = 'placed' AND order_time LIKE '____-10-%'
ORDER BY order_time;
-- order_id:      ... (to identify the specific order)
-- customer_id:   ... (to contact the customer if needed)
-- restaurant_id: ... (to contact the restaurant if needed)
-- order_time:    ... (to know when the order was placed)
-- status:        ... (to confirm the order is still in 'placed' status)

--12. **A colleague:** "I want the 5 cheapest vegetarian dishes. My first query gives an error and my second gives the wrong answer. Why?"
   
       --SELECT name, price FROM menu_items ORDER BY price LIMIT 5 WHERE is_vegetarian = 1;
       --SELECT name, price FROM menu_items WHERE is_vegetarian = 1 LIMIT 5;
   
    --Explain what's wrong with each, then write a correct version.
        --- The first query gives an error because the WHERE clause should come before the ORDER BY and LIMIT clauses.
        --- The second query gives the wrong answer because it limits the results to 5 before filtering, this grabs whatever returns first.

--13. **A customer:** "What's the cheapest thing I can get on Leeds Eats?" Write the query. Then run it again with LIMIT 5 instead of LIMIT 1. What do you notice, and how should Leeds Eats answer this customer fairly?
SELECT name, price FROM menu_items
WHERE price = (SELECT MIN(price) FROM menu_items)
ORDER BY name;
-- there are multiple items with the same cheapest price

--14. **The product team:** "We're thinking of launching a 'late-night favourites' menu. How many orders are placed at 21:00 or later, out of all orders?" Is that enough evidence to launch the feature? What else would you want to know?
SELECT COUNT(*) amount FROM orders
WHERE time(order_time) >= '21:00';
SELECT COUNT(*) total FROM orders;

SELECT (SELECT COUNT(*) amount FROM orders WHERE time(order_time) >= '21:00') || '/' || (SELECT COUNT(*) total FROM orders) AS late_orders;

--15. **You:** Think of a question a Leeds Eats customer, restaurant owner or manager might ask. Write it as a request in their words, then write the query. Swap with a neighbour: answer theirs, and check each other's.
--15. **A customer:** "I'm craving Italian but I'm paranoid about food poisoning.
--     Which Italian places have a hygiene rating of at least 4? Cleanest first."
SELECT name, postcode, hygiene_rating
FROM restaurants
WHERE UPPER(cuisine) = 'ITALIAN'
  AND hygiene_rating >= 4
ORDER BY hygiene_rating DESC, name;