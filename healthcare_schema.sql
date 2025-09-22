-- Database Creation
-- This command creates the healthcare database.
CREATE DATABASE IF NOT EXISTS healthcare;
USE healthcare;

-- Table: Doctors
-- Stores information about the doctors in the healthcare system.
CREATE TABLE Doctors(
    DoctorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    SecondName VARCHAR(50) NOT NULL,
    Specialization VARCHAR(50),
    PhoneNumber VARCHAR(15),
    Email VARCHAR(100) UNIQUE
);

-- Table: Patients
-- Stores information about the patients.
CREATE TABLE Patients(
    PatientID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    SecondName VARCHAR(50) NOT NULL,
    DateOfBirth DATE,
    Gender VARCHAR(10),
    Address VARCHAR(255),
    PhoneNumber VARCHAR(15),
    Email VARCHAR(100) UNIQUE
);

-- Table: Appointments
-- Manages appointment scheduling between doctors and patients.
CREATE TABLE Appointments(
    AppointmentID INT AUTO_INCREMENT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentDateTime DATETIME NOT NULL,
    Reason TEXT,
    Status VARCHAR(20) DEFAULT 'SCHEDULED', -- e.g., SCHEDULED, COMPLETED, CANCELED

    -- Foreign key to link with the Patients table.
    -- If a patient is deleted, their appointments are also deleted.
    CONSTRAINT fk_patient_appointment FOREIGN KEY (PatientID) REFERENCES Patients(PatientID) ON DELETE CASCADE,

    -- Foreign key to link with the Doctors table.
    -- If a doctor's record is removed, the link in the appointment is set to NULL.
    CONSTRAINT fk_doctor_appointment FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID) ON DELETE SET NULL
);


-- Table: MedicalRecords
-- Stores the medical history and records for each patient visit.
CREATE TABLE MedicalRecords(
    RecordID INT AUTO_INCREMENT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentID INT UNIQUE, -- Each medical record is linked to a unique appointment
    VisitDate DATE NOT NULL,
    Diagnosis TEXT,
    TreatmentPlan TEXT,
    Prescription TEXT,

    -- Foreign key to link with the Patients table.
    -- If a patient is deleted, their medical records are also deleted.
    CONSTRAINT fk_patient_record FOREIGN KEY (PatientID) REFERENCES Patients(PatientID) ON DELETE CASCADE,
    
    -- Foreign key to link with the Doctors table.
    -- If a doctor is removed, the link in the medical record is set to NULL.
    CONSTRAINT fk_doctor_record FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID) ON DELETE SET NULL,

    -- Foreign key to link with the Appointments table.
    -- If an appointment is deleted, the link in the medical record is set to NULL.
    CONSTRAINT fk_appointment_record FOREIGN KEY (AppointmentID) REFERENCES Appointments(AppointmentID) ON DELETE SET NULL
);
