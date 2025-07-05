-- 18. NGO Donation Record System

CREATE DATABASE IF NOT EXISTS NGODB;
USE NGODB;

CREATE TABLE IF NOT EXISTS Donors (
    donor_id INT PRIMARY KEY,
    donor_name VARCHAR(100) NOT NULL,
    contact_email VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS Donations (
    donation_id INT PRIMARY KEY,
    donor_id INT NOT NULL,
    donation_date DATE NOT NULL,
    amount DECIMAL(10,2) CHECK (amount > 0),
    purpose VARCHAR(100),
    FOREIGN KEY (donor_id) REFERENCES Donors(donor_id)
);

INSERT INTO Donors (donor_id, donor_name, contact_email) VALUES
(1, 'Arvind Kumar', 'arvindk@example.com'),
(2, 'Priya Menon', 'priyam@example.com');

INSERT INTO Donations (donation_id, donor_id, donation_date, amount, purpose) VALUES
(101, 1, '2025-07-05', 5000.00, 'Child Education'),
(102, 2, '2025-07-06', 3000.00, 'Medical Aid');

UPDATE Donations
SET amount = 5500.00, purpose = 'Revised - Child Education'
WHERE donation_id = 101;

DELETE FROM Donors
WHERE donor_id = 2;

START TRANSACTION;

SAVEPOINT donation_process;

INSERT INTO Donations (donation_id, donor_id, donation_date, amount, purpose) VALUES
(103, 1, '2025-07-07', 2000.00, 'Flood Relief');


ROLLBACK TO donation_process;

COMMIT;
