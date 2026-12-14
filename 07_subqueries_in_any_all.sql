-- PROGRAM 6: Subqueries
-- Step 1: IN - customers living in a city that has a supplier
SELECT * FROM customers
WHERE city IN (SELECT city FROM suppliers);

-- Step 2: ANY - cheaper than AT LEAST ONE supplier price
SELECT * FROM products
WHERE price < ANY (SELECT unit_price FROM supplier_products);

-- Step 3: ALL - bigger than EVERY previous order
SELECT * FROM orders
WHERE order_amount > ALL (SELECT total_amount FROM previous_orders);
