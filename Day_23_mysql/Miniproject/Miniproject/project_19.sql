-- 19. Payroll & Salary System

CREATE DATABASE IF NOT EXISTS PayrollDB;
USE PayrollDB;

CREATE TABLE IF NOT EXISTS Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Salaries (
    salary_id INT PRIMARY KEY,
    employee_id INT NOT NULL,
    month_year VARCHAR(10) NOT NULL,
    base_salary DECIMAL(10,2) CHECK (base_salary >= 5000),
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);

CREATE TABLE IF NOT EXISTS Deductions (
    deduction_id INT PRIMARY KEY,
    salary_id INT NOT NULL,
    deduction_reason VARCHAR(100),
    amount DECIMAL(10,2),
    FOREIGN KEY (salary_id) REFERENCES Salaries(salary_id)
);

INSERT INTO Employees (employee_id, employee_name) VALUES
(1, 'Deepak Verma'),
(2, 'Lakshmi Raj');

INSERT INTO Salaries (salary_id, employee_id, month_year, base_salary) VALUES
(101, 1, '2025-07', 12000.00),
(102, 2, '2025-07', 15000.00);

INSERT INTO Deductions (deduction_id, salary_id, deduction_reason, amount) VALUES
(201, 101, 'Late Arrival', 500.00),
(202, 102, 'Medical Leave', 1000.00);

UPDATE Salaries
SET base_salary = base_salary + 2000
WHERE salary_id = 101;

DELETE FROM Salaries
WHERE month_year < '2023-07';

START TRANSACTION;

SAVEPOINT salary_entry;

INSERT INTO Salaries (salary_id, employee_id, month_year, base_salary) VALUES
(103, 1, '2025-08', 12500.00);

INSERT INTO Deductions (deduction_id, salary_id, deduction_reason, amount) VALUES
(203, 103, 'Tax Deduction', 1500.00);

COMMIT;
