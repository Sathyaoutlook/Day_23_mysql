-- 11. University Course Registration

CREATE DATABASE IF NOT EXISTS UniversityDB;
USE UniversityDB;

CREATE TABLE IF NOT EXISTS Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    total_seats INT NOT NULL,
    seats_remaining INT NOT NULL
);

CREATE TABLE IF NOT EXISTS Registrations (
    reg_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    registration_date DATE NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    UNIQUE (student_id, course_id)
);

INSERT INTO Students (student_id, student_name) VALUES
(1, 'Karthik R'),
(2, 'Pooja Mehta');

INSERT INTO Courses (course_id, course_name, total_seats, seats_remaining) VALUES
(101, 'Database Systems', 50, 48),
(102, 'Operating Systems', 40, 38);

INSERT INTO Registrations (reg_id, student_id, course_id, registration_date) VALUES
(1001, 1, 101, '2025-07-05');

UPDATE Courses
SET seats_remaining = seats_remaining - 1
WHERE course_id = 101;

DELETE FROM Registrations
WHERE student_id = 1 AND course_id = 101;

START TRANSACTION;

SAVEPOINT reg_savepoint;

INSERT INTO Registrations (reg_id, student_id, course_id, registration_date) VALUES
(1002, 2, 102, '2025-07-06');

UPDATE Courses
SET seats_remaining = seats_remaining - 1
WHERE course_id = 102;

-- Simulate failure due to seat overflow
ROLLBACK TO reg_savepoint;

COMMIT;
