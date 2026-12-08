SELECT USER();

-- CREATE TABLES FOR BANKING
USE BANKING;
CREATE TABLE CUSTOMERS(
CUSTOMER_ID INT PRIMARY KEY
AUTO_INCREMENT,
NAME VARCHAR(100),
PHONE VARCHAR(100));

CREATE TABLE ACCOUNTS(
ACCOUNT_ID INT PRIMARY KEY
AUTO_INCREMENT,
CUSTOMER_ID INT,
BALANCE DECIMAL(10,2),
FOREIGN KEY (CUSTOMER_ID)
REFERENCES CUSTOMERS(CUSTOMER_ID));

CREATE TABLE TRANSACTIONS(
TRANSACTION_ID INT PRIMARY KEY
AUTO_INCREMENT,
ACCOUNT_ID INT,
AMOUNT DECIMAL(10,2),
TYPE VARCHAR(10),
TRANSACTION_DATE DATE,
FOREIGN KEY (ACCOUNT_ID)
REFERENCES ACCOUNTS(ACCOUNT_ID));


INSERT INTO CUSTOMERS (NAME, PHONE) VALUES
('Aarav Sharma', '9876543210'),
('Vivaan Patel', '9876543211'),
('Aditya Reddy', '9876543212'),
('Arjun Kumar', '9876543213'),
('Sai Krishna', '9876543214'),
('Ishaan Verma', '9876543215'),
('Rohan Singh', '9876543216'),
('Karthik Rao', '9876543217'),
('Rahul Mehta', '9876543218'),
('Ankit Jain', '9876543219'),
('Priya Nair', '9876543220'),
('Ananya Gupta', '9876543221'),
('Sneha Iyer', '9876543222'),
('Pooja Sharma', '9876543223'),
('Neha Agarwal', '9876543224'),
('Kavya Reddy', '9876543225'),
('Divya Patel', '9876543226'),
('Meera Joshi', '9876543227'),
('Riya Kapoor', '9876543228'),
('Aishwarya Das', '9876543229'),
('Suresh Kumar', '9876543230'),
('Mahesh Babu', '9876543231'),
('Ravi Teja', '9876543232'),
('Vijay Kumar', '9876543233'),
('Prakash Rao', '9876543234'),
('Naveen Reddy', '9876543235'),
('Manoj Singh', '9876543236'),
('Deepak Yadav', '9876543237'),
('Sunil Verma', '9876543238'),
('Ajay Mishra', '9876543239'),
('Lakshmi Devi', '9876543240'),
('Sita Rani', '9876543241'),
('Geeta Kumari', '9876543242'),
('Radha Devi', '9876543243'),
('Anjali Singh', '9876543244'),
('Shreya Gupta', '9876543245'),
('Nisha Sharma', '9876543246'),
('Tanya Kapoor', '9876543247'),
('Komal Jain', '9876543248'),
('Bhavna Patel', '9876543249'),
('Harish Kumar', '9876543250'),
('Gopal Krishna', '9876543251'),
('Vinod Sharma', '9876543252'),
('Rajesh Khanna', '9876543253'),
('Amitabh Singh', '9876543254'),
('Kiran Kumar', '9876543255'),
('Dinesh Yadav', '9876543256'),
('Mohan Rao', '9876543257'),
('Ashok Verma', '9876543258'),
('Ramesh Gupta', '9876543259');
SELECT*FROM CUSTOMERS;

INSERT INTO accounts (customer_id, balance) VALUES
(1, 5000.00),(2, 7500.00),(3, 10000.00),(4, 6500.00),(5, 8200.00),
(6, 9100.00),(7, 4300.00),(8, 12000.00),(9, 3000.00),(10, 15000.00),

(11, 6700.00),(12, 8900.00),(13, 7600.00),(14, 5400.00),(15, 9900.00),
(16, 2500.00),(17, 11100.00),(18, 4700.00),(19, 8300.00),(20, 9200.00),

(21, 6100.00),(22, 7100.00),(23, 8800.00),(24, 4600.00),(25, 10200.00),
(26, 3500.00),(27, 7800.00),(28, 6900.00),(29, 9400.00),(30, 5700.00),

(31, 8100.00),(32, 6200.00),(33, 7200.00),(34, 5300.00),(35, 9800.00),
(36, 4100.00),(37, 8600.00),(38, 7700.00),(39, 6600.00),(40, 8900.00),

(41, 4500.00),(42, 7300.00),(43, 8400.00),(44, 9100.00),(45, 5600.00),
(46, 6700.00),(47, 8200.00),(48, 9300.00),(49, 7100.00),(50, 8800.00);
SELECT*FROM ACCOUNTS;

INSERT INTO transactions (account_id, amount,type, transaction_date) VALUES
(1, 1000.00, 'deposit', '2024-01-01'),
(2, 500.00, 'withdrawal', '2024-01-02'),
(3, 2000.00, 'deposit', '2024-01-03'),
(4, 1500.00, 'withdrawal', '2024-01-04'),
(5, 1200.00, 'deposit', '2024-01-05'),
(6, 800.00, 'withdrawal', '2024-01-06'),
(7, 900.00, 'deposit', '2024-01-07'),
(8, 3000.00, 'deposit', '2024-01-08'),
(9, 700.00, 'withdrawal', '2024-01-09'),
(10, 2500.00, 'deposit', '2024-01-10'),
(11, 600.00, 'withdrawal', '2024-01-11'),
(12, 1100.00, 'deposit', '2024-01-12'),
(13, 1300.00, 'deposit', '2024-01-13'),
(14, 400.00, 'withdrawal', '2024-01-14'),
(15, 2200.00, 'deposit', '2024-01-15'),
(16, 300.00, 'withdrawal', '2024-01-16'),
(17, 1400.00, 'deposit', '2024-01-17'),
(18, 500.00, 'withdrawal', '2024-01-18'),
(19, 1700.00, 'deposit', '2024-01-19'),
(20, 900.00, 'withdrawal', '2024-01-20'),
(21, 1000.00, 'deposit', '2024-01-21'),
(22, 600.00, 'withdrawal', '2024-01-22'),
(23, 2000.00, 'deposit', '2024-01-23'),
(24, 700.00, 'withdrawal', '2024-01-24'),
(25, 1500.00, 'deposit', '2024-01-25'),
(26, 400.00, 'withdrawal', '2024-01-26'),
(27, 1600.00, 'deposit', '2024-01-27'),
(28, 800.00, 'withdrawal', '2024-01-28'),
(29, 2100.00, 'deposit', '2024-01-29'),
(30, 900.00, 'withdrawal', '2024-01-30'),
(31, 1200.00, 'deposit', '2024-02-01'),
(32, 500.00, 'withdrawal', '2024-02-02'),
(33, 1300.00, 'deposit', '2024-02-03'),
(34, 600.00, 'withdrawal', '2024-02-04'),
(35, 2400.00, 'deposit', '2024-02-05'),
(36, 700.00, 'withdrawal', '2024-02-06'),
(37, 1500.00, 'deposit', '2024-02-07'),
(38, 800.00, 'withdrawal', '2024-02-08'),
(39, 1800.00, 'deposit', '2024-02-09'),
(40, 900.00, 'withdrawal', '2024-02-10'),
(41, 1100.00, 'deposit', '2024-02-11'),
(42, 600.00, 'withdrawal', '2024-02-12'),
(43, 1700.00, 'deposit', '2024-02-13'),
(44, 800.00, 'withdrawal', '2024-02-14'),
(45, 1400.00, 'deposit', '2024-02-15'),
(46, 500.00, 'withdrawal', '2024-02-16'),
(47, 1600.00, 'deposit', '2024-02-17'),
(48, 900.00, 'withdrawal', '2024-02-18'),
(49, 2000.00, 'deposit', '2024-02-19'),
(50, 700.00, 'withdrawal', '2024-02-20');
SELECT*FROM TRANSACTIONS;

-- VIEWS
CREATE VIEW CUSTOMER_BALANCE AS
SELECT C.NAME,A.BALANCE
FROM CUSTOMERS C JOIN ACCOUNTS A 
ON C.CUSTOMER_ID=A.CUSTOMER_ID;
SELECT*FROM CUSTOMER_BALANCE;

-- INDEX
CREATE INDEX IDX_TRANSACTION_DATE
ON TRANSACTIONS(TRANSACTION_DATE);
SHOW INDEXES FROM TRANSACTIONS;

-- STORED PROCEDURE

DELIMITER $$
CREATE PROCEDURE GET_BALANCE(ACC_ID INT)
BEGIN
SELECT BALANCE FROM ACCOUNTS 
WHERE ACCOUNT_ID=ACC_ID;
END $$
DELIMITER ;
SHOW PROCEDURE STATUS WHERE DB='BANKING';

-- STUDENT SCHEMA DESIGN
USE STUDENTS;
SHOW TABLES;

CREATE TABLE STUDENTS (
    STUDENT_ID INT PRIMARY KEY 
    AUTO_INCREMENT,
    NAME VARCHAR(100)
);

CREATE TABLE SUBJECTS (
    SUBJECT_ID INT PRIMARY KEY 
    AUTO_INCREMENT,
    SUBJECT_NAME VARCHAR(100)
);

CREATE TABLE MARKS (
    MARK_ID INT PRIMARY KEY 
    AUTO_INCREMENT,
    STUDENT_ID INT,
    SUBJECT_ID INT,
    MARKS INT,
    FOREIGN KEY (STUDENT_ID) REFERENCES students(STUDENT_ID),
    FOREIGN KEY (SUBJECT_ID) REFERENCES subjects(SUBJECT_ID)
);

INSERT INTO SUBJECTS (SUBJECT_NAME) VALUES
('MATHS'), ('SCIENCE'), ('ENGLISH'), ('COMPUTER'), ('PHYSICS');
SELECT*FROM SUBJECTS;

INSERT INTO students (NAME) VALUES
('Aarav Sharma'),('Vivaan Patel'),('Aditya Reddy'),('Arjun Kumar'),('Sai Krishna'),
('Ishaan Verma'),('Rohan Singh'),('Karthik Rao'),('Rahul Mehta'),('Ankit Jain'),
('Priya Nair'),('Ananya Gupta'),('Sneha Iyer'),('Pooja Sharma'),('Neha Agarwal'),
('Kavya Reddy'),('Divya Patel'),('Meera Joshi'),('Riya Kapoor'),('Aishwarya Das'),
('Suresh Kumar'),('Mahesh Babu'),('Ravi Teja'),('Vijay Kumar'),('Prakash Rao'),
('Naveen Reddy'),('Manoj Singh'),('Deepak Yadav'),('Sunil Verma'),('Ajay Mishra'),
('Lakshmi Devi'),('Sita Rani'),('Geeta Kumari'),('Radha Devi'),('Anjali Singh'),
('Shreya Gupta'),('Nisha Sharma'),('Tanya Kapoor'),('Komal Jain'),('Bhavna Patel'),
('Harish Kumar'),('Gopal Krishna'),('Vinod Sharma'),('Rajesh Khanna'),('Amitabh Singh'),
('Kiran Kumar'),('Dinesh Yadav'),('Mohan Rao'),('Ashok Verma'),('Ramesh Gupta');
SELECT*FROM STUDENTS;
USE STUDENTS;
INSERT INTO MARKS(STUDENT_ID, SUBJECT_ID, MARKS) VALUES
(1,1,85),(1,2,78),(1,3,88),(1,4,90),(1,5,75),
(2,1,65),(2,2,70),(2,3,72),(2,4,68),(2,5,60),
(3,1,95),(3,2,92),(3,3,90),(3,4,96),(3,5,94),
(4,1,55),(4,2,60),(4,3,58),(4,4,62),(4,5,59),
(5,1,75),(5,2,80),(5,3,78),(5,4,82),(5,5,77),
(6,1,88),(6,2,85),(6,3,90),(6,4,87),(6,5,89),
(7,1,45),(7,2,50),(7,3,48),(7,4,52),(7,5,47),
(8,1,78),(8,2,82),(8,3,80),(8,4,76),(8,5,79),
(9,1,91),(9,2,89),(9,3,93),(9,4,90),(9,5,92),
(10,1,66),(10,2,70),(10,3,68),(10,4,72),(10,5,69);
SELECT*FROM MARKS;

-- VIEWS

CREATE VIEW STUDENT_TOTAL AS
SELECT STUDENT_ID,
SUM(MARKS) AS TOTAL_MARKS
FROM MARKS
GROUP BY STUDENT_ID;
SELECT* FROM STUDENT_TOTAL;

SELECT STUDENT_ID,SUM(marks) AS total,
    CASE
        WHEN SUM(MARKS) >= 450 THEN 'A'
        WHEN SUM(MARKS) >= 350 THEN 'B'
        WHEN SUM(MARKS) >= 250 THEN 'C'
        ELSE 'D'
    END AS grade
FROM MARKS
GROUP BY STUDENT_ID;

-- INDEX
CREATE INDEX IDX_STUDENT_ID
ON MARKS(STUDENT_ID);

SELECT * FROM MARKS WHERE student_id = 1;

DELIMITER $$
CREATE PROCEDURE STUDENT_RESULT(STUDENT_ID INT)
BEGIN
SELECT S.NAME,SUM(M.MARKS) AS total,
        CASE
            WHEN SUM(M.MARKS) >= 450 THEN 'A'
            WHEN SUM(M.MARKS) >= 350 THEN 'B'
            WHEN SUM(M.MARKS) >= 250 THEN 'C'
            ELSE 'D'
        END AS GRADE
    FROM STUDENTS S JOIN MARKS M 
    ON S.STUDENT_ID = M.STUDENT_ID
    WHERE S.STUDENT_ID = STUDENT_ID
    GROUP BY S.NAME;
END $$
DELIMITER ;

CALL STUDENT_RESULT(1);

-- HOSPITAL SCHEMA DESIGN

USE HOSPITAL;
CREATE TABLE DOCTORS (
DOCTOR_ID INT PRIMARY KEY
AUTO_INCREMENT,
NAME VARCHAR(100),
SPECILIZATION VARCHAR(100)
);
ALTER TABLE DOCTORS
RENAME COLUMN SPECILIZATION TO SPECLIALIZATION;
ALTER TABLE DOCTORS
RENAME COLUMN SPECLIALIZATION TO SPECIALIZATION;
CREATE TABLE PATIENTS(
PATIENT_ID INT PRIMARY KEY
AUTO_INCREMENT,
NAME VARCHAR(100),
AGE INT);

CREATE TABLE APPOINTMENTS (
APPOINTMENT_ID INT PRIMARY KEY 
AUTO_INCREMENT,
DOCTOR_ID INT,
PATIENT_ID INT,
APPOINTMENT_DATE DATE,
FOREIGN KEY (DOCTOR_ID) REFERENCES DOCTORS(DOCTOR_ID),
FOREIGN KEY (patient_id) REFERENCES PATIENTS(PATIENT_ID)
);

INSERT INTO DOCTORS (NAME,SPECIALIZATION) VALUES
('Dr. Ravi Kumar','Cardiologist'),('Dr. Priya Sharma','Dermatologist'),
('Dr. Anil Reddy','Orthopedic'),('Dr. Sneha Iyer','Pediatrician'),
('Dr. Karthik Rao','Neurologist'),
('Dr. Meena Gupta','Gynecologist'),('Dr. Arjun Singh','ENT'),
('Dr. Kavya Nair','Dentist'),('Dr. Rahul Verma','General Physician'),
('Dr. Divya Patel','Psychiatrist'),
('Dr. Sunil Yadav','Cardiologist'),('Dr. Pooja Mehta','Dermatologist'),
('Dr. Ramesh Babu','Orthopedic'),('Dr. Neha Kapoor','Pediatrician'),
('Dr. Vijay Kumar','Neurologist'),
('Dr. Lakshmi Devi','Gynecologist'),('Dr. Ajay Mishra','ENT'),
('Dr. Shreya Gupta','Dentist'),('Dr. Mohan Rao','General Physician'),
('Dr. Tanya Jain','Psychiatrist'),
('Dr. Harish Kumar','Cardiologist'),('Dr. Nisha Sharma','Dermatologist'),
('Dr. Gopal Krishna','Orthopedic'),('Dr. Komal Patel','Pediatrician'),
('Dr. Deepak Singh','Neurologist'),
('Dr. Sita Rani','Gynecologist'),('Dr. Vinod Sharma','ENT'),
('Dr. Bhavna Gupta','Dentist'),('Dr. Rajesh Khanna','General Physician'),
('Dr. Aishwarya Das','Psychiatrist'),
('Dr. Naveen Reddy','Cardiologist'),('Dr. Geeta Kumari','Dermatologist'),
('Dr. Dinesh Yadav','Orthopedic'),('Dr. Anjali Singh','Pediatrician'),
('Dr. Kiran Kumar','Neurologist'),
('Dr. Radha Devi','Gynecologist'),('Dr. Amitabh Singh','ENT'),
('Dr. Meera Joshi','Dentist'),('Dr. Ashok Verma','General Physician'),
('Dr. Riya Kapoor','Psychiatrist'),
('Dr. Sunita Rao','Cardiologist'),('Dr. Pankaj Jain','Dermatologist'),
('Dr. Rohit Mehta','Orthopedic'),('Dr. Shalini Gupta','Pediatrician'),
('Dr. Tarun Verma','Neurologist'),

('Dr. Rekha Sharma','Gynecologist'),('Dr. Manoj Kumar','ENT'),
('Dr. Kunal Singh','Dentist'),('Dr. Seema Patel','General Physician');

INSERT INTO PATIENTS(NAME, AGE) VALUES
('Aarav Sharma',25),('Vivaan Patel',30),('Aditya Reddy',22),('Arjun Kumar',28),('Sai Krishna',35),
('Ishaan Verma',27),('Rohan Singh',40),('Karthik Rao',29),('Rahul Mehta',31),('Ankit Jain',26),
('Priya Nair',24),('Ananya Gupta',23),('Sneha Iyer',32),('Pooja Sharma',29),('Neha Agarwal',34),
('Kavya Reddy',21),('Divya Patel',28),('Meera Joshi',33),('Riya Kapoor',27),('Aishwarya Das',30),
('Suresh Kumar',45),('Mahesh Babu',50),('Ravi Teja',38),('Vijay Kumar',42),('Prakash Rao',36),
('Naveen Reddy',41),('Manoj Singh',39),('Deepak Yadav',37),('Sunil Verma',44),('Ajay Mishra',48),
('Lakshmi Devi',55),('Sita Rani',52),('Geeta Kumari',49),('Radha Devi',53),('Anjali Singh',26),
('Shreya Gupta',24),('Nisha Sharma',28),('Tanya Kapoor',27),('Komal Jain',31),('Bhavna Patel',29),
('Harish Kumar',46),('Gopal Krishna',51),('Vinod Sharma',43),('Rajesh Khanna',47),('Amitabh Singh',54),
('Kiran Kumar',33),('Dinesh Yadav',36),('Mohan Rao',38),('Ashok Verma',45),('Ramesh Gupta',50);

INSERT INTO APPOINTMENTS (DOCTOR_ID, PATIENT_ID, APPOINTMENT_DATE) VALUES
(1,1,'2024-01-01'),(2,2,'2024-01-02'),(3,3,'2024-01-03'),(4,4,'2024-01-04'),(5,5,'2024-01-05'),
(6,6,'2024-01-06'),(7,7,'2024-01-07'),(8,8,'2024-01-08'),(9,9,'2024-01-09'),(10,10,'2024-01-10'),
(11,11,'2024-01-11'),(12,12,'2024-01-12'),(13,13,'2024-01-13'),(14,14,'2024-01-14'),(15,15,'2024-01-15'),
(16,16,'2024-01-16'),(17,17,'2024-01-17'),(18,18,'2024-01-18'),(19,19,'2024-01-19'),(20,20,'2024-01-20'),
(21,21,'2024-01-21'),(22,22,'2024-01-22'),(23,23,'2024-01-23'),(24,24,'2024-01-24'),(25,25,'2024-01-25'),
(26,26,'2024-01-26'),(27,27,'2024-01-27'),(28,28,'2024-01-28'),(29,29,'2024-01-29'),(30,30,'2024-01-30'),
(31,31,'2024-02-01'),(32,32,'2024-02-02'),(33,33,'2024-02-03'),(34,34,'2024-02-04'),(35,35,'2024-02-05'),
(36,36,'2024-02-06'),(37,37,'2024-02-07'),(38,38,'2024-02-08'),(39,39,'2024-02-09'),(40,40,'2024-02-10'),
(41,41,'2024-02-11'),(42,42,'2024-02-12'),(43,43,'2024-02-13'),(44,44,'2024-02-14'),(45,45,'2024-02-15'),
(46,46,'2024-02-16'),(47,47,'2024-02-17'),(48,48,'2024-02-18'),(49,49,'2024-02-19'),(50,50,'2024-02-20');

-- VIEW
CREATE VIEW DOCTOR_APPOINTMENT AS
SELECT D.NAME, COUNT(A.APPOINTMENT_ID) AS TOTAL_APPOINTMENTS
FROM DOCTORS D JOIN APPOINTMENTS A 
 ON D.DOCTOR_ID = A.DOCTOR_ID
GROUP BY D.NAME;
SELECT*FROM DOCTOR_APPOINTMENT;

-- INDEX
CREATE INDEX IDX_APPOINTMENT_DATE
ON APPOINTMENTS(APPOINTMENT_DATE);

-- STORED PROCEDURE
DELIMITER $$
CREATE PROCEDURE PATIENTS_LIST(DOCTOR_ID INT)
BEGIN
SELECT P.NAME, A.APPOINTMENT_DATE
FROM PATIENTS P JOIN APPOINTMENTS A 
 ON P.PATIENT_ID = A.PATIENT_ID
WHERE A.DOCTOR_ID= DOCTOR_ID;
END $$
DELIMITER ;
CALL PATIENTS_LIST(1);






