USE TAXATION_db;
SHOW TABLES;

SELECT COUNT(*) FROM (Income_record);

SELECT SUM(income_amount) 
FROM Income_Record;

SELECT AVG(income_amount)
FROM Income_Record;

SELECT MAX(income_amount)
FROM Income_Record;

SELECT MIN(income_amount)
FROM Income_Record;


SELECT category_id, COUNT(*) AS number_of_records
FROM Income_Record
GROUP BY category_id;

SELECT category_id, SUM(income_amount) 
FROM Income_Record 
GROUP BY category_id;

SELECT category_id, AVG(income_amount) 
FROM Income_Record
GROUP BY category_id;

SELECT category_id, MAX(income_amount) 
FROM Income_Record 
GROUP BY category_id;

SELECT category_id, MIN(income_amount) 
FROM Income_Record 
GROUP BY category_id;

SELECT year_id, SUM(income_amount) 
FROM Income_Record 
GROUP BY year_id;

SELECT year_id, COUNT(*) 
FROM Income_Record
GROUP BY year_id;

SELECT category_id,year_id, SUM(income_amount) 
FROM Income_Record 
GROUP BY category_id,year_id;

SELECT category_id, SUM(income_amount) 
FROM Income_Record 
GROUP BY category_id 
HAVING SUM(income_amount) > 1000000; 

SELECT category_id, AVG(income_amount) AS average_income
FROM Income_Record
GROUP BY category_id
HAVING AVG(income_amount) > 500000;

SELECT year_id, COUNT(*) AS total_records
FROM Income_Record
GROUP BY year_id
HAVING COUNT(*) > 3;

SELECT category_id, SUM(income_amount) AS total_income
FROM Income_Record
GROUP BY category_id
ORDER BY SUM(income_amount) DESC;

SELECT category_id, SUM(income_amount) AS total_income
FROM Income_Record
GROUP BY category_id
HAVING SUM(income_amount) > 1000000
ORDER BY SUM(income_amount) DESC;

SELECT category_id,
       SUM(income_amount) AS total_income,
       AVG(income_amount) AS average_income
FROM Income_Record
GROUP BY category_id;

SELECT category_id,
       year_id,
       SUM(income_amount) AS total_income
FROM Income_Record
GROUP BY category_id, year_id
ORDER BY SUM(income_amount) DESC
LIMIT 1;

SELECT year_id,
       COUNT(DISTINCT taxpayer_id) AS total_taxpayers
FROM Income_Record
GROUP BY year_id;

SELECT category_id,
       SUM(income_amount) AS total_income
FROM Income_Record
GROUP BY category_id
ORDER BY SUM(income_amount) DESC
LIMIT 1;

SELECT year_id,
       SUM(income_amount) AS total_income
FROM Income_Record
GROUP BY year_id
ORDER BY SUM(income_amount) DESC
LIMIT 1;

SELECT category_id,
       AVG(income_amount) AS average_income
FROM Income_Record
GROUP BY category_id
ORDER BY AVG(income_amount) DESC
LIMIT 1;

SELECT category_id,
       COUNT(*) AS total_records
FROM Income_Record
GROUP BY category_id
HAVING COUNT(*) > 2;

SELECT year_id,
       SUM(income_amount) AS total_income
FROM Income_Record
GROUP BY year_id
HAVING SUM(income_amount) > 1000000;

SELECT 
    ic.category_name,
    COUNT(ir.income_id) AS total_records,
    SUM(ir.income_amount) AS total_income,
    AVG(ir.income_amount) AS average_income,
    MAX(ir.income_amount) AS highest_income,
    MIN(ir.income_amount) AS lowest_income
FROM Income_Record ir
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
GROUP BY ic.category_id, ic.category_name;

SELECT 
    ic.category_name,
    SUM(ir.income_amount) AS total_income
FROM Income_Record ir
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
GROUP BY ic.category_id, ic.category_name
ORDER BY SUM(ir.income_amount) DESC;

SELECT 
    fy.financial_year,
    SUM(ir.income_amount) AS total_income
FROM Income_Record ir
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id
GROUP BY fy.year_id, fy.financial_year
ORDER BY SUM(ir.income_amount) DESC;

SELECT 
    ic.category_name,
    AVG(ir.income_amount) AS average_income
FROM Income_Record ir
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
GROUP BY ic.category_id, ic.category_name
ORDER BY AVG(ir.income_amount) DESC;

SELECT 
    ic.category_name,
    COUNT(ir.income_id) AS total_records
FROM Income_Record ir
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
GROUP BY ic.category_id, ic.category_name
HAVING COUNT(ir.income_id) > 2;

SELECT 
    fy.financial_year,
    SUM(ir.income_amount) AS total_income
FROM Income_Record ir
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id
GROUP BY fy.year_id, fy.financial_year
HAVING SUM(ir.income_amount) > 1000000;

SELECT 
    ic.category_name,
    fy.financial_year,
    SUM(ir.income_amount) AS total_income
FROM Income_Record ir
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id
GROUP BY ic.category_id, ic.category_name, fy.year_id, fy.financial_year
ORDER BY SUM(ir.income_amount) DESC
LIMIT 1;

SELECT 
    fy.financial_year,
    COUNT(DISTINCT ir.taxpayer_id) AS total_taxpayers
FROM Income_Record ir
INNER JOIN Financial_Year fy
ON ir.year_id = fy.year_id
GROUP BY fy.year_id, fy.financial_year;

SELECT 
    ic.category_name,
    COUNT(ir.income_id) AS total_records,
    SUM(ir.income_amount) AS total_income,
    AVG(ir.income_amount) AS average_income,
    MAX(ir.income_amount) AS highest_income,
    MIN(ir.income_amount) AS lowest_income
FROM Income_Record ir
INNER JOIN Income_Category ic
ON ir.category_id = ic.category_id
GROUP BY ic.category_id, ic.category_name
ORDER BY SUM(ir.income_amount) DESC;












