CREATE DATABASE IF NOT EXISTS TAXATION_db;
USE TAXATION_db;

DROP TABLE IF EXISTS Income_Record;
DROP TABLE IF EXISTS Financial_year;
DROP TABLE IF EXISTS Income_category;
DROP TABLE IF EXISTS Taxpayer;
DROP TABLE IF EXISTS Tax_office;

CREATE TABLE Taxpayer (
    taxpayer_id INT PRIMARY KEY,
    pan_number VARCHAR(10) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    occupation VARCHAR(50) NOT NULL,
    annual_income DECIMAL(12,2) NOT NULL,
    email VARCHAR(100) UNIQUE,
    is_active BOOLEAN NOT NULL
);

INSERT INTO Taxpayer
(taxpayer_id, pan_number, full_name, date_of_birth, occupation, annual_income, email, is_active)
VALUES
(101, 'ABCDE1234F', 'Ravi Kumar', '1995-06-15', 'Software Engineer', 850000.00, 'ravi.kumar@example.com', TRUE),
(102, 'BCDEF2345G', 'Priya Sharma', '1992-11-22', 'Doctor', 1200000.00, 'priya.sharma@example.com', TRUE),
(103, 'CDEFG3456H', 'Arjun Reddy', '1988-03-10', 'Business Owner', 1800000.00, 'arjun.reddy@example.com', TRUE),
(104, 'DEFGH4567J', 'Sneha Patel', '1998-08-05', 'Teacher', 620000.00, 'sneha.patel@example.com', TRUE),
(105, 'EFGHJ5678K', 'Kiran Rao', '1990-01-18', 'Freelancer', 750000.00, 'kiran.rao@example.com', TRUE),
(106, 'FGHJK6789L', 'Meera Singh', '1985-12-30', 'Consultant', 1500000.00, 'meera.singh@example.com', TRUE);

CREATE TABLE Income_category (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(200) NOT NULL,
    taxable BOOLEAN NOT NULL
);

INSERT INTO Income_category
(category_id, category_name, description, taxable)
VALUES
(1, 'Salary', 'Income received from employment', TRUE),
(2, 'Business', 'Income earned from business activities', TRUE),
(3, 'House Property', 'Income received from property or rent', TRUE),
(4, 'Capital Gains', 'Income from transfer of eligible assets', TRUE),
(5, 'Other Sources', 'Income such as bank interest', TRUE),
(6, 'Agriculture Income', 'Income from eligible agricultural activities', TRUE);

CREATE TABLE Financial_year (
    year_id INT PRIMARY KEY,
    year_label VARCHAR(9) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    filing_deadline DATE,
    is_current BOOLEAN NOT NULL
);

INSERT INTO Financial_year
(year_id, year_label, start_date, end_date, filing_deadline, is_current)
VALUES
(1, '2025-2026', '2025-04-01', '2026-03-31', '2026-07-31', TRUE);

CREATE TABLE Income_Record (
    income_id INT PRIMARY KEY,
    taxpayer_id INT NOT NULL,
    income_source VARCHAR(100) NOT NULL,
    category_name VARCHAR(50) NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    received_date DATE NOT NULL,
    financial_year VARCHAR(9) NOT NULL,
    FOREIGN KEY (taxpayer_id) REFERENCES Taxpayer(taxpayer_id),
    FOREIGN KEY (category_name) REFERENCES Income_category(category_name)
);

INSERT INTO Income_Record
(income_id, taxpayer_id, income_source, category_name, amount, received_date, financial_year)
VALUES
(1001, 101, 'TechNova Solutions', 'Salary', 850000.00, '2026-03-31', '2025-2026'),
(1002, 102, 'City Care Hospital', 'Salary', 1200000.00, '2026-03-31', '2025-2026'),
(1003, 103, 'Reddy Enterprises', 'Business', 1800000.00, '2026-03-31', '2025-2026'),
(1004, 104, 'Sunrise School', 'Salary', 620000.00, '2026-03-31', '2025-2026'),
(1005, 105, 'Web Design Projects', 'Business', 750000.00, '2026-03-31', '2025-2026'),
(1006, 106, 'Professional Consulting', 'Business', 1500000.00, '2026-03-31', '2025-2026');

UPDATE Taxpayer
SET annual_income = 950000.00
WHERE taxpayer_id = 101;

UPDATE Taxpayer
SET occupation = 'Software Consultant'
WHERE taxpayer_id = 105;

UPDATE Taxpayer
SET is_active = TRUE
WHERE taxpayer_id = 106;

INSERT INTO Taxpayer
(taxpayer_id, pan_number, full_name, date_of_birth, occupation, annual_income, email, is_active)
VALUES
(107, 'GHIJK7890M', 'Anjali Devi', '1994-05-20', 'Accountant', 900000.00, 'anjali.devi@example.com', TRUE);

DELETE FROM Taxpayer
WHERE taxpayer_id = 107;
CREATE TABLE Tax_office (
    office_id INT PRIMARY KEY,
    office_name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL
);

INSERT INTO Tax_office
(office_id, office_name, city)
VALUES
(230917, 'Archana IT Solutions', 'Hyderabad'),
(230155, 'Archana IT Solutions', 'Hyderabad');

SELECT * FROM Taxpayer;
SELECT * FROM Income_category;
SELECT * FROM Financial_year;
SELECT * FROM Income_Record;
SELECT * FROM Tax_office;
