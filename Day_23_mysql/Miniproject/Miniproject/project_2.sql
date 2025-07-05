-- 2. Student Enrollment & Fee Tracker

CREATE DATABASE IF NOT EXISTS StudentDB;
USE StudentDB;

CREATE TABLE IF NOT EXISTS Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_fee DECIMAL(10, 2) NOT NULL
);

CREATE TABLE IF NOT EXISTS Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

CREATE TABLE IF NOT EXISTS Payments (
    payment_id INT PRIMARY KEY,
    enrollment_id INT NOT NULL,
    fee_paid DECIMAL(10, 2) CHECK (fee_paid >= 0),
    FOREIGN KEY (enrollment_id) REFERENCES Enrollments(enrollment_id)
);

INSERT INTO Students (student_id, student_name) VALUES
(1, 'John Doe'),
(2, 'Jane Smith');

INSERT INTO Courses (course_id, course_name, course_fee) VALUES
(101, 'Mathematics', 5000),
(102, 'Science', 4500);

INSERT INTO Enrollments (enrollment_id, student_id, course_id) VALUES
(1, 1, 101),
(2, 2, 102);

INSERT INTO Payments (payment_id, enrollment_id, fee_paid) VALUES
(1, 1, 2500),
(2, 2, 4500);

DELETE FROM Students WHERE student_id = 1;

START TRANSACTION;

SAVEPOINT before_fee_update;

UPDATE Payments SET fee_paid = 4000 WHERE payment_id = 2;

ROLLBACK TO before_fee_update;

COMMIT;
