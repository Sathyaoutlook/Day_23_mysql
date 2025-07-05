-- 5. Hotel Booking System

CREATE DATABASE IF NOT EXISTS HotelDB;
USE HotelDB;

CREATE TABLE IF NOT EXISTS Rooms (
    room_id INT PRIMARY KEY,
    room_type VARCHAR(50) NOT NULL,
    price_per_night DECIMAL(10, 2) NOT NULL,
    is_available BOOLEAN NOT NULL
);

CREATE TABLE IF NOT EXISTS Guests (
    guest_id INT PRIMARY KEY,
    guest_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Bookings (
    booking_id INT PRIMARY KEY,
    guest_id INT NOT NULL,
    room_id INT NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    FOREIGN KEY (guest_id) REFERENCES Guests(guest_id),
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id),
    CHECK (check_out > check_in)
);

INSERT INTO Rooms (room_id, room_type, price_per_night, is_available) VALUES
(1, 'Deluxe', 3000, TRUE),
(2, 'Standard', 2000, TRUE);

INSERT INTO Guests (guest_id, guest_name) VALUES
(1, 'Raj Kumar'),
(2, 'Sneha Nair');

INSERT INTO Bookings (booking_id, guest_id, room_id, check_in, check_out) VALUES
(100, 1, 1, '2025-07-10', '2025-07-12');

DELETE FROM Bookings WHERE booking_id = 100;

START TRANSACTION;

SAVEPOINT before_booking;

INSERT INTO Bookings (booking_id, guest_id, room_id, check_in, check_out) VALUES
(101, 2, 2, '2025-07-15', '2025-07-18');

UPDATE Rooms SET is_available = FALSE WHERE room_id = 2;

ROLLBACK TO before_booking;

COMMIT;
