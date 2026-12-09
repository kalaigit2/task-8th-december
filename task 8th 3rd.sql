use companydb;
create table patients(
patient_id int primary key,
patient_name varchar(50),
gender varchar(10),
disease varchar(50),
doctor_name varchar (50),
treatment_cost decimal(10,2),
admission_date date
);
INSERT INTO patients (patient_id, patient_name, gender, disease, doctor_name, treatment_cost, admission_date)
VALUES
    (1, 'Ramesh Kumar',  'Male',   'Diabetes',        'Dr. Anand',   15000.00, '2025-01-10'),
    (2, 'Sunita Devi',   'Female', 'Hypertension',    'Dr. Meena',   12000.00, '2026-02-14'),
    (3, 'Arjun Patel',   'Male',   'Fracture',        'Dr. Rajesh',  45000.00, '2025-03-05'),
    (4, 'Kavitha Nair',  'Female', 'Asthma',          'Dr. Meena',    8500.00, '2026-04-18'),
    (5, 'Imran Sheikh',  'Male',   'Typhoid',         'Dr. Anand',    9500.00, '2024-05-22'),
    (6, 'Pooja Sharma',  'Female', 'Appendicitis',    'Dr. Rajesh',  60000.00, '2025-06-30'),
    (7, 'Suresh Babu',   'Male',   'Heart Disease',   'Dr. Venkat',  250000.00, '2026-08-12'),
    (8, 'Anitha Raj',    'Female', 'Diabetes',        'Dr. Anand',   18000.00, '2024-09-25'),
    (9, 'Vijay Singh',   'Male',   'Kidney Stones',   'Dr. Venkat',  70000.00, '2024-10-16'),
    (10, 'Deepa Menon',  'Female', 'Migraine',        'Dr. Meena',    6500.00, '2026-11-28');
select * from patients;
select upper(patient_name) from patients;
select month(admission_date),year(admission_date)from patients;
select* from patients where year(admission_date) = 2025;
select disease , sum(treatment_cost) from patients group by disease;
select doctor_name,avg(treatment_cost) as total_cost from patients group by doctor_name having avg(treatment_cost);
select doctor_name,avg(patient_name)>2 from patients group by doctor_name having avg(patient_name)>2;
select max(treatment_cost),min(treatment_cost)from patients;