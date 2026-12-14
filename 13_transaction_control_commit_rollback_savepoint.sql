-- PROGRAM 12: Transaction control (PostgreSQL style)
-- Part A: COMMIT - changes become permanent
BEGIN TRANSACTION;
INSERT INTO employees (name, age) VALUES ('Alice', 30);
UPDATE products SET price = 25.00 WHERE category = 'Electronics';
COMMIT;

-- Part B: ROLLBACK - changes are thrown away
BEGIN TRANSACTION;
INSERT INTO employees (name, age) VALUES ('Bob', 35);
UPDATE products SET price = 30.00 WHERE category = 'Electronics';
ROLLBACK;
SELECT * FROM employees WHERE name = 'Bob';   -- returns no rows

-- Part C: SAVEPOINT + ROLLBACK TO
BEGIN TRANSACTION;
INSERT INTO employees (name, age) VALUES ('Carol', 28);
SAVEPOINT before_update;
UPDATE products SET price = 40.00 WHERE category = 'Electronics';
SAVEPOINT after_update;
DELETE FROM customers WHERE age > 60;
ROLLBACK TO before_update;   -- undoes the UPDATE and the DELETE
COMMIT;                      -- only Carol's INSERT is saved

-- Part D: ROLLBACK TO SAVEPOINT (long form, same effect)
BEGIN TRANSACTION;
INSERT INTO employees (name, age) VALUES ('David', 42);
SAVEPOINT before_update;
UPDATE products SET price = 50.00 WHERE category = 'Electronics';
ROLLBACK TO SAVEPOINT before_update;   -- UPDATE undone, INSERT stays
COMMIT;

-- Part E: SET TRANSACTION - choose the isolation level
-- (must be the first statement after BEGIN)
BEGIN TRANSACTION;
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
INSERT INTO employees (name, age) VALUES ('Emily', 35);
UPDATE products SET price = 60.00 WHERE category = 'Electronics';
COMMIT;

-- SERIALIZABLE is the strictest level:
BEGIN TRANSACTION;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
SELECT COUNT(*) FROM employees;
COMMIT;
