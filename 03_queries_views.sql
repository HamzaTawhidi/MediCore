-- =====================================================================
-- MediCore: File 3 of 4: SQL queries (Q1-Q14) and views (V1-V6)
-- =====================================================================
USE medicore;

-- ---------------- VIEWS ----------------
CREATE OR REPLACE VIEW v_hospital_occupancy AS
SELECT h.hospital_id, h.name AS hospital, COUNT(b.bed_id) AS total_beds,
       SUM(b.status = 'Occupied')    AS occupied,
       SUM(b.status = 'Available')   AS available,
       ROUND(100 * SUM(b.status = 'Occupied') / COUNT(b.bed_id), 1) AS occupancy_pct
FROM Hospital h
JOIN Ward w ON w.hospital_id = h.hospital_id
JOIN Bed  b ON b.ward_id = w.ward_id
GROUP BY h.hospital_id, h.name;

CREATE OR REPLACE VIEW v_doctor_directory AS
SELECT s.staff_id AS doctor_id, CONCAT('Dr. ', s.first_name, ' ', s.last_name) AS doctor,
       d.specialization, d.consultation_fee, dp.name AS department, h.name AS hospital
FROM Doctor d
JOIN Staff s       ON s.staff_id = d.staff_id
JOIN Department dp ON dp.department_id = s.department_id
JOIN Hospital h    ON h.hospital_id = dp.hospital_id;

CREATE OR REPLACE VIEW v_patient_history AS
SELECT p.patient_id, CONCAT(p.first_name, ' ', p.last_name) AS patient,
       a.appt_date, vd.doctor, dis.name AS diagnosis
FROM Patient p
JOIN Appointment a   ON a.patient_id = p.patient_id AND a.status = 'Completed'
JOIN v_doctor_directory vd ON vd.doctor_id = a.doctor_id
LEFT JOIN Diagnosis dg ON dg.appointment_id = a.appointment_id
LEFT JOIN Disease dis  ON dis.disease_id = dg.disease_id;

CREATE OR REPLACE VIEW v_upcoming_appointments AS
SELECT a.appt_date, a.appt_time, CONCAT(p.first_name, ' ', p.last_name) AS patient,
       vd.doctor, vd.hospital, a.reason
FROM Appointment a
JOIN Patient p ON p.patient_id = a.patient_id
JOIN v_doctor_directory vd ON vd.doctor_id = a.doctor_id
WHERE a.status = 'Scheduled';

CREATE OR REPLACE VIEW v_current_admissions AS
SELECT ad.admission_id, CONCAT(p.first_name, ' ', p.last_name) AS patient,
       h.name AS hospital, w.name AS ward, b.bed_number, ad.admit_date,
       DATEDIFF('2026-11-09', ad.admit_date) AS days_admitted,
       DATEDIFF('2026-11-09', ad.admit_date) * w.daily_charge AS charges_so_far
FROM Admission ad
JOIN Patient p  ON p.patient_id = ad.patient_id
JOIN Bed b      ON b.bed_id = ad.bed_id
JOIN Ward w     ON w.ward_id = b.ward_id
JOIN Hospital h ON h.hospital_id = w.hospital_id
WHERE ad.discharge_date IS NULL;

CREATE OR REPLACE VIEW v_pending_lab_tests AS
SELECT lo.order_id, CONCAT(p.first_name, ' ', p.last_name) AS patient,
       lt.name AS test, lo.ordered_on
FROM LabOrder lo
JOIN LabTest lt     ON lt.test_id = lo.test_id
JOIN Appointment a  ON a.appointment_id = lo.appointment_id
JOIN Patient p      ON p.patient_id = a.patient_id
WHERE lo.status = 'Pending';

-- ---------------- QUERIES ----------------
-- Q1  JOIN (4 tables): completed appointments with patient, doctor, hospital
SELECT a.appt_date, CONCAT(p.first_name,' ',p.last_name) AS patient, vd.doctor, vd.hospital, a.reason
FROM Appointment a
JOIN Patient p ON p.patient_id = a.patient_id
JOIN v_doctor_directory vd ON vd.doctor_id = a.doctor_id
WHERE a.status = 'Completed'
ORDER BY a.appt_date LIMIT 8;

-- Q2  GROUP BY + COUNT: appointments handled per doctor
SELECT vd.doctor, vd.specialization, COUNT(*) AS completed_visits
FROM Appointment a JOIN v_doctor_directory vd ON vd.doctor_id = a.doctor_id
WHERE a.status = 'Completed'
GROUP BY vd.doctor, vd.specialization
ORDER BY completed_visits DESC;

-- Q3  HAVING: patients with more than one completed visit
SELECT CONCAT(p.first_name,' ',p.last_name) AS patient, COUNT(*) AS visits
FROM Patient p JOIN Appointment a ON a.patient_id = p.patient_id AND a.status = 'Completed'
GROUP BY p.patient_id, p.first_name, p.last_name
HAVING COUNT(*) > 1
ORDER BY visits DESC;

-- Q4  Top diagnoses (JOIN + GROUP BY + ORDER BY + LIMIT)
SELECT dis.name AS disease, COUNT(*) AS cases
FROM Diagnosis dg JOIN Disease dis ON dis.disease_id = dg.disease_id
GROUP BY dis.disease_id, dis.name
ORDER BY cases DESC, dis.name LIMIT 5;

-- Q5  SUBQUERY: doctors with more completed visits than the average doctor
SELECT vd.doctor, vd.specialization, t.visits
FROM (SELECT doctor_id, COUNT(*) AS visits FROM Appointment
      WHERE status = 'Completed' GROUP BY doctor_id) t
JOIN v_doctor_directory vd ON vd.doctor_id = t.doctor_id
WHERE t.visits > (SELECT AVG(c) FROM (SELECT COUNT(*) AS c FROM Appointment
                                      WHERE status = 'Completed' GROUP BY doctor_id) x)
ORDER BY vd.doctor;

-- Q6  NOT EXISTS: patients who were never admitted
SELECT CONCAT(p.first_name,' ',p.last_name) AS patient, p.city
FROM Patient p
WHERE NOT EXISTS (SELECT 1 FROM Admission ad WHERE ad.patient_id = p.patient_id);

-- Q7  LEFT JOIN: doctors with no appointments at all
SELECT vd.doctor, vd.hospital
FROM v_doctor_directory vd
LEFT JOIN Appointment a ON a.doctor_id = vd.doctor_id
WHERE a.appointment_id IS NULL;

-- Q8  Occupancy per hospital (uses view V1)
SELECT hospital, total_beds, occupied, available, occupancy_pct FROM v_hospital_occupancy ORDER BY occupancy_pct DESC;

-- Q9  Available beds by ward type (JOIN + GROUP BY)
SELECT w.type AS ward_type, COUNT(*) AS available_beds
FROM Bed b JOIN Ward w ON w.ward_id = b.ward_id
WHERE b.status = 'Available'
GROUP BY w.type ORDER BY available_beds DESC;

-- Q10 Medicine cost per patient (4-table join + SUM)
SELECT CONCAT(p.first_name,' ',p.last_name) AS patient,
       SUM(pi.quantity * m.unit_price) AS total_medicine_cost
FROM Patient p
JOIN Appointment a       ON a.patient_id = p.patient_id
JOIN Prescription pr     ON pr.appointment_id = a.appointment_id
JOIN PrescriptionItem pi ON pi.prescription_id = pr.prescription_id
JOIN Medicine m          ON m.medicine_id = pi.medicine_id
GROUP BY p.patient_id, p.first_name, p.last_name
ORDER BY total_medicine_cost DESC LIMIT 5;

-- Q11 Consultation revenue per hospital (SUM of fees of completed visits)
SELECT vd.hospital, SUM(vd.consultation_fee) AS consultation_revenue
FROM Appointment a JOIN v_doctor_directory vd ON vd.doctor_id = a.doctor_id
WHERE a.status = 'Completed'
GROUP BY vd.hospital ORDER BY consultation_revenue DESC;

-- Q12 CASE: patients grouped by age band
SELECT CASE WHEN TIMESTAMPDIFF(YEAR, date_of_birth, '2026-11-09') < 18 THEN 'Child (0-17)'
            WHEN TIMESTAMPDIFF(YEAR, date_of_birth, '2026-11-09') < 60 THEN 'Adult (18-59)'
            ELSE 'Senior (60+)' END AS age_group,
       COUNT(*) AS patients
FROM Patient GROUP BY age_group ORDER BY patients DESC;

-- Q13 Average length of stay for discharged patients, per ward type
SELECT w.type AS ward_type, ROUND(AVG(DATEDIFF(ad.discharge_date, ad.admit_date)), 1) AS avg_stay_days
FROM Admission ad JOIN Bed b ON b.bed_id = ad.bed_id JOIN Ward w ON w.ward_id = b.ward_id
WHERE ad.discharge_date IS NOT NULL
GROUP BY w.type;

-- Q14 Subquery in WHERE: medicines more expensive than the average medicine
SELECT name, unit_price FROM Medicine
WHERE unit_price > (SELECT AVG(unit_price) FROM Medicine) ORDER BY unit_price DESC;

-- ---------------- VIEW DEMOS ----------------
SELECT * FROM v_current_admissions;
SELECT * FROM v_upcoming_appointments ORDER BY appt_date;
SELECT * FROM v_pending_lab_tests;
SELECT * FROM v_patient_history WHERE patient_id = 3;
