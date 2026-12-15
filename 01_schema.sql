-- =====================================================================
-- MediCore: National Healthcare and Hospital Management System
-- File 1 of 4: Schema (DDL)    Works on MySQL 8+ and MariaDB 10.5+
-- =====================================================================
DROP DATABASE IF EXISTS medicore;
CREATE DATABASE medicore CHARACTER SET utf8mb4;
USE medicore;

-- ---------- Hospitals and structure ----------
CREATE TABLE Hospital (
    hospital_id  INT AUTO_INCREMENT PRIMARY KEY,
    name         VARCHAR(100) NOT NULL UNIQUE,
    type         ENUM('Public','Private') NOT NULL,
    city         VARCHAR(50)  NOT NULL,
    province     VARCHAR(50)  NOT NULL,
    phone        VARCHAR(20)
);

CREATE TABLE Department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    hospital_id   INT NOT NULL,
    name          VARCHAR(60) NOT NULL,
    CONSTRAINT uq_dept UNIQUE (hospital_id, name),
    CONSTRAINT fk_dept_hosp FOREIGN KEY (hospital_id) REFERENCES Hospital(hospital_id)
        ON DELETE CASCADE
);

-- ---------- Staff (supertype) and Doctor / Nurse (subtypes) ----------
CREATE TABLE Staff (
    staff_id      INT AUTO_INCREMENT PRIMARY KEY,
    department_id INT NOT NULL,
    first_name    VARCHAR(40) NOT NULL,
    last_name     VARCHAR(40) NOT NULL,
    role          ENUM('Doctor','Nurse','Technician','Admin') NOT NULL,
    phone         VARCHAR(20),
    hire_date     DATE NOT NULL,
    CONSTRAINT fk_staff_dept FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

CREATE TABLE Doctor (
    staff_id         INT PRIMARY KEY,
    specialization   VARCHAR(60) NOT NULL,
    license_no       VARCHAR(20) NOT NULL UNIQUE,
    consultation_fee DECIMAL(8,2) NOT NULL CHECK (consultation_fee >= 0),
    CONSTRAINT fk_doc_staff FOREIGN KEY (staff_id) REFERENCES Staff(staff_id) ON DELETE CASCADE
);

CREATE TABLE Nurse (
    staff_id      INT PRIMARY KEY,
    shift         ENUM('Morning','Evening','Night') NOT NULL,
    qualification VARCHAR(60) NOT NULL,
    CONSTRAINT fk_nurse_staff FOREIGN KEY (staff_id) REFERENCES Staff(staff_id) ON DELETE CASCADE
);

-- ---------- Patients ----------
CREATE TABLE Patient (
    patient_id    INT AUTO_INCREMENT PRIMARY KEY,
    cnic          CHAR(15) NOT NULL UNIQUE,            -- format 12345-1234567-1
    first_name    VARCHAR(40) NOT NULL,
    last_name     VARCHAR(40) NOT NULL,
    gender        ENUM('Male','Female','Other') NOT NULL,
    date_of_birth DATE NOT NULL,
    blood_group   ENUM('A+','A-','B+','B-','AB+','AB-','O+','O-'),
    phone         VARCHAR(20),
    city          VARCHAR(50),
    registered_on DATE NOT NULL
);

-- ---------- Appointments, diagnoses, prescriptions, lab tests ----------
CREATE TABLE Appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id     INT NOT NULL,
    doctor_id      INT NOT NULL,
    appt_date      DATE NOT NULL,
    appt_time      TIME NOT NULL,
    status         ENUM('Scheduled','Completed','Cancelled','No-Show') NOT NULL DEFAULT 'Scheduled',
    reason         VARCHAR(150),
    CONSTRAINT uq_doctor_slot UNIQUE (doctor_id, appt_date, appt_time),   -- no double booking
    CONSTRAINT fk_appt_pat FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    CONSTRAINT fk_appt_doc FOREIGN KEY (doctor_id)  REFERENCES Doctor(staff_id)
);

CREATE TABLE Disease (
    disease_id INT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(80) NOT NULL UNIQUE,
    icd_code   VARCHAR(10) NOT NULL UNIQUE
);

CREATE TABLE Diagnosis (                      -- Appointment M:N Disease
    appointment_id INT NOT NULL,
    disease_id     INT NOT NULL,
    notes          VARCHAR(200),
    PRIMARY KEY (appointment_id, disease_id),
    CONSTRAINT fk_diag_appt FOREIGN KEY (appointment_id) REFERENCES Appointment(appointment_id) ON DELETE CASCADE,
    CONSTRAINT fk_diag_dis  FOREIGN KEY (disease_id)     REFERENCES Disease(disease_id)
);

CREATE TABLE Medicine (
    medicine_id INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(80) NOT NULL UNIQUE,
    form        ENUM('Tablet','Capsule','Syrup','Injection','Inhaler','Cream') NOT NULL,
    unit_price  DECIMAL(8,2) NOT NULL CHECK (unit_price > 0)
);

CREATE TABLE Prescription (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id  INT NOT NULL UNIQUE,         -- one prescription per appointment
    issued_date     DATE NOT NULL,
    CONSTRAINT fk_presc_appt FOREIGN KEY (appointment_id) REFERENCES Appointment(appointment_id) ON DELETE CASCADE
);

CREATE TABLE PrescriptionItem (               -- Prescription M:N Medicine
    prescription_id INT NOT NULL,
    medicine_id     INT NOT NULL,
    dosage          VARCHAR(40) NOT NULL,
    quantity        INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (prescription_id, medicine_id),
    CONSTRAINT fk_pi_presc FOREIGN KEY (prescription_id) REFERENCES Prescription(prescription_id) ON DELETE CASCADE,
    CONSTRAINT fk_pi_med   FOREIGN KEY (medicine_id)     REFERENCES Medicine(medicine_id)
);

CREATE TABLE LabTest (
    test_id INT AUTO_INCREMENT PRIMARY KEY,
    name    VARCHAR(80) NOT NULL UNIQUE,
    price   DECIMAL(8,2) NOT NULL CHECK (price > 0)
);

CREATE TABLE LabOrder (                       -- Appointment M:N LabTest
    order_id       INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    test_id        INT NOT NULL,
    ordered_on     DATE NOT NULL,
    status         ENUM('Pending','Completed') NOT NULL DEFAULT 'Pending',
    result         VARCHAR(100),
    CONSTRAINT fk_lab_appt FOREIGN KEY (appointment_id) REFERENCES Appointment(appointment_id) ON DELETE CASCADE,
    CONSTRAINT fk_lab_test FOREIGN KEY (test_id)        REFERENCES LabTest(test_id)
);

-- ---------- Wards, beds, admissions ----------
CREATE TABLE Ward (
    ward_id      INT AUTO_INCREMENT PRIMARY KEY,
    hospital_id  INT NOT NULL,
    name         VARCHAR(60) NOT NULL,
    type         ENUM('General','ICU','Private','Emergency','Maternity') NOT NULL,
    daily_charge DECIMAL(8,2) NOT NULL CHECK (daily_charge >= 0),
    CONSTRAINT uq_ward UNIQUE (hospital_id, name),
    CONSTRAINT fk_ward_hosp FOREIGN KEY (hospital_id) REFERENCES Hospital(hospital_id) ON DELETE CASCADE
);

CREATE TABLE Bed (
    bed_id     INT AUTO_INCREMENT PRIMARY KEY,
    ward_id    INT NOT NULL,
    bed_number INT NOT NULL,
    status     ENUM('Available','Occupied','Maintenance') NOT NULL DEFAULT 'Available',
    CONSTRAINT uq_bed UNIQUE (ward_id, bed_number),
    CONSTRAINT fk_bed_ward FOREIGN KEY (ward_id) REFERENCES Ward(ward_id) ON DELETE CASCADE
);

CREATE TABLE Admission (
    admission_id   INT AUTO_INCREMENT PRIMARY KEY,
    patient_id     INT NOT NULL,
    bed_id         INT NOT NULL,
    doctor_id      INT NOT NULL,                 -- admitting doctor
    admit_date     DATE NOT NULL,
    discharge_date DATE NULL,
    reason         VARCHAR(150),
    CONSTRAINT chk_dates CHECK (discharge_date IS NULL OR discharge_date >= admit_date),
    CONSTRAINT fk_adm_pat FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    CONSTRAINT fk_adm_bed FOREIGN KEY (bed_id)     REFERENCES Bed(bed_id),
    CONSTRAINT fk_adm_doc FOREIGN KEY (doctor_id)  REFERENCES Doctor(staff_id)
);

-- ---------- Trigger: never admit a patient into a bed that is not available ----------
DELIMITER //
CREATE TRIGGER trg_admission_bed_check
BEFORE INSERT ON Admission
FOR EACH ROW
BEGIN
    IF (SELECT status FROM Bed WHERE bed_id = NEW.bed_id) <> 'Available' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Bed is not available for admission';
    END IF;
END//
DELIMITER ;

-- ---------- Indexes for common searches ----------
CREATE INDEX idx_appt_date    ON Appointment(appt_date);
CREATE INDEX idx_appt_patient ON Appointment(patient_id);
CREATE INDEX idx_adm_patient  ON Admission(patient_id);
CREATE INDEX idx_patient_name ON Patient(last_name, first_name);
