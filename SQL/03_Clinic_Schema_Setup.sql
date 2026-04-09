-- PlatinumRx Assignment
-- File: 03_Clinic_Schema_Setup.sql
-- Description: Creating tables and inserting sample data for Clinic Management System

-- ========================
-- TABLE: clinics
-- ========================
CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

INSERT INTO clinics VALUES
('c1', 'Care Clinic', 'Hyderabad', 'Telangana', 'India'),
('c2', 'Health Plus', 'Bangalore', 'Karnataka', 'India'),
('c3', 'Wellness Center', 'Hyderabad', 'Telangana', 'India');


-- ========================
-- TABLE: customer
-- ========================
CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(15)
);

INSERT INTO customer VALUES
('u1', 'John Doe', '9876543210'),
('u2', 'Jane Smith', '9123456780'),
('u3', 'Mike Ross', '9988776655');


-- ========================
-- TABLE: clinic_sales
-- ========================
CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime TEXT,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

INSERT INTO clinic_sales VALUES
('o1', 'u1', 'c1', 2000, '2021-01-10 10:00:00', 'online'),
('o2', 'u2', 'c2', 5000, '2021-01-15 11:00:00', 'offline'),
('o3', 'u3', 'c1', 3000, '2021-02-20 09:00:00', 'online'),
('o4', 'u1', 'c3', 7000, '2021-02-25 14:00:00', 'offline'),
('o5', 'u2', 'c1', 4000, '2021-03-05 16:00:00', 'online');


-- ========================
-- TABLE: expenses
-- ========================
CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description VARCHAR(100),
    amount DECIMAL(10,2),
    datetime TEXT,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

INSERT INTO expenses VALUES
('e1', 'c1', 'Medical Supplies', 1000, '2021-01-12 08:00:00'),
('e2', 'c2', 'Staff Salary', 2000, '2021-01-18 09:00:00'),
('e3', 'c1', 'Equipment', 1500, '2021-02-22 10:00:00'),
('e4', 'c3', 'Maintenance', 3000, '2021-02-28 12:00:00'),
('e5', 'c1', 'Utilities', 1200, '2021-03-10 13:00:00');