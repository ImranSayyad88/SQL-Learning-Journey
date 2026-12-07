CREATE DATABASE HOSPITAL;

UsE HOSPITAL;

DROP TABLE Patient;

CREATE TABLE Patient (
	patient_ID INT PRIMARY KEY,
    name VARCHAR(100),
    age INT CHECK (age >0 ),
    gender ENUM('male','female','other'),
    phone_number INT NOT NULL CHECK (phone_number REGEXP '[0-9]{10}$'),
    city VARCHAR(100)
    );

CREATE TABLE Doctor(
	doctor_ID INT PRIMARY KEY,
    name VARCHAR(100),
    specialization VARCHAR(100),
    consultation_fee INT CHECK (consultation_fee > 0)
    );
    
CREATE TABLE Appoinment(
	appointment_ID INT PRIMARY KEY, 
    patient_ID INT NOT NULL ,
    doctor_ID INT NOT NULL,
    appointment_date DATE,
    appointment_time TIME,
    appointment_status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled'
    )

    