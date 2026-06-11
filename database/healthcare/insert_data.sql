USE db_healthcare;
-- Patients
INSERT INTO patients (full_name) VALUES
('John Smith'),
('Emma Johnson'),
('Michael Brown'),
('Sophia Davis'),
('William Wilson');

-- Doctors
INSERT INTO doctors (full_name) VALUES
('Dr. Sarah Anderson'),
('Dr. David Martinez'),
('Dr. Jennifer Taylor');

-- Medicines
INSERT INTO medicines (medicine_name) VALUES
('Paracetamol'),
('Amoxicillin'),
('Ibuprofen'),
('Vitamin C'),
('Cetirizine');

-- Examinations
INSERT INTO examinations (
    doctor_id,
    patient_id,
    diagnosis,
    examination_date
) VALUES
(1, 1, 'Common Cold', '2025-06-01'),
(2, 2, 'Influenza', '2025-06-02'),
(1, 3, 'Fever', '2025-06-03'),
(3, 4, 'Allergic Rhinitis', '2025-06-04'),
(2, 5, 'Migraine', '2025-06-05');

-- Prescriptions
INSERT INTO prescriptions (
    examination_id,
    medicine_id
) VALUES
-- Examination 1
(1, 1),
(1, 1),
(1, 4),

-- Examination 2
(2, 2),
(2, 2),
(2, 4),

-- Examination 3
(3, 1),
(3, 3),
(3, 3),

-- Examination 4
(4, 5),
(4, 5),
(4, 4),

-- Examination 5
(5, 3),
(5, 3),
(5, 3);