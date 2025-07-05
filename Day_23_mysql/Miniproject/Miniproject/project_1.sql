-- 1. Employee Management System

CREATE DATABASE IF NOT EXISTS EmployeeDB;
USE EmployeeDB;

CREATE TABLE IF NOT EXISTS Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10, 2) CHECK (salary > 3000),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(dept_id)
);

INSERT INTO Departments (dept_id, dept_name) VALUES
(1, 'HR'),
(2, 'Finance'),
(3, 'Engineering');

INSERT INTO Employees (emp_id, emp_name, salary, department_id) VALUES
(101, 'Alice', 5000, 1),
(102, 'Bob', 6000, 2),
(103, 'Charlie', 8000, 3);

UPDATE Employees
SET department_id = 2
WHERE emp_id = 101;

UPDATE Employees
SET salary = 9000
WHERE emp_id = 102;

DELETE FROM Employees
WHERE emp_id = 103;

START TRANSACTION;

SAVEPOINT before_hiring;

INSERT INTO Employees (emp_id, emp_name, salary, department_id) VALUES
(104, 'David', 7200, 1);

INSERT INTO Employees (emp_id, emp_name, salary, department_id) VALUES
(105, 'Emma', 7500, 3);

COMMIT;
