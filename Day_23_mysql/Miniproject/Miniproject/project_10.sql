-- 10. Car Rental Booking System

CREATE DATABASE IF NOT EXISTS CarRentalDB;
USE CarRentalDB;

CREATE TABLE IF NOT EXISTS Cars (
    car_id INT PRIMARY KEY,
    car_model VARCHAR(100) NOT NULL,
    is_available BOOLEAN NOT NULL
);

CREATE TABLE IF NOT EXISTS Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Bookings (
    booking_id INT PRIMARY KEY,
    car_id INT NOT NULL,
    customer_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    FOREIGN KEY (car_id) REFERENCES Cars(car_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    CHECK (end_date > start_date)
);

INSERT INTO Cars (car_id, car_model, is_available) VALUES
(1, 'Hyundai i20', TRUE),
(2, 'Maruti Swift', TRUE);

INSERT INTO Customers (customer_id, customer_name) VALUES
(1, 'Akhil Ramesh'),
(2, 'Divya Nair');

INSERT INTO Bookings (booking_id, car_id, customer_id, start_date, end_date) VALUES
(101, 1, 1, '2025-07-10', '2025-07-12');

UPDATE Cars SET is_available = FALSE WHERE car_id = 1;

DELETE FROM Bookings WHERE booking_id = 101;

START TRANSACTION;

SAVEPOINT booking_block;

INSERT INTO Bookings (booking_id, car_id, customer_id, start_date, end_date) VALUES
(102, 2, 2, '2025-07-15', '2025-07-20');

UPDATE Cars SET is_available = FALSE WHERE car_id = 2;

ROLLBACK TO booking_block;

COMMIT;
