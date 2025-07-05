-- 9. Retail Point of Sale System

CREATE DATABASE IF NOT EXISTS RetailPOS;
USE RetailPOS;

CREATE TABLE IF NOT EXISTS Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    barcode VARCHAR(50) UNIQUE NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE IF NOT EXISTS Cashiers (
    cashier_id INT PRIMARY KEY,
    cashier_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Sales (
    sale_id INT PRIMARY KEY,
    product_id INT NOT NULL,
    cashier_id INT NOT NULL,
    quantity INT NOT NULL,
    sale_date DATE NOT NULL,
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (cashier_id) REFERENCES Cashiers(cashier_id)
);

INSERT INTO Products (product_id, product_name, barcode, price, stock) VALUES
(1, 'Notebook', 'NB12345', 50.00, 100),
(2, 'Pen Pack', 'PN98765', 30.00, 200);

INSERT INTO Cashiers (cashier_id, cashier_name) VALUES
(1, 'Arjun Kumar'),
(2, 'Leena Patel');

INSERT INTO Sales (sale_id, product_id, cashier_id, quantity, sale_date) VALUES
(101, 1, 1, 2, '2025-07-05'),
(102, 2, 2, 3, '2025-07-05');

UPDATE Products
SET stock = stock - 2
WHERE product_id = 1;

DELETE FROM Sales
WHERE sale_id = 102;

START TRANSACTION;

SAVEPOINT before_billing;

INSERT INTO Sales (sale_id, product_id, cashier_id, quantity, sale_date) VALUES
(103, 2, 1, 1, '2025-07-05');

UPDATE Products SET stock = stock - 1 WHERE product_id = 2;

ROLLBACK TO before_billing;

COMMIT;
