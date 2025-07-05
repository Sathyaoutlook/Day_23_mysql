-- 12. Gym Membership System

CREATE DATABASE IF NOT EXISTS GymDB;
USE GymDB;

CREATE TABLE IF NOT EXISTS Members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100) NOT NULL,
    membership_status VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS MembershipPlans (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL
);

CREATE TABLE IF NOT EXISTS ClassBookings (
    booking_id INT PRIMARY KEY,
    member_id INT NOT NULL,
    class_date DATE NOT NULL,
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    CHECK (class_date >= CURDATE())
);

INSERT INTO Members (member_id, member_name, membership_status) VALUES
(1, 'Manoj Das', 'Active'),
(2, 'Swathi Pillai', 'Inactive');

INSERT INTO MembershipPlans (plan_id, plan_name, price) VALUES
(101, 'Monthly', 1200.00),
(102, 'Quarterly', 3000.00);

INSERT INTO ClassBookings (booking_id, member_id, class_date) VALUES
(1001, 1, '2025-07-10');

UPDATE Members
SET membership_status = 'Inactive'
WHERE member_id = 2;

DELETE FROM Members
WHERE membership_status = 'Inactive';

START TRANSACTION;

SAVEPOINT before_purchase;

-- simulate purchase of membership + class booking
INSERT INTO Members (member_id, member_name, membership_status) VALUES
(3, 'Kavya Menon', 'Active');

INSERT INTO ClassBookings (booking_id, member_id, class_date) VALUES
(1002, 3, '2025-07-15');

COMMIT;
