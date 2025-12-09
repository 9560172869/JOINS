CREATE TABLE customers(
customer_id INT AUTO_INCREMENT PRIMARY KEY,
customer_name VARCHAR (50),
city VARCHAR (50)
);

CREATE TABLE orders(
orderid INT PRIMARY KEY,
customer_id INT,
order_date DATE,
amount INT
);

CREATE TABLE payments(
payment_id VARCHAR(20) PRIMARY KEY,
customer_id INT,
payment_date DATE,
amount INT
);

CREATE TABLE employees(
employee_id INT PRIMARY KEY AUTO_INCREMENT,
employee_name VARCHAR(50),
manager_id INT 
);

INSERT INTO customers (customer_name, city) VALUES
('John Smith', 'New York'),
('Mary Johnson', 'Peter Adams'),
('Peter Adams', 'Los Angeles'),
('Nancy Miller', 'Houston'),
('Robert White', 'Miami');

INSERT INTO orders VALUES
(101, 1, '2024-10-01',250),
(102, 2, '2024-10-05', 300),
(103, 1, '2024-10-07', 150),
(104, 3, '2024-10-10', 450),
(105, 6, '2024-10-12', 400);

INSERT INTO payments VALUES
('P001', 1, '2024-10-02', 250),
('P002', 2, '2024-10-06', 300),
('P003', 3, '2024-10-11', 450),
('P004', 4, '2024-10-15', 200);

INSERT INTO employees(employee_name, manager_id) VALUES
('Alex Green', NULL ),
('Brian Lee', 1),
('Carol Ray', 1),
('David Kim', 2),
('Eva Smith', 2);

-- Question 1. Retrieve all customers who have placed at least one order.
-- Ans -> 
SELECT DISTINCT customers.customer_name, customers.customer_id
FROM customers INNER JOIN orders ON customers.customer_id = orders.customer_id;

-- Question 2. Retrieve all customers and their orders, including customers who have not placed any orders.
-- Ans -> 
SELECT customers.customer_name, customers.customer_id, orders.orderid
FROM customers LEFT JOIN orders ON customers.customer_id = orders.customer_id;

-- Question 3. Retrieve all orders and their corresponding customers, including orders placed by unknown customers.
-- Ans -> 
SELECT customers.customer_name, customers.customer_id, orders.orderid
FROM customers RIGHT JOIN orders ON customers.customer_id = orders.customer_id;

-- Question 4. Display all customers and orders, whether matched or not.
-- Ans -> 
SELECT customers.customer_name, customers.customer_id, orders.orderid
FROM customers LEFT JOIN orders ON customers.customer_id = orders.customer_id
UNION
SELECT customers.customer_name, customers.customer_id, orders.orderid
FROM customers RIGHT JOIN orders ON customers.customer_id = orders. customer_id;

-- Question 5. Find customers who have not placed any orders.
-- Ans ->
SELECT customers.customer_name, customers.customer_id, orders.orderid
FROM customers LEFT JOIN orders ON customers.customer_id = orders.customer_id
WHERE orders.orderid IS NULL;

-- Question 6. Retrieve customers who made payments but did not place any orders.
-- Ans -> 
SELECT customers.customer_name, customers.customer_id, payments.amount
FROM customers JOIN payments ON customers.customer_id = payments.customer_id
LEFT JOIN orders ON customers.customer_id = orders.orderid
WHERE orders.orderid IS NULL;

-- Question 7. Generate a list of all possible combinations between Customers and Orders.
-- Ans -> 
SELECT customers.customer_name, orders.orderid
FROM customers CROSS JOIN orders;


-- Question 8. Show all customers along with order and payment amounts in one table.
-- Ans -> 
SELECT customers.customer_name, orders.orderid, payments.amount
FROM customers LEFT JOIN orders ON customers.customer_id = orders.customer_id
LEFT JOIN payments ON customers.customer_id = payments.customer_id;


-- Question 9. Retrieve all customers who have both placed orders and made payments.
-- Ans -> 
SELECT customers.customer_name, orders.orderid, payments.amount
FROM customers INNER JOIN orders ON customers.customer_id = orders.customer_id
INNER JOIN payments ON customers.customer_id = payments.customer_id;