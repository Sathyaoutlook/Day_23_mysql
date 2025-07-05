-- 3. Hospital Patient Records

CREATE DATABASE IF NOT EXISTS HospitalDB;
USE HospitalDB;

CREATE TABLE IF NOT EXISTS Doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    doctor_id INT NOT NULL,
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

CREATE TABLE IF NOT EXISTS Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    treatment_status VARCHAR(50),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

INSERT INTO Doctors (doctor_id, doctor_name, email) VALUES
(1, 'Dr. Thomas', 'thomas@example.com'),
(2, 'Dr. Rachel', 'rachel@example.com');

INSERT INTO Patients (patient_id, patient_name, doctor_id) VALUES
(100, 'Mark Watson', 1),
(101, 'Sara Khan', 2);

INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, treatment_status) VALUES
(1001, 100, 1, '2025-07-01', 'Scheduled'),
(1002, 101, 2, '2025-07-02', 'In Progress');

UPDATE Appointments
SET treatment_status = 'Completed'
WHERE appointment_id = 1002;

DELETE FROM Appointments WHERE appointment_id = 1001;

START TRANSACTION;

SAVEPOINT patient_entry;

INSERT INTO Patients (patient_id, patient_name, doctor_id) VALUES
(102, 'Aman Gill', 1);

INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, treatment_status) VALUES
(1003, 102, 1, '2025-07-03', 'Scheduled');

ROLLBACK TO patient_entry;

COMMIT;
