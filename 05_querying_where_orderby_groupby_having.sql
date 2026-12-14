-- PROGRAM 4: Querying data
-- Step 1: SELECT - pick columns
SELECT first_name, last_name FROM customers;

-- Step 2: WHERE - filter rows
SELECT * FROM customers WHERE age > 30;

-- Step 3: ORDER BY - sort the result
SELECT * FROM products ORDER BY price DESC;
SELECT * FROM products ORDER BY price ASC;

-- Step 4: GROUP BY - one row per category
SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category;

-- Step 5: HAVING - keep only groups with more than 5 products
SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category
HAVING COUNT(*) > 5;

-- All together
SELECT category, COUNT(*) AS total_products
FROM products
WHERE price > 10
GROUP BY category
HAVING COUNT(*) > 5
ORDER BY total_products DESC;
