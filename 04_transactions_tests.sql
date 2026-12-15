-- =====================================================================
-- MediCore: File 4 of 4: Transactions (T1-T5) and validation tests (X1-X9)
-- Run with:  mysql --force medicore < 04_transactions_tests.sql
-- (--force keeps going after the errors that the X-tests EXPECT to raise)
-- =====================================================================
USE medicore;

-- ---------- T1: Admit a patient (all-or-nothing) ----------
START TRANSACTION;
INSERT INTO Admission (patient_id, bed_id, doctor_id, admit_date, reason)
VALUES (6, 3, 2, '2026-11-30', 'Acute abdominal pain');
UPDATE Bed SET status = 'Occupied' WHERE bed_id = 3;
COMMIT;
SELECT 'T1 after COMMIT' AS step, b.bed_id, b.status, ad.patient_id, ad.admit_date
FROM Bed b JOIN Admission ad ON ad.bed_id = b.bed_id WHERE b.bed_id = 3 AND ad.discharge_date IS NULL;

-- ---------- T2: Discharge a patient and free the bed ----------
START TRANSACTION;
UPDATE Admission SET discharge_date = '2026-11-30' WHERE admission_id = 7 AND discharge_date IS NULL;
UPDATE Bed SET status = 'Available' WHERE bed_id = (SELECT bed_id FROM Admission WHERE admission_id = 7);
COMMIT;
SELECT 'T2 after COMMIT' AS step, ad.admission_id, ad.discharge_date, b.bed_id, b.status
FROM Admission ad JOIN Bed b ON b.bed_id = ad.bed_id WHERE ad.admission_id = 7;

-- ---------- T3: ROLLBACK undoes everything since START TRANSACTION ----------
SELECT 'T3 before' AS step, status, COUNT(*) AS beds FROM Bed WHERE ward_id = 2 GROUP BY status;
START TRANSACTION;
UPDATE Bed SET status = 'Maintenance' WHERE ward_id = 2;
SELECT 'T3 inside transaction' AS step, status, COUNT(*) AS beds FROM Bed WHERE ward_id = 2 GROUP BY status;
ROLLBACK;
SELECT 'T3 after ROLLBACK' AS step, status, COUNT(*) AS beds FROM Bed WHERE ward_id = 2 GROUP BY status;

-- ---------- T4: SAVEPOINT = partial rollback ----------
START TRANSACTION;
INSERT INTO Appointment (patient_id, doctor_id, appt_date, appt_time, status, reason)
VALUES (6, 2, '2026-12-01', '09:00', 'Scheduled', 'Follow-up visit');
SAVEPOINT after_first;
INSERT INTO Appointment (patient_id, doctor_id, appt_date, appt_time, status, reason)
VALUES (11, 2, '2026-12-01', '09:30', 'Scheduled', 'Ankle check');
ROLLBACK TO after_first;
COMMIT;
SELECT 'T4 result' AS step, appt_time, patient_id, reason FROM Appointment WHERE appt_date = '2026-12-01';

-- ---------- T5: a failure inside a transaction cancels the whole transaction ----------
START TRANSACTION;
UPDATE Patient SET city = 'Karachi' WHERE patient_id = 6;                       -- step 1 works
INSERT INTO Admission (patient_id, bed_id, doctor_id, admit_date, reason)       -- step 2 fails (bed 4 occupied)
VALUES (11, 4, 1, '2026-11-30', 'Observation');
ROLLBACK;
SELECT 'T5 after ROLLBACK' AS step, patient_id, city FROM Patient WHERE patient_id = 6;

-- ---------- VALIDATION TESTS: each statement below MUST be rejected ----------
-- X1 duplicate CNIC
INSERT INTO Patient (cnic, first_name, last_name, gender, date_of_birth, registered_on)
VALUES ('61101-1000001-1', 'Test', 'Duplicate', 'Male', '2000-01-01', '2026-11-30');
-- X2 double-booking a doctor
INSERT INTO Appointment (patient_id, doctor_id, appt_date, appt_time, reason)
VALUES (2, 2, '2026-10-05', '09:00', 'Same slot as another patient');
-- X3 appointment for a patient that does not exist
INSERT INTO Appointment (patient_id, doctor_id, appt_date, appt_time, reason)
VALUES (999, 1, '2026-12-02', '10:00', 'Unknown patient');
-- X4 negative consultation fee
UPDATE Doctor SET consultation_fee = -100 WHERE staff_id = 1;
-- X5 discharge date before admit date
UPDATE Admission SET discharge_date = '2026-01-01' WHERE admission_id = 8;
-- X6 admit into an occupied bed (trigger)
INSERT INTO Admission (patient_id, bed_id, doctor_id, admit_date, reason)
VALUES (11, 25, 8, '2026-11-30', 'Bed already taken');
-- X7 invalid status value
INSERT INTO Appointment (patient_id, doctor_id, appt_date, appt_time, status, reason)
VALUES (2, 1, '2026-12-03', '10:00', 'Maybe', 'Invalid status');
-- X8 delete a patient who still has appointments
DELETE FROM Patient WHERE patient_id = 1;
-- X9 prescription quantity of zero
INSERT INTO PrescriptionItem (prescription_id, medicine_id, dosage, quantity)
VALUES (1, 3, '1 tab daily', 0);
