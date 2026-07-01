CREATE DATABASE nhs_trust_db;
USE nhs_trust_db;
 
CREATE TABLE PATIENT (
    PatientID VARCHAR(10) NOT NULL,
    PatientName VARCHAR(100) NOT NULL,
    Address VARCHAR(255) NOT NULL,
    PRIMARY KEY (PatientID)
);
 
CREATE TABLE DOCTOR (
    DoctorID VARCHAR(10) NOT NULL,
    DoctorName VARCHAR(100) NOT NULL,
    DoctorSpecialty VARCHAR(100) NOT NULL,
    PRIMARY KEY (DoctorID)
);
 
CREATE TABLE CLINIC (
    ClinicID VARCHAR(10) NOT NULL,
    ClinicName VARCHAR(100) NOT NULL,
    ClinicAddress VARCHAR(255) NOT NULL,
    PRIMARY KEY (ClinicID)
);
 
CREATE TABLE MEDICATION (
    MedicationID VARCHAR(10) NOT NULL,
    MedicationName VARCHAR(100) NOT NULL,
    PRIMARY KEY (MedicationID)
    );
    
    CREATE TABLE APPOINTMENT (
    AppointmentID VARCHAR(10) NOT NULL,
    PatientID VARCHAR(10) NOT NULL,
    DoctorID VARCHAR(10) NOT NULL,
    ClinicID VARCHAR(10) NOT NULL,
    AppointmentDate DATE NOT NULL,
    AppointmentTime TIME NOT NULL,
    Notes VARCHAR(255),
    PRIMARY KEY (AppointmentID),
    FOREIGN KEY (PatientID) REFERENCES PATIENT(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES DOCTOR(DoctorID),
    FOREIGN KEY (ClinicID) REFERENCES CLINIC(ClinicID)
);
 
CREATE TABLE PRESCRIPTION (
    AppointmentID VARCHAR(10) NOT NULL,
    MedicationID VARCHAR(10) NOT NULL,
    PRIMARY KEY (AppointmentID, MedicationID),
    FOREIGN KEY (AppointmentID) REFERENCES APPOINTMENT(AppointmentID),
    FOREIGN KEY (MedicationID) REFERENCES MEDICATION(MedicationID)
);
INSERT INTO PATIENT (PatientID, PatientName, Address) VALUES
('P001', 'John Smith', '10 Main Street, London'),
('P002', 'Sarah Jenkins', '25 Park Lane, Manchester'),
('P003', 'David Taylor', '14 Orchard Road, Birmingham'),
('P004', 'Emma Watson', '88 Queens Road, Leeds'),
('P005', 'Michael Brown', '32 High Street, Bristol'),
('P006', 'Emily Davies', '71 Church Road, Liverpool'),
('P007', 'James Wilson', '55 Station Road, Newcastle'),
('P008', 'Olivia Evans', '12 Green Lane, Nottingham'),
('P009', 'William Thomas', '44 London Road, Sheffield'),
('P010', 'Sophia Roberts', '99 Victoria Road, Southampton');
 
INSERT INTO DOCTOR (DoctorID, DoctorName, DoctorSpecialty) VALUES
('D001', 'Dr Adams', 'Cardiology'),
('D002', 'Dr Carter', 'Dermatology'),
('D003', 'Dr Geller', 'Paediatrics'),
('D004', 'Dr House', 'Neurology'),
('D005', 'Dr Foster', 'General Practice'),
('D006', 'Dr Watson', 'Orthopaedics'),
('D007', 'Dr Gray', 'General Surgery'),
('D008', 'Dr Smith', 'Oncology'),
('D009', 'Dr Jones', 'Psychiatry'),
('D010', 'Dr Green', 'Endocrinology');
 
INSERT INTO CLINIC (ClinicID, ClinicName, ClinicAddress) VALUES
('C001', 'Clinic A', '10 Main Street, London'),
('C002', 'Clinic B', '45 Corporate Boulevard, Manchester'),
('C003', 'St Jude Hospital', '122 Medical Way, Birmingham'),
('C004', 'City Health Centre', '88 Queens Road, Leeds'),
('C005', 'West End Clinic', '32 High Street, Bristol'),
('C006', 'Riverside Medical', '71 Church Road, Liverpool'),
('C007', 'Northern Facility', '55 Station Road, Newcastle'),
('C008', 'Central Dispensary', '12 Green Lane, Nottingham'),
('C009', 'Southside Clinic', '44 London Road, Sheffield'),
('C010', 'Grace Hospital', '99 Victoria Road, Southampton');
 
INSERT INTO MEDICATION (MedicationID, MedicationName) VALUES
('M001', 'Aspirin'),
('M002', 'Paracetamol'),
('M003', 'Amoxicillin'),
('M004', 'Ibuprofen'),
('M005', 'Metformin'),
('M006', 'Atorvastatin'),
('M007', 'Omeprazole'),
('M008', 'Salbutamol'),
('M009', 'Lisinopril'),
('M010', 'Levothyroxine');

INSERT INTO APPOINTMENT (AppointmentID, PatientID, DoctorID, ClinicID, AppointmentDate, AppointmentTime, Notes) VALUES
('A001', 'P001', 'D001', 'C001', '2025-05-01', '10:00:00', 'Follow-up in 2 weeks'),
('A002', 'P002', 'D005', 'C002', '2025-05-03', '09:00:00', 'First visit'),
('A003', 'P003', 'D002', 'C003', '2025-05-05', '11:30:00', 'Skin assessment'),
('A004', 'P004', 'D003', 'C004', '2025-05-07', '14:00:00', 'Routine check'),
('A005', 'P005', 'D004', 'C005', '2025-05-09', '15:30:00', 'Neurology referral'),
('A006', 'P006', 'D006', 'C006', '2025-05-11', '08:45:00', 'Post-op review'),
('A007', 'P007', 'D007', 'C007', '2025-05-13', '10:15:00', 'Surgical consultation'),
('A008', 'P008', 'D009', 'C008', '2025-05-15', '13:00:00', 'Mental health review'),
('A009', 'P009', 'D008', 'C009', '2025-05-17', '16:00:00', 'Oncology follow-up'),
('A010', 'P010', 'D010', 'C010', '2025-05-19', '09:30:00', 'Hormone check');
 
INSERT INTO PRESCRIPTION (AppointmentID, MedicationID) VALUES
('A001', 'M001'),
('A001', 'M006'),
('A002', 'M002'),
('A003', 'M004'),
('A004', 'M003'),
('A005', 'M007'),
('A005', 'M005'),
('A006', 'M004'),
('A007', 'M002'),
('A008', 'M009'),
('A009', 'M006'),
('A010', 'M010');

SELECT 
    D.DoctorID,
    D.DoctorName,
    D.DoctorSpecialty,
    COUNT(A.AppointmentID) AS TotalAppointments
FROM DOCTOR D
LEFT JOIN APPOINTMENT A ON D.DoctorID = A.DoctorID
GROUP BY D.DoctorID, D.DoctorName, D.DoctorSpecialty
ORDER BY TotalAppointments DESC;

SELECT 
    C.ClinicID,
    C.ClinicName,
    C.ClinicAddress,
    COUNT(A.AppointmentID) AS AppointmentsHosted
FROM APPOINTMENT A
RIGHT JOIN CLINIC C ON A.ClinicID = C.ClinicID
GROUP BY C.ClinicID, C.ClinicName, C.ClinicAddress
ORDER BY AppointmentsHosted DESC;
 
 SELECT 
    A.AppointmentID,
    P.PatientName,
    D.DoctorName,
    D.DoctorSpecialty,
    C.ClinicName,
    A.AppointmentDate,
    A.AppointmentTime,
    A.Notes
FROM APPOINTMENT A
INNER JOIN PATIENT P ON A.PatientID = P.PatientID
INNER JOIN DOCTOR D ON A.DoctorID = D.DoctorID
INNER JOIN CLINIC C ON A.ClinicID = C.ClinicID
ORDER BY A.AppointmentDate;

SELECT 
    P.PatientID,
    P.PatientName,
    A.AppointmentID,
    A.AppointmentDate
FROM PATIENT P
LEFT JOIN APPOINTMENT A ON P.PatientID = A.PatientID

UNION

SELECT 
    P.PatientID,
    P.PatientName,
    A.AppointmentID,
    A.AppointmentDate
FROM PATIENT P
RIGHT JOIN APPOINTMENT A ON P.PatientID = A.PatientID;

SELECT 
    M.MedicationID,
    M.MedicationName,
    COUNT(PR.AppointmentID) AS TimesPrescribed
FROM MEDICATION M
LEFT JOIN PRESCRIPTION PR ON M.MedicationID = PR.MedicationID
GROUP BY M.MedicationID, M.MedicationName
ORDER BY TimesPrescribed DESC;


DELIMITER //

CREATE PROCEDURE GetPatientMedications(IN p_PatientID VARCHAR(10))
BEGIN
    SELECT 
        P.PatientName,
        A.AppointmentID,
        A.AppointmentDate,
        M.MedicationName
    FROM APPOINTMENT A
    INNER JOIN PATIENT P ON A.PatientID = P.PatientID
    INNER JOIN PRESCRIPTION PR ON A.AppointmentID = PR.AppointmentID
    INNER JOIN MEDICATION M ON PR.MedicationID = M.MedicationID
    WHERE A.PatientID = p_PatientID;
END //

DELIMITER ;


DELIMITER //

CREATE TRIGGER trg_ValidateAppointmentDate
BEFORE INSERT ON APPOINTMENT
FOR EACH ROW
BEGIN
    IF NEW.AppointmentDate < CURDATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Cannot schedule an appointment in the past.';
    END IF;
END //

DELIMITER ;
INSERT INTO APPOINTMENT (AppointmentID, PatientID, DoctorID, ClinicID, AppointmentDate, AppointmentTime, Notes)
VALUES ('A999', 'P001', 'D001', 'C001', '2020-01-01', '10:00:00', 'Test past date');

CREATE USER 'admin_user'@'localhost' IDENTIFIED BY 'Admin@123';
CREATE USER 'doctor_user'@'localhost' IDENTIFIED BY 'Doctor@123';
CREATE USER 'receptionist_user'@'localhost' IDENTIFIED BY 'Recep@123';
CREATE USER 'patient_user'@'localhost' IDENTIFIED BY 'Patient@123';

GRANT ALL PRIVILEGES ON nhs_trust_db.* TO 'admin_user'@'localhost';
GRANT SELECT, INSERT, UPDATE ON nhs_trust_db.PATIENT TO 'doctor_user'@'localhost';
GRANT SELECT, INSERT, UPDATE ON nhs_trust_db.APPOINTMENT TO 'doctor_user'@'localhost';
GRANT SELECT, INSERT, UPDATE ON nhs_trust_db.PRESCRIPTION TO 'doctor_user'@'localhost';
GRANT SELECT ON nhs_trust_db.MEDICATION TO 'doctor_user'@'localhost';

-- RECEPTIONIST: manages appointments and views patient/clinic details
GRANT SELECT, INSERT, UPDATE ON nhs_trust_db.APPOINTMENT TO 'receptionist_user'@'localhost';
GRANT SELECT ON nhs_trust_db.PATIENT TO 'receptionist_user'@'localhost';
GRANT SELECT ON nhs_trust_db.CLINIC TO 'receptionist_user'@'localhost';

-- PATIENT: can only view their own appointments and medication data
GRANT SELECT ON nhs_trust_db.APPOINTMENT TO 'patient_user'@'localhost';
GRANT SELECT ON nhs_trust_db.MEDICATION TO 'patient_user'@'localhost';

FLUSH PRIVILEGES;

ALTER TABLE PATIENT ADD COLUMN PatientPassword VARCHAR(255);
UPDATE PATIENT SET PatientPassword = SHA2('JohnSmith@2025', 256) WHERE PatientID = 'P001';
UPDATE PATIENT SET PatientPassword = SHA2('SarahJenkins@2025', 256) WHERE PatientID = 'P002';
UPDATE PATIENT SET PatientPassword = SHA2('DavidTaylor@2025', 256) WHERE PatientID = 'P003';
UPDATE PATIENT SET PatientPassword = SHA2('EmmaWatson@2025', 256) WHERE PatientID = 'P004';
UPDATE PATIENT SET PatientPassword = SHA2('MichaelBrown@2025', 256) WHERE PatientID = 'P005';
UPDATE PATIENT SET PatientPassword = SHA2('EmilyDavies@2025', 256) WHERE PatientID = 'P006';
UPDATE PATIENT SET PatientPassword = SHA2('JamesWilson@2025', 256) WHERE PatientID = 'P007';
UPDATE PATIENT SET PatientPassword = SHA2('OliviaEvans@2025', 256) WHERE PatientID = 'P008';
UPDATE PATIENT SET PatientPassword = SHA2('WilliamThomas@2025', 256) WHERE PatientID = 'P009';
UPDATE PATIENT SET PatientPassword = SHA2('SophiaRoberts@2025', 256) WHERE PatientID = 'P010';

SELECT 
    PatientID,
    PatientName,
    PatientPassword
FROM PATIENT;