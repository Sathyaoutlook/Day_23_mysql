-- 14. Online Exam System

CREATE DATABASE IF NOT EXISTS ExamDB;
USE ExamDB;

CREATE TABLE IF NOT EXISTS Candidates (
    candidate_id INT PRIMARY KEY,
    candidate_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Exams (
    exam_id INT PRIMARY KEY,
    exam_name VARCHAR(100) NOT NULL,
    exam_date DATE NOT NULL
);

CREATE TABLE IF NOT EXISTS Results (
    result_id INT PRIMARY KEY,
    candidate_id INT NOT NULL,
    exam_id INT NOT NULL,
    marks INT CHECK (marks >= 0 AND marks <= 100),
    FOREIGN KEY (candidate_id) REFERENCES Candidates(candidate_id),
    FOREIGN KEY (exam_id) REFERENCES Exams(exam_id)
);

INSERT INTO Candidates (candidate_id, candidate_name) VALUES
(1, 'Sandeep Nair'),
(2, 'Preethi Raj');

INSERT INTO Exams (exam_id, exam_name, exam_date) VALUES
(101, 'SQL Certification', '2025-07-10'),
(102, 'Data Structures Test', '2025-07-12');

INSERT INTO Results (result_id, candidate_id, exam_id, marks) VALUES
(1001, 1, 101, 85),
(1002, 2, 102, 92);

UPDATE Results
SET marks = 95
WHERE result_id = 1002;

DELETE FROM Results
WHERE marks < 0 OR marks > 100;

START TRANSACTION;

SAVEPOINT before_certificate;


INSERT INTO Results (result_id, candidate_id, exam_id, marks) VALUES
(1003, 1, 102, 88);


ROLLBACK TO before_certificate;

COMMIT;
