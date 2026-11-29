-- 1. Create JOB Table
CREATE TABLE JOB (
    JOB_CODE VARCHAR(10) PRIMARY KEY,
    JOB_DESCRIPTION VARCHAR(50),
    JOB_CHG_HOUR DECIMAL(10, 2),
    JOB_LAST_UPDATE DATE
);

-- 2. Create EMPLOYEE Table
CREATE TABLE EMPLOYEE (
    EMP_NUM INT PRIMARY KEY,
    EMP_LNAME VARCHAR(50),
    EMP_FNAME VARCHAR(50),
    EMP_INITIAL CHAR(1),
    EMP_HIREDATE DATE,
    JOB_CODE VARCHAR(10),
    EMP_YEARS INT,
    FOREIGN KEY (JOB_CODE) REFERENCES JOB(JOB_CODE)
);

-- 3. Create PROJECT Table
CREATE TABLE PROJECT (
    PROJ_NUM INT PRIMARY KEY,
    PROJ_NAME VARCHAR(100),
    PROJ_VALUE DECIMAL(15, 2),
    PROJ_BALANCE DECIMAL(15, 2),
    EMP_NUM INT,
    FOREIGN KEY (EMP_NUM) REFERENCES EMPLOYEE(EMP_NUM)
);

-- 4. Create ASSIGNMENT Table
CREATE TABLE ASSIGNMENT (
    ASSIGN_NUM INT PRIMARY KEY,
    ASSIGN_DATE DATE,
    PROJ_NUM INT,
    EMP_NUM INT,
    ASSIGN_JOB VARCHAR(10), -- Note: The diagram shows a link to JOB_CODE, but data shows generic codes
    ASSIGN_CHG_HOUR DECIMAL(10, 2),
    ASSIGN_HOURS DECIMAL(10, 2),
    ASSIGN_CHARGE DECIMAL(10, 2),
    FOREIGN KEY (PROJ_NUM) REFERENCES PROJECT(PROJ_NUM),
    FOREIGN KEY (EMP_NUM) REFERENCES EMPLOYEE(EMP_NUM)
);

-- ---------------------------------------------------------
-- INSERT DATA
-- ---------------------------------------------------------

-- Insert into JOB
INSERT INTO JOB (JOB_CODE, JOB_DESCRIPTION, JOB_CHG_HOUR, JOB_LAST_UPDATE) VALUES
('500', 'Programmer', 35.75, '2020-11-15'),
('501', 'Systems Analyst', 96.75, '2020-11-15'),
('502', 'Database Designer', 125.00, '2024-03-16'),
('503', 'Electrical Engineer', 84.50, '2020-11-15'),
('504', 'Mechanical Engineer', 67.90, '2020-11-15'),
('505', 'Civil Engineer', 55.78, '2020-11-15'),
('506', 'Clerical Support', 26.87, '2020-11-15'),
('507', 'DSS Analyst', 45.95, '2020-11-15'),
('508', 'Applications Designer', 48.10, '2024-03-16'),
('509', 'Bio Technician', 34.55, '2020-11-15'),
('510', 'General Support', 18.36, '2020-11-15');

-- Insert into EMPLOYEE
INSERT INTO EMPLOYEE (EMP_NUM, EMP_LNAME, EMP_FNAME, EMP_INITIAL, EMP_HIREDATE, JOB_CODE, EMP_YEARS) VALUES
(101, 'News', 'John', 'G', '2000-11-08', '502', 12),
(102, 'Senior', 'David', 'H', '1989-07-12', '501', 23),
(103, 'Arbough', 'June', 'E', '1996-12-01', '503', 16),
(104, 'Ramoras', 'Anne', 'K', '1987-11-15', '501', 25),
(105, 'Johnson', 'Alice', 'K', '1993-02-01', '502', 19),
(106, 'Smithfield', 'William', NULL, '2004-06-22', '500', 8),
(107, 'Alonzo', 'Maria', NULL, '1993-10-10', '500', 19),
(108, 'Washington', 'Ralph', 'B', '1991-08-22', '501', 21),
(109, 'Smith', 'Larry', 'W', '1997-07-18', '501', 15),
(110, 'Olenko', 'Gerald', 'A', '1995-12-11', '505', 17),
(111, 'Wabash', 'Geoff', 'B', '1991-04-04', '506', 21),
(112, 'Smithson', 'Darlene', 'M', '1994-10-23', '507', 18),
(113, 'Joenbrood', 'Delbert', 'K', '1996-11-15', '508', 16),
(114, 'Jones', 'Annelise', NULL, '1994-12-01', '508', 19),
(115, 'Bawangi', 'Travis', 'B', '1992-01-25', '501', 20),
(116, 'Pratt', 'Gerald', 'L', '1997-03-05', '510', 15),
(117, 'Williamson', 'Angie', 'H', '1999-06-19', '509', 16),
(118, 'Frommer', 'James', 'J', '2005-01-04', '510', 7);

-- Insert into PROJECT
INSERT INTO PROJECT (PROJ_NUM, PROJ_NAME, PROJ_VALUE, PROJ_BALANCE, EMP_NUM) VALUES
(15, 'Evergreen', 1453500.00, 1002350.00, 103),
(18, 'Amber Wave', 3500500.00, 2110346.00, 108),
(22, 'Rolling Tide', 805000.00, 500345.20, 102),
(25, 'Starflight', 2650500.00, 2309880.00, 107);

-- Insert into ASSIGNMENT
INSERT INTO ASSIGNMENT (ASSIGN_NUM, ASSIGN_DATE, PROJ_NUM, EMP_NUM, ASSIGN_JOB, ASSIGN_CHG_HOUR, ASSIGN_HOURS, ASSIGN_CHARGE) VALUES
(1001, '2022-03-16', 18, 103, '503', 84.50, 3.5, 295.75),
(1002, '2022-03-16', 22, 117, '509', 34.55, 4.2, 145.11),
(1003, '2022-03-16', 18, 117, '509', 34.55, 2.0, 69.10),
(1004, '2022-03-16', 18, 103, '503', 84.50, 5.9, 498.55),
(1005, '2022-03-16', 25, 108, '501', 96.75, 2.2, 212.85),
(1006, '2022-03-16', 22, 104, '501', 96.75, 4.2, 406.35),
(1007, '2022-03-16', 25, 113, '508', 50.75, 3.8, 192.85),
(1008, '2022-03-16', 18, 103, '503', 84.50, 0.9, 76.05),
(1009, '2022-03-16', 15, 115, '501', 96.75, 5.6, 541.80),
(1010, '2022-03-16', 15, 117, '509', 34.55, 2.4, 82.92),
(1011, '2022-03-16', 25, 105, '502', 105.00, 4.3, 451.50),
(1012, '2022-03-16', 18, 108, '501', 96.75, 3.4, 328.95),
(1013, '2022-03-16', 25, 115, '501', 96.75, 2.0, 193.50),
(1014, '2022-03-16', 22, 104, '501', 96.75, 2.8, 270.90),
(1015, '2022-03-16', 15, 103, '503', 84.50, 6.1, 515.45),
(1016, '2022-03-16', 22, 105, '502', 105.00, 4.7, 493.50),
(1017, '2022-03-16', 18, 117, '509', 34.55, 3.8, 131.29),
(1018, '2022-03-16', 25, 117, '509', 34.55, 2.2, 76.01),
(1019, '2022-03-16', 25, 104, '501', 110.50, 4.9, 541.45),
(1020, '2022-03-16', 15, 101, '502', 125.00, 3.1, 387.50),
(1021, '2022-03-16', 22, 108, '501', 110.50, 2.7, 298.35),
(1022, '2022-03-16', 22, 115, '501', 110.50, 4.9, 541.45),
(1023, '2022-03-16', 22, 105, '502', 125.00, 3.5, 437.50),
(1024, '2022-03-16', 15, 103, '503', 84.50, 3.3, 278.85),
(1025, '2022-03-16', 18, 117, '509', 34.55, 4.2, 145.11);