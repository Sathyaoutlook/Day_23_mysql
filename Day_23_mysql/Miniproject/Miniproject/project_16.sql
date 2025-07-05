-- 16. Transport Ticket Booking System

CREATE DATABASE IF NOT EXISTS TransportDB;
USE TransportDB;

CREATE TABLE IF NOT EXISTS Passengers (
    passenger_id INT PRIMARY KEY,
    passenger_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Routes (
    route_id INT PRIMARY KEY,
    origin VARCHAR(100) NOT NULL,
    destination VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Tickets (
    ticket_id INT PRIMARY KEY,
    passenger_id INT NOT NULL,
    route_id INT NOT NULL,
    seat_number INT CHECK (seat_number BETWEEN 1 AND 60),
    booking_date DATE NOT NULL,
    FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id),
    FOREIGN KEY (route_id) REFERENCES Routes(route_id)
);

INSERT INTO Passengers (passenger_id, passenger_name) VALUES
(1, 'Rakesh Kumar'),
(2, 'Divya Sree');

INSERT INTO Routes (route_id, origin, destination) VALUES
(101, 'Chennai', 'Bangalore'),
(102, 'Hyderabad', 'Pune');

INSERT INTO Tickets (ticket_id, passenger_id, route_id, seat_number, booking_date) VALUES
(1001, 1, 101, 12, '2025-07-10'),
(1002, 2, 102, 25, '2025-07-11');

UPDATE Tickets
SET seat_number = 15
WHERE ticket_id = 1001;

DELETE FROM Tickets
WHERE ticket_id = 1002;

START TRANSACTION;

SAVEPOINT payment_process;

INSERT INTO Tickets (ticket_id, passenger_id, route_id, seat_number, booking_date) VALUES
(1003, 1, 102, 30, '2025-07-12');


ROLLBACK TO payment_process;

COMMIT;
