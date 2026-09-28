use dbms_lab;
show tables;
select * from Taxpayer;
select* from Income_Category;
select* from Financial_Year;
select* from Income_Record;
select count(*)
from Income_Record;

select sum(income_amount)
from Income_Record;

select avg(income_amount)
from Income_Record;

select max(income_amount)
from Income_Record;

select min(income_amount)
from Income_Record;

describe Income_Record;

select category_id,count(*) as record_count
from Income_Record group by category_id;

select category_id,sum(income_amount) as total_income
from Income_Record group by category_id;

select category_id,AVG(income_amount) as average_income
from Income_Record group by category_id;

select category_id,max(income_amount) as highest_income 
from Income_Record group by category_id;

select category_id,min(income_amount) as lowest_income
from Income_Record group by category_id;

select year_id,sum(income_amount) as total_income
from Income_Record group by year_id;

select year_id,count(*) as record_count 
from Income_Record group by year_id;

select category_id,year_id,sum(income_amount) as total_income
from Income_Record group by category_id,year_id;

select category_id,sum(income_amount) as total_income
from Income_Record group by category_id having sum(income_amount)>1000000;

select category_id,avg(income_amount) as average_income
from Income_Record group by category_id having avg(income_amount)>500000;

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





























