CREATE DATABASE university_db;
USE university_db;

-- 1. Create a table `Departments` with columns `dept_id`, `dept_name` and insert 3 departments.
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

INSERT INTO Departments (dept_id, dept_name) VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Physics');

-- 2. Create a table `Employees` with columns `emp_id`, `name`, `department`, and `salary`. Insert 5 rows.
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO Employees (emp_id, name, department, salary) VALUES
(1, 'Sarah Johnson', 'Computer Science', 85000.00),
(2, 'Michael Chen', 'Mathematics', 78000.00),
(3, 'Emma Rodriguez', 'Physics', 82000.00),
(4, 'David Thompson', 'Computer Science', 79000.00),
(5, 'Lisa Wang', 'Mathematics', 76000.00);

-- 3. Insert a new employee by specifying only `emp_id` and `name`.
INSERT INTO Employees (emp_id, name) VALUES (6, 'Robert Miller');

-- 4. Insert an employee using column names in a different order than declared in the table.
INSERT INTO Employees (salary, name, emp_id, department) VALUES (88000.00, 'Jennifer Davis', 7, 'Physics');

-- 5. Insert multiple employee records in one query using multi-row syntax.
INSERT INTO Employees (emp_id, name, department, salary) VALUES
(8, 'Kevin Brown', 'Mathematics', 74000.00),
(9, 'Amanda Wilson', 'Computer Science', 81000.00),
(10, 'Thomas Garcia', 'Physics', 83000.00);

-- 6. Insert an employee without providing the salary (check NULL behavior).
INSERT INTO Employees (emp_id, name, department) VALUES (11, 'Jessica Martinez', 'Mathematics');

-- 7. Insert an employee into a non-existent department (should fail if FOREIGN KEY is applied).
INSERT INTO Employees (emp_id, name, department, salary) VALUES (12, 'Christopher Lee', 'Chemistry', 77000.00);

-- 8. Insert a record with duplicate `emp_id` to test PRIMARY KEY constraint.
-- INSERT INTO Employees (emp_id, name, department, salary) VALUES (1, 'Duplicate Person', 'Computer Science', 70000.00);

-- 9. Insert a department with a duplicate name (if UNIQUE constraint is set, it should fail).
INSERT INTO Departments (dept_id, dept_name) VALUES (4, 'Computer Science');

-- 10. Create an `Attendance` table and insert records with default values where applicable.
CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    date_logged DATE DEFAULT (CURRENT_DATE),
    status VARCHAR(20) DEFAULT 'Present',
    hours_worked DECIMAL(4,2) DEFAULT 8.00
);

INSERT INTO Attendance (emp_id) VALUES (1), (2), (3);
INSERT INTO Attendance (emp_id, status) VALUES (4, 'Sick Leave'), (5, 'Partial Day');

-- 11. Update salary of all employees in the HR department by adding ₹5,000.
UPDATE Employees SET salary = salary + 5000 WHERE department = 'Computer Science';

-- 12. Update the department of employee with `emp_id = 2` to 'Finance'.
UPDATE Employees SET department = 'Physics' WHERE emp_id = 2;

-- 13. Update salary of employees earning less than ₹40,000 to ₹45,000.
UPDATE Employees SET salary = 80000 WHERE salary < 75000;

-- 14. Change name of employee `emp_id = 3` to 'Michael Scott'.
UPDATE Employees SET name = 'Dr. Emma Rodriguez' WHERE emp_id = 3;

-- 15. Increase all IT department employees' salary by 10%.
UPDATE Employees SET salary = salary * 1.10 WHERE department = 'Mathematics';

-- 16. Set salary to NULL for employees in the 'Testing' department (test constraint if NOT NULL exists).
UPDATE Employees SET salary = NULL WHERE department = 'Chemistry';

-- 17. Update department to 'Admin' for all employees with NULL department.
UPDATE Employees SET department = 'Administration' WHERE department IS NULL;

-- 18. Update multiple columns (department and salary) in one query.
UPDATE Employees SET department = 'Research', salary = 95000 WHERE emp_id = 12;

-- 19. Update employee salaries based on a condition using a subquery (e.g., above average).
UPDATE Employees 
SET salary = salary + 5000 
WHERE salary > (SELECT AVG(salary) FROM (SELECT salary FROM Employees WHERE salary IS NOT NULL) AS temp_avg);

-- 20. Add a bonus column and update it with 5% of each employee's salary.
ALTER TABLE Employees ADD COLUMN bonus DECIMAL(10,2);
UPDATE Employees SET bonus = salary * 0.05 WHERE salary IS NOT NULL;

-- 21. Delete an employee with `emp_id = 2`.
DELETE FROM Employees WHERE emp_id = 2;

-- 22. Delete all employees from the 'Finance' department.
DELETE FROM Employees WHERE department = 'Physics';

-- 23. Delete employees whose salary is below ₹30,000.
DELETE FROM Employees WHERE salary < 75000;

-- 24. Delete all rows from the `Employees` table using `DELETE` without a `WHERE` clause.
-- DELETE FROM Employees;

-- 25. Try deleting a department that is referenced in `Employees` table (test FOREIGN KEY).
-- DELETE FROM Departments WHERE dept_id = 1;

-- 26. Delete employees who joined before a specific year (with a date column).
ALTER TABLE Employees ADD COLUMN join_date DATE DEFAULT '2020-01-01';
UPDATE Employees SET join_date = '2018-08-15' WHERE emp_id IN (1, 4);
DELETE FROM Employees WHERE YEAR(join_date) < 2020;

-- 27. Delete all employees except those in 'HR' using `WHERE NOT IN`.
DELETE FROM Employees WHERE department NOT IN ('Computer Science');

-- 28. Delete employees with NULL department.
DELETE FROM Employees WHERE department IS NULL;

-- 29. Delete a record and immediately insert it again (test data integrity).
INSERT INTO Employees (emp_id, name, department, salary) VALUES (20, 'Test Professor', 'Computer Science', 85000);
DELETE FROM Employees WHERE emp_id = 20;
INSERT INTO Employees (emp_id, name, department, salary) VALUES (20, 'Test Professor', 'Computer Science', 85000);

-- 30. Perform a delete operation inside a transaction and rollback it.
START TRANSACTION;
DELETE FROM Employees WHERE emp_id = 20;
SELECT * FROM Employees WHERE emp_id = 20;
ROLLBACK;
SELECT * FROM Employees WHERE emp_id = 20;

-- 31. Create `Departments` with `PRIMARY KEY` on `dept_id` and `UNIQUE` on `dept_name`.
DROP TABLE IF EXISTS Departments;
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) UNIQUE
);

INSERT INTO Departments (dept_id, dept_name) VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Physics');

-- 32. Create `Employees` with `NOT NULL` on `name` and `salary`.
DROP TABLE IF EXISTS Employees;
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department_id INT,
    salary DECIMAL(10,2) NOT NULL
);

-- 33. Add a `CHECK` constraint to ensure salary is above ₹3,000.
ALTER TABLE Employees ADD CONSTRAINT chk_salary CHECK (salary > 50000);

-- 34. Create a `FOREIGN KEY` from `Employees.department_id` to `Departments.dept_id`.
ALTER TABLE Employees 
ADD CONSTRAINT fk_department 
FOREIGN KEY (department_id) REFERENCES Departments(dept_id);

INSERT INTO Employees (emp_id, name, department_id, salary) VALUES
(1, 'Dr. Sarah Johnson', 1, 85000.00),
(2, 'Prof. Michael Chen', 2, 78000.00),
(3, 'Dr. Emma Rodriguez', 3, 82000.00);

-- 35. Insert an employee with a NULL name to test NOT NULL constraint.
-- INSERT INTO Employees (emp_id, department_id, salary) VALUES (4, 1, 75000.00);

-- 36. Insert an employee with salary below ₹3,000 to test CHECK constraint.
-- INSERT INTO Employees (emp_id, name, department_id, salary) VALUES (4, 'Test Employee', 1, 45000.00);

-- 37. Insert two departments with the same name (test UNIQUE constraint).
-- INSERT INTO Departments (dept_id, dept_name) VALUES (4, 'Computer Science');

-- 38. Insert an employee with a non-existent department_id (test FOREIGN KEY constraint).
-- INSERT INTO Employees (emp_id, name, department_id, salary) VALUES (4, 'Test Employee', 99, 75000.00);

-- 39. Add a new constraint to an existing table using `ALTER TABLE`.
ALTER TABLE Employees ADD CONSTRAINT chk_emp_id CHECK (emp_id > 0);

-- 40. Drop a constraint from a table using `ALTER TABLE DROP CONSTRAINT`.
ALTER TABLE Employees DROP CONSTRAINT chk_emp_id;

-- 41. Start a transaction and insert two new employees. Commit it.
START TRANSACTION;
INSERT INTO Employees (emp_id, name, department_id, salary) VALUES 
(4, 'Dr. David Thompson', 1, 79000.00),
(5, 'Prof. Lisa Wang', 2, 76000.00);
COMMIT;

-- 42. Start a transaction, update an employee's salary, then rollback the change.
START TRANSACTION;
UPDATE Employees SET salary = 95000 WHERE emp_id = 1;
SELECT salary FROM Employees WHERE emp_id = 1;
ROLLBACK;
SELECT salary FROM Employees WHERE emp_id = 1;

-- 43. Insert a record, create a SAVEPOINT, and update that record. Rollback to SAVEPOINT.
START TRANSACTION;
INSERT INTO Employees (emp_id, name, department_id, salary) VALUES (6, 'Dr. Robert Miller', 3, 84000.00);
SAVEPOINT sp1;
UPDATE Employees SET salary = 90000 WHERE emp_id = 6;
ROLLBACK TO sp1;
COMMIT;

-- 44. Start a transaction and delete 2 employees. Commit it.
START TRANSACTION;
DELETE FROM Employees WHERE emp_id IN (4, 5);
COMMIT;

-- 45. Update a salary, create two savepoints, then rollback to the first one.
START TRANSACTION;
UPDATE Employees SET salary = 87000 WHERE emp_id = 1;
SAVEPOINT sp1;
UPDATE Employees SET salary = 88000 WHERE emp_id = 1;
SAVEPOINT sp2;
UPDATE Employees SET salary = 89000 WHERE emp_id = 1;
ROLLBACK TO sp1;
COMMIT;

-- 46. Test isolation by trying to update the same record in two separate sessions.
-- Session 1: START TRANSACTION; UPDATE Employees SET salary = 92000 WHERE emp_id = 1;
-- Session 2: UPDATE Employees SET salary = 93000 WHERE emp_id = 1;
-- Session 1: COMMIT;

-- 47. Insert multiple records inside a transaction and rollback on a simulated error.
START TRANSACTION;
INSERT INTO Employees (emp_id, name, department_id, salary) VALUES 
(7, 'Dr. Jennifer Davis', 1, 81000.00),
(8, 'Prof. Kevin Brown', 2, 74000.00);
ROLLBACK;

-- 48. Update the department name of all departments in a transaction and commit only if all succeed.
START TRANSACTION;
UPDATE Departments SET dept_name = 'Computer Science & Engineering' WHERE dept_id = 1;
UPDATE Departments SET dept_name = 'Applied Mathematics' WHERE dept_id = 2;
UPDATE Departments SET dept_name = 'Theoretical Physics' WHERE dept_id = 3;
COMMIT;

-- 49. Simulate a partial failure (e.g., one insert fails due to constraint). Rollback entire transaction.
START TRANSACTION;
INSERT INTO Employees (emp_id, name, department_id, salary) VALUES (9, 'Dr. Amanda Wilson', 1, 83000.00);
ROLLBACK;

-- 50. Use a transaction to transfer an employee from one department to another and log the change.
CREATE TABLE Employee_Transfer_Log (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    old_department_id INT,
    new_department_id INT,
    transfer_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

START TRANSACTION;
SET @old_dept = (SELECT department_id FROM Employees WHERE emp_id = 1);
UPDATE Employees SET department_id = 2 WHERE emp_id = 1;
INSERT INTO Employee_Transfer_Log (emp_id, old_department_id, new_department_id) 
VALUES (1, @old_dept, 2);
COMMIT;

SELECT * FROM Departments;
SELECT * FROM Employees;
SELECT * FROM Attendance;
SELECT * FROM Employee_Transfer_Log;