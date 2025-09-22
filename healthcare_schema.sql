CREATE DATABASE healthcare;
USE healthcare;
CREATE TABLE Doctors(
DoctorID INT AUTO_INCREMENT PRIMARY KEY,
FirstName VARCHAR(50) NOT NULL,
SecondName VARCHAR(50) NOT NULL,
Specialization VARCHAR(50),
PhoneNumber VARCHAR(15),
Email VARCHAR(100) UNIQUE
);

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

CREATE TABLE Appointments(
AppointmentID INT AUTO_INCREMENT PRIMARY KEY,
PatientID INT,
DoctorID INT,
AppointmentDateTime DATETIME NOT NULL,
Reason TEXT,
Status TEXT DEFAULT 'SCHEDULED',

CONSTRAINT fk_patient_appointment FOREIGN KEY (PatientID) REFERENCES Patients(PatientID) ON DELETE CASCADE,
CONSTRAINT fk_doctor_appointment FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID) ON DELETE SET NULL
);


CREATE TABLE MedicalRecords(
RecodID INT AUTO_INCREMENT PRIMARY KEY,
PatientID INT,
DoctorID INT,
AppointmentID INT UNIQUE,
VisitDate DATE NOT NULL,
Diagnosis TEXT,
TreatmentPlan TEXT,
Prescription TEXT,

CONSTRAINT fk_patient_record FOREIGN KEY (PatientID) REFERENCES Patients(PatientID) ON DELETE CASCADE,
CONSTRAINT fk_doctor_record FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID) ON DELETE SET NULL,
CONSTRAINT fk_appointment_record FOREIGN KEY (AppointmentID) REFERENCES Appointments(AppointmentID) ON DELETE SET NULL 
);