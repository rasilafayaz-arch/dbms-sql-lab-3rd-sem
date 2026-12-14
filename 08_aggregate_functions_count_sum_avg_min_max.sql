-- PROGRAM 7: Aggregate functions
SELECT COUNT(age)    AS employees_with_age FROM employees;   -- Step 1
SELECT SUM(revenue)  AS total_revenue      FROM sales;       -- Step 2
SELECT AVG(price)    AS average_price      FROM products;    -- Step 3
SELECT MIN(price)    AS cheapest           FROM products;    -- Step 4
SELECT MAX(price)    AS most_expensive     FROM products;    -- Step 5

-- Step 6: all five at once, per category
SELECT category,
       COUNT(*)   AS items,
       SUM(price) AS total_price,
       AVG(price) AS avg_price,
       MIN(price) AS min_price,
       MAX(price) AS max_price
FROM products
GROUP BY category;
