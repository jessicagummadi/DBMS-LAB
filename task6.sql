use dbms_lab;
SELECT * 
FROM Income_Record
WHERE income_amount=( SELECT MAX(income_amount) FROM Income_Record);
SELECT *
FROM Income_Record
WHERE income_amount=(SELECT MIN(income_amount)FROM Income_Record);
SELECT *
FROM Income_Record
where income_amount >(SELECT AVG(Income_amount)FROM Income_Record);
SELECT *
FROM Income_Record
WHERE income_amount=( SELECT MAX(income_amount) FROM Income_Record);
SELECT* 
FROM TAXPAYER
WHERE taxpayer_id IN (SELECT taxpayer_id FROM TAXPAYER where occupation='Businessman');

SELECT*
FROM TAXPAYER
WHERE taxpayer_id=ANY(SELECT taxpayer_id FROM Income_Record );
SELECT* 
FROM Income_Record
WHERE taxpayer_id IN (SELECT taxpayer_id FROM Income_Record where income_source='Business') AND income_source='Business';
SELECT* 
FROM Income_Record
WHERE year_id IN 
(SELECT year_id
 FROM Financial_Year
 WHERE financial_year='2025-2026');
 SELECT * 
 FROM Income_Record
 WHERE income_amount>(SELECT MIN(income_amount) FROM Income_Record WHERE income_source='Business');
 SELECT * 
 FROM Income_Record
 WHERE income_amount<(SELECT MAX(income_amount) FROM Income_Record WHERE income_source='Salary');
 SELECT * 
 FROM Income_Record
 WHERE income_amount>(SELECT AVG(income_amount) FROM Income_Record);
 SELECT *
 FROM Income_category
 WHERE category_id =ANY(Select category_id FROM Income_Record);
 Select* from TAXPAYER
 where taxpayer_id NOT IN(select taxpayer_id from Income_Record where income_source='Investment');
 
 select taxpayer_id from Income_Record
 where income_amount=(SELECT MAX(income_amount) FROM Income_Record);
 select* from Income_Record;
 select * from Income_Record 
 where income_amount>(SELECT AVG(income_amount) from Income_Record WHERE income_source='Business');
 select * from Income_Record 
 where income_amount>(SELECT AVG(income_amount) from TAXPAYER);
 select* from Income_Record
 where income_id>ANY(select income_id from Income_Record where income_source='INVESTMENT');
 select* from Income_Record
 where income_id>ALL(select income_id from Income_Record where income_source='INVESTMENT');
 select* from Income_Category
 where category_name=ANY(select max(income_amount) from Income_Record where category_name IN(select category_name from income_category));
 
 

 
 

 



