-- 13. Restaurant Order Processing

CREATE DATABASE IF NOT EXISTS RestaurantDB;
USE RestaurantDB;

CREATE TABLE IF NOT EXISTS MenuItems (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS Orders (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS OrderItems (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (item_id) REFERENCES MenuItems(item_id)
);

INSERT INTO MenuItems (item_id, item_name, price) VALUES
(1, 'Veg Biryani', 150.00),
(2, 'Paneer Butter Masala', 180.00);

INSERT INTO Orders (order_id, order_date, status) VALUES
(101, '2025-07-05', 'In Progress'),
(102, '2025-07-05', 'Cancelled');

INSERT INTO OrderItems (order_item_id, order_id, item_id, quantity) VALUES
(1001, 101, 1, 2),
(1002, 101, 2, 1);

UPDATE Orders
SET status = 'Served'
WHERE order_id = 101;

DELETE FROM Orders
WHERE status = 'Cancelled';

START TRANSACTION;

SAVEPOINT meal_order;

INSERT INTO Orders (order_id, order_date, status) VALUES
(103, '2025-07-06', 'In Progress');

INSERT INTO OrderItems (order_item_id, order_id, item_id, quantity) VALUES
(1003, 103, 2, 2);

COMMIT;
