-- 6. Library Management System

CREATE DATABASE IF NOT EXISTS LibraryDB;
USE LibraryDB;

CREATE TABLE IF NOT EXISTS Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author VARCHAR(100) NOT NULL,
    available BOOLEAN NOT NULL
);

CREATE TABLE IF NOT EXISTS Members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS BorrowRecords (
    record_id INT PRIMARY KEY,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    CHECK (return_date IS NULL OR borrow_date <= return_date)
);

INSERT INTO Books (book_id, title, author, available) VALUES
(1, 'Data Science 101', 'Dr. John Lee', TRUE),
(2, 'Advanced SQL', 'Emily White', TRUE);

INSERT INTO Members (member_id, member_name) VALUES
(1, 'Naveen Kumar'),
(2, 'Anitha S');

INSERT INTO BorrowRecords (record_id, book_id, member_id, borrow_date, return_date) VALUES
(101, 1, 1, '2025-07-01', '2025-07-10');

UPDATE Books SET available = FALSE WHERE book_id = 1;

DELETE FROM BorrowRecords WHERE return_date < '2024-01-01';

START TRANSACTION;

SAVEPOINT borrow_books;

INSERT INTO BorrowRecords (record_id, book_id, member_id, borrow_date, return_date) VALUES
(102, 2, 2, '2025-07-05', '2025-07-12');

UPDATE Books SET available = FALSE WHERE book_id = 2;

COMMIT;
