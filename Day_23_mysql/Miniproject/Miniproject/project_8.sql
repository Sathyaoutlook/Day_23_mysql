-- 8. Banking Transaction Simulator

CREATE DATABASE IF NOT EXISTS BankingDB;
USE BankingDB;

CREATE TABLE IF NOT EXISTS Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Accounts (
    account_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    balance DECIMAL(12,2) CHECK (balance >= 0),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE IF NOT EXISTS Transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT NOT NULL,
    transaction_type VARCHAR(10) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    transaction_date DATE NOT NULL,
    FOREIGN KEY (account_id) REFERENCES Accounts(account_id)
);

INSERT INTO Customers (customer_id, customer_name) VALUES
(1, 'Kiran Reddy'),
(2, 'Meena Raj');

INSERT INTO Accounts (account_id, customer_id, balance) VALUES
(101, 1, 10000.00),
(102, 2, 5000.00);

INSERT INTO Transactions (transaction_id, account_id, transaction_type, amount, transaction_date) VALUES
(1001, 101, 'credit', 2000.00, '2025-07-01'),
(1002, 102, 'debit', 1000.00, '2025-07-02');

UPDATE Accounts
SET balance = balance - 1000
WHERE account_id = 102;

DELETE FROM Accounts
WHERE account_id = 101;

START TRANSACTION;

SAVEPOINT before_transfer;

UPDATE Accounts SET balance = balance - 3000 WHERE account_id = 102;
UPDATE Accounts SET balance = balance + 3000 WHERE account_id = 101;

ROLLBACK TO before_transfer;

COMMIT;
