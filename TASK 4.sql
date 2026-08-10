USE TAXATION_db;

SHOW TABLES;

SELECT * FROM Taxpayer;
SELECT * FROM Income_Category;
SELECT * FROM Financial_Year;
SELECT * FROM Income_Record;

SELECT 
    t.full_name,
    ir.income_source
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id;

SELECT 
    t.full_name,
    ic.category_name
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id;

SELECT 
    ir.income_id,
    ir.income_source,
    ir.income_amount,
    fy.financial_year
FROM Income_Record ir
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id;

SELECT 
    t.full_name,
    t.annual_income,
    ir.income_amount
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id;

SELECT 
    t.full_name,
    ir.income_source,
    ic.category_name,
    fy.financial_year
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id;

SELECT 
    t.full_name,
    ir.income_source,
    ic.category_name
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
WHERE ic.category_name = 'Salary Income';

SELECT 
    t.full_name,
    t.occupation,
    ir.income_source
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
WHERE ic.category_name = 'Business Income';

SELECT 
    t.full_name,
    t.pan_number,
    t.occupation,
    fy.financial_year,
    fy.start_date,
    DATE_ADD(fy.start_date, INTERVAL 1 YEAR) AS end_date
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id;

SELECT 
    t.full_name,
    ic.category_name
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id;

SELECT 
    t.full_name,
    t.pan_number,
    t.occupation,
    ir.income_source,
    ic.category_name,
    ir.income_amount,
    fy.financial_year,
    fy.start_date,
    DATE_ADD(fy.start_date, INTERVAL 1 YEAR) AS end_date
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id;

SELECT 
    t.taxpayer_id,
    t.full_name,
    t.pan_number,
    ir.income_id,
    ir.income_source,
    ir.income_amount
FROM Taxpayer t
LEFT JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id;

SELECT 
    ic.category_id,
    ic.category_name,
    ir.income_id,
    ir.income_source,
    ir.income_amount
FROM Income_Record ir
RIGHT JOIN Income_Category ic
ON ir.category_id = ic.category_id;

SELECT 
    t.taxpayer_id,
    t.full_name,
    ir.income_id,
    ir.income_source,
    ir.income_amount
FROM Taxpayer t
LEFT JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id

UNION

SELECT 
    t.taxpayer_id,
    t.full_name,
    ir.income_id,
    ir.income_source,
    ir.income_amount
FROM Taxpayer t
RIGHT JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id;

SELECT 
    t.full_name,
    fy.financial_year
FROM Taxpayer t
CROSS JOIN Financial_Year fy;

SELECT 
    A.full_name AS taxpayer_1,
    B.full_name AS taxpayer_2,
    A.occupation
FROM Taxpayer A
INNER JOIN Taxpayer B
ON A.occupation = B.occupation
AND A.taxpayer_id < B.taxpayer_id;

SELECT 
    t.full_name,
    t.pan_number,
    ir.income_source,
    ic.category_name,
    fy.financial_year
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id;

SELECT 
    t.full_name,
    ic.category_name
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id;

SELECT 
    ir.income_source,
    fy.financial_year
FROM Income_Record ir
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id;

SELECT 
    t.full_name,
    t.pan_number,
    t.occupation,
    ir.income_source,
    ic.category_name,
    fy.financial_year,
    ir.income_amount
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id
WHERE ic.category_name = 'Business Income'
AND fy.financial_year = '2025-2026';

SELECT 
    t.taxpayer_id,
    t.full_name,
    t.pan_number,
    t.date_of_birth,
    t.occupation,
    t.annual_income,
    t.city,
    t.status,
    ir.income_id,
    ir.income_source,
    ir.income_amount,
    ic.category_id,
    ic.category_name,
    fy.year_id,
    fy.financial_year,
    fy.start_date,
    DATE_ADD(fy.start_date, INTERVAL 1 YEAR) AS end_date
FROM Taxpayer t
INNER JOIN Income_Record ir
ON t.taxpayer_id = ir.taxpayer_id
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id;