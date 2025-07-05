-- 4. E-Commerce Order Manager

CREATE DATABASE IF NOT EXISTS ECommerceDB;
USE ECommerceDB;

CREATE TABLE IF NOT EXISTS Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    product_code VARCHAR(50) UNIQUE NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE IF NOT EXISTS Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE IF NOT EXISTS OrderItems (
    item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Products (product_id, product_name, product_code, price, stock) VALUES
(1, 'Laptop', 'LP001', 75000, 10),
(2, 'Keyboard', 'KB001', 1200, 50);

INSERT INTO Customers (customer_id, customer_name) VALUES
(1, 'John Doe'),
(2, 'Alice Smith');

INSERT INTO Orders (order_id, customer_id, order_date) VALUES
(100, 1, '2025-07-04');

INSERT INTO OrderItems (item_id, order_id, product_id, quantity) VALUES
(1, 100, 1, 1),
(2, 100, 2, 2);

UPDATE Products
SET stock = stock - 1
WHERE product_id = 1;

DELETE FROM Orders WHERE order_id = 100;

START TRANSACTION;

SAVEPOINT before_order;

INSERT INTO Orders (order_id, customer_id, order_date) VALUES
(101, 2, '2025-07-05');

INSERT INTO OrderItems (item_id, order_id, product_id, quantity) VALUES
(3, 101, 1, 1);

ROLLBACK TO before_order;

COMMIT;
