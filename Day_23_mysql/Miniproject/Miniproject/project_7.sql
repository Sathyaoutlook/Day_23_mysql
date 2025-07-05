-- 7. Inventory and Stock Control

CREATE DATABASE IF NOT EXISTS InventoryDB;
USE InventoryDB;

CREATE TABLE IF NOT EXISTS Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    quantity INT CHECK (quantity >= 0)
);

CREATE TABLE IF NOT EXISTS Suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS PurchaseOrders (
    order_id INT PRIMARY KEY,
    item_id INT NOT NULL,
    supplier_id INT NOT NULL,
    order_quantity INT NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (item_id) REFERENCES Inventory(item_id),
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id)
);

INSERT INTO Inventory (item_id, item_name, quantity) VALUES
(1, 'Printer Ink', 50),
(2, 'A4 Paper Box', 200);

INSERT INTO Suppliers (supplier_id, supplier_name) VALUES
(1, 'OfficeSupplies Co.'),
(2, 'PaperMart Ltd.');

INSERT INTO PurchaseOrders (order_id, item_id, supplier_id, order_quantity, order_date) VALUES
(101, 1, 1, 30, '2025-07-01'),
(102, 2, 2, 100, '2025-07-03');

UPDATE Inventory
SET quantity = quantity + 100
WHERE item_id = 2;

DELETE FROM Inventory
WHERE item_name = 'Printer Ink';

START TRANSACTION;

SAVEPOINT batch_update;

UPDATE Inventory
SET quantity = quantity + 20
WHERE item_id = 2;

UPDATE Inventory
SET quantity = quantity - 10
WHERE item_id = 2;

COMMIT;
