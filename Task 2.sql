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
    financial_year VARCHAR(20) NOT NULL UNIQUE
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
(1,'ABCDE1234F','Anil Kumar','1995-04-12','Software Engineer',1200000.00,'Vijayawada','Active'),
(2,'BCDEF2345G','Bhavana Reddy','1992-08-25','Teacher',650000.00,'Guntur','Active'),
(3,'CDEFG3456H','Chandra Rao','1988-02-14','Businessman',1500000.00,'Vijayawada','Active'),
(4,'DEFGH4567J','Deepika Sharma','1996-11-03','Software Engineer',950000.00,'Hyderabad','Active'),
(5,'EFGHI5678K','Eswar Reddy','1985-06-19','Doctor',1800000.00,'Guntur','Active'),
(6,'FGHIJ6789L','Farhan Ali','1990-09-27','Businessman',1100000.00,'Hyderabad','Inactive'),
(7,'GHIJK7890M','Anusha Rao','1994-01-15','Teacher',550000.00,'Vijayawada','Active'),
(8,'HIJKL8901N','Gopal Krishna','1987-03-22','Farmer',450000.00,'Guntur','Active'),
(9,'IJKLM9012P','Harsha Vardhan','1993-07-10','Software Engineer',1300000.00,'Hyderabad','Active'),
(10,'JKLMN0123Q','Akhil Reddy','1989-12-05','Businessman',900000.00,'Vijayawada','Inactive');

INSERT INTO Income_Category VALUES
(1,'Salary'),
(2,'Business'),
(3,'House Property'),
(4,'Capital Gains'),
(5,'Interest'),
(6,'Other Sources');

INSERT INTO Financial_Year VALUES
(1,'2023-2024'),
(2,'2024-2025'),
(3,'2025-2026');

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

SELECT * FROM Taxpayer;
SELECT * FROM Income_Category;
SELECT * FROM Financial_Year;
SELECT * FROM Income_Record;
SELECT * FROM Tax_office;

SELECT t.full_name, ir.income_source
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id;

SELECT t.full_name, ic.category_name
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id;

SELECT t.full_name, fy.financial_year, ir.income_amount
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id;

ALTER TABLE Income_Record
ADD CONSTRAINT fk_income_taxpayer
FOREIGN KEY (taxpayer_id) REFERENCES Taxpayer(taxpayer_id);

SELECT DISTINCT occupation
FROM Taxpayer;

SELECT DISTINCT category_name
FROM Income_Category;

SELECT DISTINCT financial_year
FROM Financial_Year;

SELECT DISTINCT income_source
FROM Income_Record;

SELECT t.full_name
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
WHERE ic.category_name = 'Salary'
UNION
SELECT t.full_name
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
WHERE ic.category_name = 'Business';

SELECT DISTINCT ir.income_source
FROM Income_Record ir
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id
WHERE fy.financial_year = '2024-2025'
UNION
SELECT DISTINCT ir.income_source
FROM Income_Record ir
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id
WHERE fy.financial_year = '2025-2026';

SELECT full_name
FROM Taxpayer
WHERE occupation = 'Teacher'
UNION
SELECT full_name
FROM Taxpayer
WHERE occupation = 'Software Engineer';

SELECT t.full_name
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
WHERE ic.category_name = 'Salary'
INTERSECT
SELECT t.full_name
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
WHERE ic.category_name = 'Business';

SELECT t.full_name
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id
WHERE fy.financial_year = '2024-2025'
INTERSECT
SELECT t.full_name
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id
WHERE fy.financial_year = '2025-2026';

SELECT t.full_name
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
WHERE ic.category_name = 'Salary'
EXCEPT
SELECT t.full_name
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
WHERE ic.category_name = 'Business';

SELECT t.full_name
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id
WHERE fy.financial_year = '2025-2026'
EXCEPT
SELECT t.full_name
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id
WHERE fy.financial_year = '2024-2025';

SELECT full_name
FROM Taxpayer
WHERE taxpayer_id IN (
    SELECT taxpayer_id
    FROM Income_Record
);

SELECT full_name
FROM Taxpayer
WHERE occupation IN (
    SELECT t.occupation
    FROM Taxpayer t
    INNER JOIN Income_Record ir
    ON t.taxpayer_id = ir.taxpayer_id
    INNER JOIN Income_Category ic
    ON ir.category_id = ic.category_id
    WHERE ic.category_name = 'Business'
);

SELECT full_name
FROM Taxpayer
WHERE taxpayer_id NOT IN (
    SELECT taxpayer_id
    FROM Income_Record
);

SELECT DISTINCT occupation
FROM Taxpayer
WHERE occupation NOT IN (
    SELECT DISTINCT t.occupation
    FROM Taxpayer t
    INNER JOIN Income_Record ir
    ON t.taxpayer_id = ir.taxpayer_id
);

SELECT t.full_name
FROM Taxpayer t
WHERE EXISTS (
    SELECT 1
    FROM Income_Record ir
    WHERE ir.taxpayer_id = t.taxpayer_id
);

SELECT fy.financial_year
FROM Financial_Year fy
WHERE EXISTS (
    SELECT 1
    FROM Income_Record ir
    WHERE ir.year_id = fy.year_id
);

SELECT t.full_name
FROM Taxpayer t
WHERE NOT EXISTS (
    SELECT 1
    FROM Income_Record ir
    WHERE ir.taxpayer_id = t.taxpayer_id
);

SELECT ic.category_name
FROM Income_Category ic
WHERE NOT EXISTS (
    SELECT 1
    FROM Income_Record ir
    WHERE ir.category_id = ic.category_id
);

SELECT full_name, annual_income
FROM Taxpayer
WHERE annual_income > ANY (
    SELECT annual_income
    FROM Taxpayer
    WHERE occupation = 'Teacher'
);

SELECT DISTINCT t.full_name, t.annual_income
FROM Taxpayer t
WHERE t.annual_income > ANY (
    SELECT t2.annual_income
    FROM Taxpayer t2
    INNER JOIN Income_Record ir
    ON t2.taxpayer_id = ir.taxpayer_id
    INNER JOIN Income_Category ic
    ON ir.category_id = ic.category_id
    WHERE ic.category_name = 'Business'
);

SELECT full_name, annual_income
FROM Taxpayer
WHERE annual_income > ALL (
    SELECT annual_income
    FROM Taxpayer
    WHERE occupation = 'Teacher'
);

SELECT DISTINCT t.full_name, t.annual_income
FROM Taxpayer t
WHERE t.annual_income > ALL (
    SELECT t2.annual_income
    FROM Taxpayer t2
    INNER JOIN Income_Record ir
    ON t2.taxpayer_id = ir.taxpayer_id
    INNER JOIN Income_Category ic
    ON ir.category_id = ic.category_id
    WHERE ic.category_name = 'Business'
);

SELECT *
FROM Taxpayer
ORDER BY full_name ASC;

SELECT *
FROM Taxpayer
WHERE annual_income > 800000;

SELECT *
FROM Taxpayer
WHERE occupation = 'Software Engineer';

SELECT ir.*
FROM Income_Record ir
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
WHERE ic.category_name = 'Business';

SELECT *
FROM Income_Record
WHERE income_amount BETWEEN 500000 AND 1000000;

SELECT *
FROM Taxpayer
WHERE full_name LIKE 'A%';

SELECT *
FROM Taxpayer
WHERE city = 'Vijayawada';

SELECT *
FROM Taxpayer
WHERE status = 'Active';

SELECT COUNT(*) AS total_taxpayers
FROM Taxpayer;

SELECT MAX(annual_income) AS highest_annual_income
FROM Taxpayer;

SELECT full_name, annual_income
FROM Taxpayer
WHERE annual_income = (
    SELECT MAX(annual_income)
    FROM Taxpayer
);

SELECT ic.category_name, COUNT(*) AS total_records
FROM Income_Record ir
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
GROUP BY ic.category_id, ic.category_name
ORDER BY total_records DESC
LIMIT 1;

SELECT occupation, COUNT(*) AS total_taxpayers
FROM Taxpayer
GROUP BY occupation;

SELECT COUNT(*) AS active_taxpayers
FROM Taxpayer
WHERE status = 'Active';

SELECT fy.financial_year, COUNT(*) AS total_records
FROM Income_Record ir
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id
GROUP BY fy.year_id, fy.financial_year
ORDER BY total_records DESC
LIMIT 1;