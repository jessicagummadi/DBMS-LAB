CREATE DATABASE IF NOT EXISTS TAXATION_db;
USE TAXATION_db;

DROP TABLE IF EXISTS Income_Record;
DROP TABLE IF EXISTS Financial_Year;
DROP TABLE IF EXISTS Income_Category;
DROP TABLE IF EXISTS Tax_office;
DROP TABLE IF EXISTS Taxpayer;

CREATE TABLE Taxpayer (
    taxpayer_id INT PRIMARY KEY,
    pan_number VARCHAR(10) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    occupation VARCHAR(50) NOT NULL,
    annual_income DECIMAL(12,2) NOT NULL,
    city VARCHAR(50),
    status VARCHAR(20) DEFAULT 'Active'
);

CREATE TABLE Income_Category (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Financial_Year (
    year_id INT PRIMARY KEY,
    financial_year VARCHAR(20) NOT NULL UNIQUE,
    start_date DATE NOT NULL
);

CREATE TABLE Tax_office (
    office_id INT PRIMARY KEY,
    office_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

CREATE TABLE Income_Record (
    income_id INT PRIMARY KEY,
    taxpayer_id INT NOT NULL,
    category_id INT NOT NULL,
    year_id INT NOT NULL,
    income_source VARCHAR(100) NOT NULL,
    income_amount DECIMAL(12,2) NOT NULL,
    office_id INT,
    FOREIGN KEY (taxpayer_id) REFERENCES Taxpayer(taxpayer_id),
    FOREIGN KEY (category_id) REFERENCES Income_Category(category_id),
    FOREIGN KEY (year_id) REFERENCES Financial_Year(year_id),
    FOREIGN KEY (office_id) REFERENCES Tax_office(office_id)
);

INSERT INTO Taxpayer VALUES
(1,'APABCDE123','Anil Kumar','1995-04-12','Software Engineer',1200000.00,'Vijayawada','Active'),
(2,'APBCDEF234','Bhavana Reddy','1992-08-25','Teacher',650000.00,'Guntur','Active'),
(3,'APCDEFG345','Chandra Rao','1988-02-14','Businessman',1500000.00,'Vijayawada','Active'),
(4,'APDEFGH456','Deepika Sharma','1996-11-03','Software Engineer',950000.00,'Hyderabad','Active'),
(5,'APEFGHI567','Eswar Reddy','1985-06-19','Doctor',1800000.00,'Guntur','Active'),
(6,'APFGHIJ678','Farhan Ali','1990-09-27','Businessman',1100000.00,'Hyderabad','Inactive'),
(7,'APGHIJK789','Anusha Rao','1994-01-15','Teacher',550000.00,'Vijayawada','Active'),
(8,'APHIJKL890','Gopal Krishna','1987-03-22','Farmer',450000.00,'Guntur','Active'),
(9,'APIJKLM901','Harsha Vardhan','1993-07-10','Software Engineer',1300000.00,'Hyderabad','Active'),
(10,'APJKLMN012','Akhil Reddy','1989-12-05','Businessman',900000.00,'Vijayawada','Inactive');

INSERT INTO Income_Category VALUES
(1,'Salary Income'),
(2,'Business Income'),
(3,'House Property Income'),
(4,'Capital Gains Income'),
(5,'Interest Income'),
(6,'Other Sources Income');

INSERT INTO Financial_Year VALUES
(1,'2023-2024','2023-04-01'),
(2,'2024-2025','2024-04-01'),
(3,'2025-2026','2025-04-01');

INSERT INTO Tax_office VALUES
(1,'Vijayawada Central Tax Office','Vijayawada'),
(2,'Guntur Tax Office','Guntur'),
(3,'Hyderabad Tax Office','Hyderabad');

INSERT INTO Income_Record VALUES
(1001,1,1,2,'Salary',900000.00,1),
(1002,1,1,3,'Salary',1000000.00,1),
(1003,2,1,2,'Salary',600000.00,2),
(1004,2,1,3,'Salary',650000.00,2),
(1005,3,2,2,'Business',1200000.00,1),
(1006,3,2,3,'Business',1400000.00,1),
(1007,4,1,3,'Salary',850000.00,3),
(1008,5,1,2,'Salary',1500000.00,2),
(1009,5,1,3,'Salary',1600000.00,2),
(1010,6,2,2,'Business',950000.00,3),
(1011,6,2,3,'Business',1050000.00,3),
(1012,7,1,2,'Salary',500000.00,1),
(1013,8,2,3,'Business',400000.00,2),
(1014,9,1,2,'Salary',1100000.00,3),
(1015,9,2,3,'Business',700000.00,3),
(1016,10,2,2,'Business',800000.00,1),
(1017,10,2,3,'Business',850000.00,1);

USE TAXATION_db;

SHOW TABLES;

SELECT * FROM Taxpayer;
SELECT * FROM Income_Category;
SELECT * FROM Financial_Year;
SELECT * FROM Income_Record;

SELECT UPPER(full_name) AS uppercase_name
FROM Taxpayer;

SELECT LOWER(occupation) AS lowercase_occupation
FROM Taxpayer;

SELECT full_name, LENGTH(full_name) AS name_length
FROM Taxpayer;

SELECT pan_number, LEFT(pan_number, 4) AS first_four_characters
FROM Taxpayer;

SELECT CONCAT(full_name, ' - ', occupation) AS taxpayer_details
FROM Taxpayer;

SELECT REPLACE(category_name, 'Income', 'Inc.') AS modified_category
FROM Income_Category;

SELECT TRIM(full_name) AS trimmed_name
FROM Taxpayer;

SELECT SUBSTRING_INDEX(full_name, ' ', 1) AS first_name
FROM Taxpayer;

SELECT CONCAT(
    'Taxpayer : ', full_name,
    '\nOccupation : ', occupation
) AS taxpayer_information
FROM Taxpayer;

SELECT *
FROM Taxpayer
WHERE pan_number LIKE 'AP%';

SELECT full_name, ROUND(annual_income) AS rounded_income
FROM Taxpayer;

SELECT full_name,
       ABS(annual_income - 500000) AS absolute_difference
FROM Taxpayer;

SELECT full_name,
       POWER(annual_income, 2) AS income_square
FROM Taxpayer;

SELECT full_name,
       MOD(annual_income, 1000) AS remainder
FROM Taxpayer;

SELECT full_name,
       ROUND(annual_income, 2) AS rounded_income
FROM Taxpayer;

SELECT full_name,
       CEIL(annual_income) AS ceiling_income,
       FLOOR(annual_income) AS floor_income
FROM Taxpayer;

SELECT full_name,
       FLOOR(1 + RAND() * 100) AS random_number
FROM Taxpayer;

SELECT full_name,
       SQRT(annual_income) AS square_root_income
FROM Taxpayer;

SELECT full_name,
       annual_income,
       annual_income * 1.10 AS increased_income
FROM Taxpayer;

SELECT CURDATE() AS today;

SELECT NOW() AS current_date_time;

SELECT financial_year,
       YEAR(start_date) AS year_value
FROM Financial_Year;

SELECT financial_year,
       MONTH(start_date) AS month_value
FROM Financial_Year;

SELECT financial_year,
       DAY(start_date) AS day_value
FROM Financial_Year;

SELECT financial_year,
       DATE_ADD(start_date, INTERVAL 1 YEAR) AS end_date
FROM Financial_Year;

SELECT financial_year,
       DATE_ADD(start_date, INTERVAL 30 DAY) AS date_after_30_days
FROM Financial_Year;

SELECT financial_year,
       DATE_SUB(start_date, INTERVAL 7 DAY) AS date_before_7_days
FROM Financial_Year;

SELECT financial_year,
       DATEDIFF(CURDATE(), start_date) AS number_of_days
FROM Financial_Year;

SELECT financial_year
FROM Financial_Year
WHERE YEAR(start_date) = YEAR(CURDATE());

SELECT full_name,
       CAST(annual_income AS SIGNED) AS integer_income
FROM Taxpayer;

SELECT taxpayer_id,
       CAST(taxpayer_id AS CHAR) AS taxpayer_id_character
FROM Taxpayer;

SELECT financial_year,
       CAST(start_date AS DATETIME) AS datetime_value
FROM Financial_Year;

SELECT full_name,
       CAST(annual_income AS DECIMAL(12,2)) AS decimal_income
FROM Taxpayer;

SELECT full_name,
       CAST(annual_income AS CHAR) AS income_as_text
FROM Taxpayer;

SELECT full_name,
       CAST(annual_income AS DECIMAL(12,2)) * 0.10 AS estimated_tax
FROM Taxpayer;