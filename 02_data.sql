-- =====================================================================
-- MediCore: File 2 of 4: Sample data (all names and CNICs are fictional)
-- =====================================================================
USE medicore;

INSERT INTO Hospital (name, type, city, province, phone) VALUES
('Pakistan Institute of Medical Sciences', 'Public',  'Islamabad', 'ICT',         '051-9261170'),
('Shifa International Hospital',           'Private', 'Islamabad', 'ICT',         '051-8463000'),
('Lady Reading Hospital',                  'Public',  'Peshawar',  'KPK',         '091-9211430'),
('Aga Khan University Hospital',           'Private', 'Karachi',   'Sindh',       '021-34930051');

INSERT INTO Department (hospital_id, name) VALUES
(1,'Cardiology'),(1,'General Medicine'),(1,'Emergency'),
(2,'Cardiology'),(2,'Pediatrics'),(2,'Orthopedics'),
(3,'General Medicine'),(3,'Pulmonology'),
(4,'Cardiology'),(4,'Pediatrics');

INSERT INTO Staff (department_id, first_name, last_name, role, phone, hire_date) VALUES
(1,'Ahmed','Raza','Doctor','0300-1111001','2012-03-01'),
(2,'Sana','Malik','Doctor','0300-1111002','2015-08-15'),
(4,'Imran','Qureshi','Doctor','0300-1111003','2010-01-10'),
(5,'Ayesha','Siddiqui','Doctor','0300-1111004','2016-05-20'),
(6,'Bilal','Khan','Doctor','0300-1111005','2018-09-01'),
(7,'Farah','Naz','Doctor','0300-1111006','2014-02-11'),
(8,'Tariq','Mehmood','Doctor','0300-1111007','2011-07-07'),
(9,'Zainab','Hussain','Doctor','0300-1111008','2017-11-30'),
(10,'Naveed','Akhtar','Doctor','0300-1111009','2020-01-06'),
(3,'Rabia','Aslam','Nurse','0300-2222001','2019-04-01'),
(4,'Hina','Javed','Nurse','0300-2222002','2018-06-12'),
(7,'Kamran','Ali','Nurse','0300-2222003','2021-03-03'),
(9,'Saima','Bibi','Nurse','0300-2222004','2020-10-10'),
(2,'Usman','Ghani','Technician','0300-3333001','2017-01-16'),
(5,'Mariam','Anwar','Technician','0300-3333002','2019-09-09'),
(1,'Hassan','Raza','Admin','0300-4444001','2013-05-05'),
(4,'Nida','Fatima','Admin','0300-4444002','2016-12-12');

INSERT INTO Doctor (staff_id, specialization, license_no, consultation_fee) VALUES
(1,'Cardiologist','PMDC-10001',3000),
(2,'General Physician','PMDC-10002',1500),
(3,'Cardiologist','PMDC-10003',4000),
(4,'Pediatrician','PMDC-10004',2500),
(5,'Orthopedic Surgeon','PMDC-10005',3500),
(6,'General Physician','PMDC-10006',1000),
(7,'Pulmonologist','PMDC-10007',2000),
(8,'Cardiologist','PMDC-10008',5000),
(9,'Pediatrician','PMDC-10009',4500);

INSERT INTO Nurse (staff_id, shift, qualification) VALUES
(10,'Morning','BSc Nursing'),(11,'Evening','BSc Nursing'),
(12,'Night','Diploma in Nursing'),(13,'Morning','BSc Nursing');

INSERT INTO Patient (cnic, first_name, last_name, gender, date_of_birth, blood_group, phone, city, registered_on) VALUES
('61101-1000001-1','Usman','Tariq','Male','1985-03-12','B+','0301-5000001','Islamabad','2025-01-15'),
('37405-1000002-2','Fatima','Noor','Female','1992-07-25','O+','0301-5000002','Rawalpindi','2025-02-20'),
('17301-1000003-3','Hamid','Gul','Male','1958-11-02','A+','0301-5000003','Peshawar','2025-03-05'),
('61101-1000004-4','Mehwish','Arif','Female','2015-05-18','O-','0301-5000004','Islamabad','2025-04-11'),
('35202-1000005-5','Zahid','Hussain','Male','1970-01-30','AB+','0301-5000005','Lahore','2025-05-02'),
('61101-1000006-6','Amna','Shahid','Female','1999-09-09','A-','0301-5000006','Islamabad','2025-06-18'),
('17301-1000007-7','Rashid','Minhas','Male','1948-12-15','B-','0301-5000007','Peshawar','2025-07-07'),
('42101-1000008-8','Noor','Fatima','Female','2019-02-14','B+','0301-5000008','Karachi','2025-08-01'),
('42101-1000009-9','Kashif','Anwar','Male','1980-06-21','O+','0301-5000009','Karachi','2025-08-30'),
('35202-1000010-0','Sadia','Perveen','Female','1975-04-04','A+','0301-5000010','Lahore','2025-09-14'),
('61101-1000011-1','Danish','Iqbal','Male','2003-08-17','AB-','0301-5000011','Islamabad','2025-10-01'),
('17301-1000012-2','Rukhsana','Bibi','Female','1963-10-10','O+','0301-5000012','Peshawar','2026-01-09'),
('37405-1000013-3','Faisal','Mahmood','Male','1990-02-28','B+','0301-5000013','Rawalpindi','2026-02-17'),
('35202-1000014-4','Laiba','Khan','Female','2010-12-01','A+','0301-5000014','Lahore','2026-03-25'),
('42101-1000015-5','Omar','Farooq','Male','1995-05-05','O+','0301-5000015','Karachi','2026-04-30');

INSERT INTO Appointment (patient_id, doctor_id, appt_date, appt_time, status, reason) VALUES
(1,2,'2026-10-05','09:00','Completed','Fever and cough'),
(3,1,'2026-10-06','10:00','Completed','Chest pain'),
(4,4,'2026-10-07','11:00','Completed','High fever in child'),
(5,3,'2026-10-08','09:30','Completed','Palpitations'),
(2,5,'2026-10-09','14:00','Completed','Knee pain after fall'),
(7,7,'2026-10-10','10:00','Completed','Shortness of breath'),
(9,8,'2026-10-12','12:00','Completed','High blood pressure check'),
(10,6,'2026-10-13','09:00','Completed','Persistent headache'),
(12,7,'2026-10-14','11:30','Completed','Chronic cough'),
(6,2,'2026-10-15','15:00','Completed','Stomach pain'),
(1,1,'2026-10-20','10:00','Completed','Follow-up: blood pressure'),
(3,1,'2026-10-22','10:00','Completed','Chest pain follow-up'),
(8,4,'2026-10-23','09:00','Completed','Skin rash'),
(11,5,'2026-10-26','16:00','Completed','Ankle sprain'),
(13,2,'2026-10-27','09:30','Completed','Fever'),
(14,4,'2026-10-28','10:00','Cancelled','Routine checkup'),
(15,8,'2026-10-29','13:00','No-Show','Chest discomfort'),
(5,3,'2026-11-02','09:30','Completed','Follow-up: palpitations'),
(7,7,'2026-11-03','10:00','Completed','Breathing follow-up'),
(9,8,'2026-11-05','12:00','Completed','BP follow-up'),
(2,5,'2026-11-10','14:00','Scheduled','Knee physiotherapy review'),
(4,4,'2026-11-11','11:00','Scheduled','Child follow-up'),
(12,7,'2026-11-12','11:30','Scheduled','Cough review'),
(10,6,'2026-11-13','09:00','Scheduled','Headache follow-up');

INSERT INTO Disease (name, icd_code) VALUES
('Hypertension','I10'),('Type 2 Diabetes','E11'),('Asthma','J45'),('Pneumonia','J18'),
('Gastritis','K29'),('Migraine','G43'),('Viral Fever','B34'),('Angina Pectoris','I20'),
('COPD','J44'),('Ankle Sprain','S93'),('Eczema','L30'),('Osteoarthritis','M19');

INSERT INTO Diagnosis (appointment_id, disease_id, notes) VALUES
(1,7,'Rest and fluids'),(2,8,'Needs ECG'),(2,1,'Stage 1'),(3,7,'Common in children'),
(4,1,'Monitor rhythm'),(5,12,'Left knee'),(6,9,'Moderate'),(7,1,'Uncontrolled'),
(7,2,'Newly detected'),(8,6,'Triggered by stress'),(9,9,'Long-term smoker'),
(10,5,'Avoid spicy food'),(11,1,'Improving'),(12,8,'Stable'),(13,11,'Mild'),
(14,10,'Grade 1'),(15,7,'Self-limiting'),(18,1,'Controlled'),(19,9,'Stable'),(20,1,'Improving');

INSERT INTO Medicine (name, form, unit_price) VALUES
('Paracetamol 500mg','Tablet',3.00),('Amoxicillin 500mg','Capsule',18.00),
('Amlodipine 5mg','Tablet',12.00),('Metformin 500mg','Tablet',6.50),
('Salbutamol Inhaler','Inhaler',450.00),('Omeprazole 20mg','Capsule',14.00),
('Ibuprofen 400mg','Tablet',5.00),('Aspirin 75mg','Tablet',4.00),
('Cetirizine 10mg','Tablet',4.50),('Hydrocortisone Cream','Cream',220.00),
('Dextromethorphan Syrup','Syrup',180.00),('Atenolol 50mg','Tablet',9.00);

-- one prescription per completed appointment (ids 1-15 = appts 1-15, 16 = appt 18, 17 = appt 19, 18 = appt 20)
INSERT INTO Prescription (appointment_id, issued_date)
SELECT appointment_id, appt_date FROM Appointment WHERE status = 'Completed' ORDER BY appointment_id;

INSERT INTO PrescriptionItem (prescription_id, medicine_id, dosage, quantity) VALUES
(1,1,'1 tab 3x daily',15),(1,9,'1 tab at night',5),
(2,8,'1 tab daily',30),(2,3,'1 tab daily',30),
(3,1,'half tab 3x daily',10),
(4,12,'1 tab daily',30),
(5,7,'1 tab 2x daily',14),
(6,5,'2 puffs 4x daily',1),(6,11,'10 ml 3x daily',1),
(7,3,'1 tab daily',30),(7,4,'1 tab 2x daily',60),
(8,1,'1 tab when needed',10),
(9,5,'2 puffs when needed',1),(9,11,'10 ml 3x daily',2),
(10,6,'1 cap daily',14),
(11,3,'1 tab daily',30),
(12,8,'1 tab daily',30),(12,12,'1 tab daily',30),
(13,10,'apply 2x daily',1),(13,9,'1 tab at night',7),
(14,7,'1 tab 2x daily',10),
(15,1,'1 tab 3x daily',15),
(16,12,'1 tab daily',30),
(17,5,'2 puffs when needed',1),
(18,3,'1 tab daily',30);

INSERT INTO LabTest (name, price) VALUES
('Complete Blood Count',800),('Fasting Blood Sugar',300),('ECG',1200),
('Chest X-Ray',1500),('Lipid Profile',2000),('Liver Function Test',1800);

INSERT INTO LabOrder (appointment_id, test_id, ordered_on, status, result) VALUES
(1,1,'2026-10-05','Completed','Normal'),
(2,3,'2026-10-06','Completed','ST changes noted'),
(2,5,'2026-10-06','Completed','LDL high'),
(4,3,'2026-10-08','Completed','Irregular rhythm'),
(6,4,'2026-10-10','Completed','Hyperinflated lungs'),
(7,2,'2026-10-12','Completed','Fasting 148 mg/dL'),
(7,5,'2026-10-12','Completed','Borderline'),
(9,4,'2026-10-14','Completed','Chronic changes'),
(10,1,'2026-10-15','Completed','Normal'),
(15,1,'2026-10-27','Completed','Viral pattern'),
(12,5,'2026-10-22','Pending',NULL),
(18,3,'2026-11-02','Pending',NULL),
(19,4,'2026-11-03','Pending',NULL),
(20,2,'2026-11-05','Pending',NULL);

INSERT INTO Ward (hospital_id, name, type, daily_charge) VALUES
(1,'General Ward A','General',2500),(1,'ICU','ICU',9000),(1,'Emergency','Emergency',3000),
(2,'Private Wing','Private',15000),(2,'Cardiac ICU','ICU',20000),(2,'Maternity Ward','Maternity',12000),
(3,'General Ward','General',1500),(3,'Chest Ward','General',1800),
(4,'Private Wing','Private',18000),(4,'ICU','ICU',22000);

-- 3 beds per ward: bed_id = (ward_id - 1) * 3 + bed_number
INSERT INTO Bed (ward_id, bed_number)
SELECT w.ward_id, n.n FROM Ward w JOIN (SELECT 1 n UNION SELECT 2 UNION SELECT 3) n ORDER BY w.ward_id, n.n;

INSERT INTO Admission (patient_id, bed_id, doctor_id, admit_date, discharge_date, reason) VALUES
(1, 1, 2,'2026-10-05','2026-10-07','Dehydration with fever'),
(4,10, 4,'2026-10-07','2026-10-09','High fever in child'),
(5,13, 3,'2026-10-08','2026-10-12','Arrhythmia monitoring'),
(2,11, 5,'2026-10-09','2026-10-11','Knee observation after injury'),
(7,22, 7,'2026-10-10','2026-10-17','COPD flare-up'),
(9,28, 8,'2026-10-12','2026-10-14','Hypertensive crisis'),
(12,19,6,'2026-10-14',NULL,'Severe chronic cough'),
(3, 4, 1,'2026-10-22',NULL,'Unstable angina'),
(13, 2, 2,'2026-10-27','2026-10-29','Viral fever with dehydration'),
(15,25, 8,'2026-11-06',NULL,'Chest pain observation');

-- keep bed status consistent with admissions
UPDATE Bed SET status = 'Occupied'
WHERE bed_id IN (SELECT bed_id FROM Admission WHERE discharge_date IS NULL);
UPDATE Bed SET status = 'Maintenance' WHERE bed_id IN (6, 18);
