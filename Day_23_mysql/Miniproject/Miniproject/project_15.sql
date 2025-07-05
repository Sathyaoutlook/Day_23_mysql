-- 15. Clinic Appointment Scheduler

CREATE DATABASE IF NOT EXISTS ClinicDB;
USE ClinicDB;

CREATE TABLE IF NOT EXISTS Doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS Appointments (
    appointment_id INT PRIMARY KEY,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

INSERT INTO Doctors (doctor_id, doctor_name) VALUES
(1, 'Dr. Shankar Reddy'),
(2, 'Dr. Anjali Singh');

INSERT INTO Patients (patient_id, patient_name) VALUES
(1, 'Rahul Dev'),
(2, 'Sowmya Menon');

INSERT INTO Appointments (appointment_id, doctor_id, patient_id, appointment_date, status) VALUES
(101, 1, 1, '2025-07-10', 'Scheduled'),
(102, 2, 2, '2025-07-11', 'Cancelled');

UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 101;

DELETE FROM Appointments
WHERE status = 'Cancelled';

START TRANSACTION;

SAVEPOINT batch_schedule;

INSERT INTO Appointments (appointment_id, doctor_id, patient_id, appointment_date, status) VALUES
(103, 1, 2, '2025-07-12', 'Scheduled'),
(104, 2, 1, '2025-07-13', 'Scheduled');


COMMIT;
