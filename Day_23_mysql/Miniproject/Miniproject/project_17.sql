-- 17. Employee Attendance Tracker

CREATE DATABASE IF NOT EXISTS AttendanceDB;
USE AttendanceDB;

CREATE TABLE IF NOT EXISTS Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Attendance (
    attendance_id INT PRIMARY KEY,
    employee_id INT NOT NULL,
    check_in_time TIME NOT NULL,
    check_out_time TIME,
    attendance_date DATE NOT NULL,
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id),
    CHECK (check_out_time IS NULL OR check_out_time >= check_in_time)
);

INSERT INTO Employees (employee_id, employee_name) VALUES
(1, 'Vikram Sinha'),
(2, 'Meera Thomas');

INSERT INTO Attendance (attendance_id, employee_id, check_in_time, check_out_time, attendance_date) VALUES
(101, 1, '09:00:00', '17:00:00', '2025-07-05'),
(102, 2, '09:30:00', NULL, '2025-07-05');

UPDATE Attendance
SET check_out_time = '18:00:00'
WHERE attendance_id = 102;

DELETE FROM Attendance
WHERE check_out_time IS NOT NULL AND check_out_time < check_in_time;

START TRANSACTION;

SAVEPOINT attendance_batch;

INSERT INTO Attendance (attendance_id, employee_id, check_in_time, check_out_time, attendance_date) VALUES
(103, 1, '09:15:00', '17:30:00', '2025-07-06'),
(104, 2, '10:00:00', '18:00:00', '2025-07-06');

COMMIT;
