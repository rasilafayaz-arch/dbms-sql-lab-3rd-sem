-- SETUP PROGRAM: sample tables used by Programs 1 to 12
-- (columns are a superset so every example on the cheat sheet can run)
CREATE TABLE departments (
  id INT PRIMARY KEY, department_id INT,
  department_name VARCHAR(50), employee_id INT
);
CREATE TABLE employees (
  employee_id INT PRIMARY KEY AUTO_INCREMENT,
  first_name VARCHAR(50), middle_name VARCHAR(50), last_name VARCHAR(50),
  employee_name VARCHAR(100), name VARCHAR(100),
  age INT, department VARCHAR(50), department_id INT
);
CREATE TABLE customers (
  customer_id INT PRIMARY KEY AUTO_INCREMENT,
  first_name VARCHAR(50), last_name VARCHAR(50),
  full_name VARCHAR(100), age INT, city VARCHAR(50)
);
CREATE TABLE products (
  product_id INT PRIMARY KEY, product_name VARCHAR(100),
  category VARCHAR(50), price DECIMAL(10,2)
);
CREATE TABLE orders (
  order_id INT PRIMARY KEY, order_number VARCHAR(20),
  total_amount DECIMAL(10,2), discounted_amount DECIMAL(10,2),
  order_amount DECIMAL(10,2)
);
CREATE TABLE previous_orders (total_amount DECIMAL(10,2));
CREATE TABLE suppliers (supplier_id INT PRIMARY KEY, city VARCHAR(50));
CREATE TABLE supplier_products (unit_price DECIMAL(10,2));
CREATE TABLE sales (revenue DECIMAL(12,2));
CREATE TABLE product_descriptions (description VARCHAR(255));

INSERT INTO departments VALUES (1, 1, 'Marketing', 1), (2, 2, 'Sales', 2), (3, 3, 'IT', NULL);
INSERT INTO employees (first_name, middle_name, last_name, employee_name, name, age, department, department_id)
VALUES ('Asha','K','Rao','Asha Rao','Asha Rao',34,'Marketing',1),
       ('Ben',NULL,'Lee','Ben Lee','Ben Lee',55,'Sales',2),
       ('Chen',NULL,'Wu','Chen Wu','Chen Wu',34,'Sales',2);
INSERT INTO customers (first_name, last_name, full_name, age, city)
VALUES ('Asha','Rao','Asha Rao  ',34,'Pune'), ('Tom','Hill','Tom Hill',62,'Delhi');
INSERT INTO products VALUES (1,'Laptop Pro','Electronics',900.00),(2,'Phone X','Electronics',600.00),
  (3,'Desk Lamp','Home',25.00),(4,'Notebook','Stationery',3.50);
INSERT INTO orders VALUES (1,'ORD-1001',1200,1200,1200),(2,'ORD-1002',700,650,700),(3,'ORD-1003',120,100,120);
INSERT INTO previous_orders VALUES (100),(300);
INSERT INTO suppliers VALUES (1,'Pune'),(2,'Mumbai');
INSERT INTO supplier_products VALUES (50),(1000);
INSERT INTO sales VALUES (1500.00),(2500.00);
INSERT INTO product_descriptions VALUES ('old_string in a sample description');
