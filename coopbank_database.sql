-- ============================================================
-- CO-OPERATIVE BANK KENYA
-- LOAN PORTFOLIO ANALYSIS DATABASE
-- ============================================================

CREATE DATABASE IF NOT EXISTS coopbank;
USE coopbank;

-- ============================================================
-- TABLE 1: BRANCHES
-- ============================================================
CREATE TABLE branches (
    branch_id VARCHAR(10) PRIMARY KEY,
    branch_name VARCHAR(100),
    city VARCHAR(50),
    region VARCHAR(50),
    manager VARCHAR(100),
    staff_count INT,
    date_opened DATE
);

INSERT INTO branches VALUES
('BRN-001', 'Nairobi CBD', 'Nairobi', 'Nairobi', 'Alice Wangari', 85, '2000-03-15'),
('BRN-002', 'Westlands', 'Nairobi', 'Nairobi', 'Bob Kamau', 60, '2005-07-20'),
('BRN-003', 'Mombasa Main', 'Mombasa', 'Coast', 'Carol Auma', 55, '2002-11-10'),
('BRN-004', 'Kisumu Main', 'Kisumu', 'Nyanza', 'Dan Ochieng', 40, '2004-04-05'),
('BRN-005', 'Eldoret Main', 'Eldoret', 'Rift Valley', 'Eve Chebet', 35, '2006-09-18'),
('BRN-006', 'Nakuru Main', 'Nakuru', 'Rift Valley', 'Frank Mwenda', 38, '2007-02-28'),
('BRN-007', 'Thika Road', 'Nairobi', 'Nairobi', 'Grace Mutua', 45, '2010-06-12');

-- ============================================================
-- TABLE 2: CUSTOMERS
-- ============================================================
CREATE TABLE customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100),
    id_number VARCHAR(20),
    phone VARCHAR(20),
    email VARCHAR(100),
    city VARCHAR(50),
    occupation VARCHAR(50),
    monthly_income DECIMAL(15,2),
    branch_id VARCHAR(10),
    date_joined DATE,
    credit_score INT
);

INSERT INTO customers VALUES
('CUS-001','James Mwangi','12345678','0712345678','james@gmail.com','Nairobi','Teacher',85000.00,'BRN-001','2018-01-15',720),
('CUS-002','Aisha Kamau','23456789','0723456789','aisha@gmail.com','Mombasa','Business Owner',250000.00,'BRN-003','2017-03-22',680),
('CUS-003','Peter Ochieng','34567890','0734567890','peter@gmail.com','Kisumu','Engineer',120000.00,'BRN-004','2019-06-10',750),
('CUS-004','Grace Wanjiru','45678901','0745678901','grace@gmail.com','Nairobi','Doctor',350000.00,'BRN-001','2016-11-05',800),
('CUS-005','David Otieno','56789012','0756789012','david@gmail.com','Nakuru','Farmer',45000.00,'BRN-006','2020-02-28',620),
('CUS-006','Mary Njeri','67890123','0767890123','mary@gmail.com','Nairobi','Accountant',95000.00,'BRN-002','2018-07-14',710),
('CUS-007','John Kipchoge','78901234','0778901234','john@gmail.com','Eldoret','Athlete',180000.00,'BRN-005','2019-09-30',760),
('CUS-008','Fatuma Hassan','89012345','0789012345','fatuma@gmail.com','Mombasa','Business Owner',320000.00,'BRN-003','2017-05-18',690),
('CUS-009','Samuel Mutua','90123456','0790123456','samuel@gmail.com','Nairobi','IT Manager',150000.00,'BRN-007','2021-01-07',740),
('CUS-010','Lucy Chebet','01234567','0701234567','lucy@gmail.com','Eldoret','Nurse',75000.00,'BRN-005','2016-08-25',700),
('CUS-011','Michael Otieno','11223344','0711223344','michael@gmail.com','Nairobi','Lawyer',280000.00,'BRN-001','2017-04-12',780),
('CUS-012','Sarah Wambui','22334455','0722334455','sarah@gmail.com','Nairobi','Banker',130000.00,'BRN-002','2019-08-20',730),
('CUS-013','Hassan Omar','33445566','0733445566','hassan@gmail.com','Mombasa','Trader',200000.00,'BRN-003','2018-02-14',660),
('CUS-014','Agnes Akinyi','44556677','0744556677','agnes@gmail.com','Kisumu','Teacher',80000.00,'BRN-004','2020-05-30',650),
('CUS-015','Robert Kiprotich','55667788','0755667788','robert@gmail.com','Eldoret','Business Owner',220000.00,'BRN-005','2017-11-08',720),
('CUS-016','Esther Muthoni','66778899','0766778899','esther@gmail.com','Nairobi','Pharmacist',160000.00,'BRN-001','2020-03-15',755),
('CUS-017','Charles Omondi','77889900','0777889900','charles@gmail.com','Kisumu','Engineer',140000.00,'BRN-004','2018-09-22',740),
('CUS-018','Diana Wanjiku','88990011','0788990011','diana@gmail.com','Nairobi','Architect',190000.00,'BRN-002','2019-12-10',770),
('CUS-019','Francis Kimani','99001122','0799001122','francis@gmail.com','Nakuru','Farmer',55000.00,'BRN-006','2021-04-18',600),
('CUS-020','Mercy Atieno','00112233','0700112233','mercy@gmail.com','Nairobi','HR Manager',125000.00,'BRN-007','2020-07-25',720);

-- ============================================================
-- TABLE 3: LOANS
-- ============================================================
CREATE TABLE loans (
    loan_id VARCHAR(10) PRIMARY KEY,
    customer_id VARCHAR(10),
    branch_id VARCHAR(10),
    loan_type VARCHAR(30),
    principal DECIMAL(15,2),
    interest_rate DECIMAL(5,2),
    tenure_months INT,
    monthly_payment DECIMAL(15,2),
    disbursement_date DATE,
    maturity_date DATE,
    status VARCHAR(20),
    purpose VARCHAR(100)
);

INSERT INTO loans VALUES
('LON-001','CUS-001','BRN-001','Personal Loan',500000.00,14.00,36,17100.00,'2022-01-15','2025-01-15','Active','Home renovation'),
('LON-002','CUS-002','BRN-003','Business Loan',2000000.00,12.00,48,52700.00,'2021-06-01','2025-06-01','Active','Business expansion'),
('LON-003','CUS-003','BRN-004','Personal Loan',300000.00,14.00,24,14400.00,'2022-03-10','2024-03-10','Closed','Education'),
('LON-004','CUS-004','BRN-001','Mortgage',8000000.00,13.00,240,94500.00,'2020-11-05','2040-11-05','Active','Home purchase'),
('LON-005','CUS-005','BRN-006','Personal Loan',100000.00,14.00,24,4800.00,'2022-02-28','2024-02-28','Defaulted','Emergency'),
('LON-006','CUS-006','BRN-002','Business Loan',800000.00,12.00,36,26600.00,'2021-07-14','2024-07-14','Active','Shop expansion'),
('LON-007','CUS-007','BRN-005','Personal Loan',600000.00,14.00,36,20500.00,'2022-09-30','2025-09-30','Active','Car purchase'),
('LON-008','CUS-008','BRN-003','Business Loan',3000000.00,11.00,60,65200.00,'2021-05-18','2026-05-18','Active','Warehouse'),
('LON-009','CUS-009','BRN-007','Personal Loan',400000.00,14.00,36,13700.00,'2023-01-07','2026-01-07','Active','Home renovation'),
('LON-010','CUS-010','BRN-005','Personal Loan',200000.00,14.00,24,9600.00,'2022-08-25','2024-08-25','Active','Education'),
('LON-011','CUS-011','BRN-001','Mortgage',12000000.00,13.00,240,141700.00,'2019-04-12','2039-04-12','Active','Home purchase'),
('LON-012','CUS-012','BRN-002','Personal Loan',350000.00,14.00,36,11900.00,'2022-08-20','2025-08-20','Active','Car purchase'),
('LON-013','CUS-013','BRN-003','Business Loan',1500000.00,12.00,48,39500.00,'2021-02-14','2025-02-14','Active','Import business'),
('LON-014','CUS-014','BRN-004','Personal Loan',150000.00,14.00,24,7200.00,'2022-05-30','2024-05-30','Defaulted','Emergency'),
('LON-015','CUS-015','BRN-005','Business Loan',2500000.00,12.00,60,55600.00,'2020-11-08','2025-11-08','Active','Business expansion'),
('LON-016','CUS-016','BRN-001','Personal Loan',450000.00,14.00,36,15400.00,'2022-03-15','2025-03-15','Active','Home renovation'),
('LON-017','CUS-017','BRN-004','Personal Loan',250000.00,14.00,24,12000.00,'2021-09-22','2023-09-22','Closed','Education'),
('LON-018','CUS-018','BRN-002','Mortgage',6000000.00,13.00,180,75600.00,'2021-12-10','2036-12-10','Active','Home purchase'),
('LON-019','CUS-019','BRN-006','Personal Loan',80000.00,14.00,12,7200.00,'2023-04-18','2024-04-18','Defaulted','Emergency'),
('LON-020','CUS-020','BRN-007','Business Loan',1000000.00,12.00,36,33200.00,'2022-07-25','2025-07-25','Active','Business expansion'),
('LON-021','CUS-001','BRN-001','Business Loan',1200000.00,12.00,48,31600.00,'2023-02-15','2027-02-15','Active','Side business'),
('LON-022','CUS-002','BRN-003','Mortgage',5000000.00,13.00,180,63000.00,'2020-06-01','2035-06-01','Active','Home purchase'),
('LON-023','CUS-004','BRN-001','Business Loan',3000000.00,12.00,60,66800.00,'2022-11-05','2027-11-05','Active','Clinic expansion'),
('LON-024','CUS-008','BRN-003','Personal Loan',500000.00,14.00,36,17100.00,'2023-05-18','2026-05-18','Active','Car purchase'),
('LON-025','CUS-011','BRN-001','Business Loan',5000000.00,11.00,60,108700.00,'2021-04-12','2026-04-12','Active','Law firm expansion');

-- ============================================================
-- TABLE 4: REPAYMENTS
-- ============================================================
CREATE TABLE repayments (
    repayment_id VARCHAR(10) PRIMARY KEY,
    loan_id VARCHAR(10),
    amount_paid DECIMAL(15,2),
    payment_date DATE,
    payment_method VARCHAR(30),
    status VARCHAR(20)
);

INSERT INTO repayments VALUES
('REP-001','LON-001',17100.00,'2022-02-15','M-Pesa','Completed'),
('REP-002','LON-001',17100.00,'2022-03-15','M-Pesa','Completed'),
('REP-003','LON-001',17100.00,'2022-04-15','M-Pesa','Completed'),
('REP-004','LON-002',52700.00,'2021-07-01','Bank Transfer','Completed'),
('REP-005','LON-002',52700.00,'2021-08-01','Bank Transfer','Completed'),
('REP-006','LON-002',52700.00,'2021-09-01','Bank Transfer','Completed'),
('REP-007','LON-004',94500.00,'2020-12-05','Bank Transfer','Completed'),
('REP-008','LON-004',94500.00,'2021-01-05','Bank Transfer','Completed'),
('REP-009','LON-005',4800.00,'2022-03-28','M-Pesa','Completed'),
('REP-010','LON-005',4800.00,'2022-04-28','M-Pesa','Completed'),
('REP-011','LON-005',0.00,'2022-05-28','M-Pesa','Missed'),
('REP-012','LON-005',0.00,'2022-06-28','M-Pesa','Missed'),
('REP-013','LON-006',26600.00,'2021-08-14','Bank Transfer','Completed'),
('REP-014','LON-006',26600.00,'2021-09-14','Bank Transfer','Completed'),
('REP-015','LON-007',20500.00,'2022-10-30','M-Pesa','Completed'),
('REP-016','LON-007',20500.00,'2022-11-30','M-Pesa','Completed'),
('REP-017','LON-008',65200.00,'2021-06-18','Bank Transfer','Completed'),
('REP-018','LON-008',65200.00,'2021-07-18','Bank Transfer','Completed'),
('REP-019','LON-009',13700.00,'2023-02-07','M-Pesa','Completed'),
('REP-020','LON-009',13700.00,'2023-03-07','M-Pesa','Completed'),
('REP-021','LON-011',141700.00,'2019-05-12','Bank Transfer','Completed'),
('REP-022','LON-011',141700.00,'2019-06-12','Bank Transfer','Completed'),
('REP-023','LON-014',7200.00,'2022-06-30','M-Pesa','Completed'),
('REP-024','LON-014',0.00,'2022-07-30','M-Pesa','Missed'),
('REP-025','LON-014',0.00,'2022-08-30','M-Pesa','Missed'),
('REP-026','LON-019',7200.00,'2023-05-18','M-Pesa','Completed'),
('REP-027','LON-019',0.00,'2023-06-18','M-Pesa','Missed'),
('REP-028','LON-019',0.00,'2023-07-18','M-Pesa','Missed'),
('REP-029','LON-020',33200.00,'2022-08-25','Bank Transfer','Completed'),
('REP-030','LON-020',33200.00,'2022-09-25','Bank Transfer','Completed');

