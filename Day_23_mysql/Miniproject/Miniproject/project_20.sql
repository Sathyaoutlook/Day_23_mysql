-- 20. Warehouse Inward/Outward System

CREATE DATABASE IF NOT EXISTS WarehouseDB;
USE WarehouseDB;

CREATE TABLE IF NOT EXISTS Items (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    stock_quantity INT CHECK (stock_quantity >= 0)
);

CREATE TABLE IF NOT EXISTS Inward (
    inward_id INT PRIMARY KEY,
    item_id INT NOT NULL,
    quantity INT CHECK (quantity >= 0),
    inward_date DATE NOT NULL,
    FOREIGN KEY (item_id) REFERENCES Items(item_id)
);

CREATE TABLE IF NOT EXISTS Outward (
    outward_id INT PRIMARY KEY,
    item_id INT NOT NULL,
    quantity INT CHECK (quantity >= 0),
    outward_date DATE NOT NULL,
    FOREIGN KEY (item_id) REFERENCES Items(item_id)
);

INSERT INTO Items (item_id, item_name, stock_quantity) VALUES
(1, 'Cement Bags', 100),
(2, 'Iron Rods', 50);

INSERT INTO Inward (inward_id, item_id, quantity, inward_date) VALUES
(101, 1, 30, '2025-07-05'),
(102, 2, 20, '2025-07-05');

INSERT INTO Outward (outward_id, item_id, quantity, outward_date) VALUES
(201, 1, 10, '2025-07-06');

UPDATE Items
SET stock_quantity = stock_quantity + 30
WHERE item_id = 1;

UPDATE Items
SET stock_quantity = stock_quantity - 10
WHERE item_id = 1;

DELETE FROM Items
WHERE stock_quantity = 0;

START TRANSACTION;

SAVEPOINT batch_stock_update;

INSERT INTO Inward (inward_id, item_id, quantity, inward_date) VALUES
(103, 2, 15, '2025-07-07');

INSERT INTO Outward (outward_id, item_id, quantity, outward_date) VALUES
(202, 2, 5, '2025-07-07');

COMMIT;
