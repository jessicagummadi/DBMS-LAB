use dbms_lab;
create view highest_income as
select * from Income_Record
where income_amount=(select max(income_amount) from Income_Record);
select * from highest_income;
create view lowest_income as
select* from Income_Record
where income_amount=(select min(income_amount)from Income_Record);
select * from lowest_income;
create view greater_than_average_income as
select* from Income_Record
where income_amount>(select avg(income_amount)from Income_Record);
select * from greater_than_average_income;
create view equals_to_highest_income as
select* from Income_Record
where income_amount=(select max(income_amount) from Income_Record);
select* from equals_to_highest_income;
create view business as
select* from Income_Record
where taxpayer_id IN (select taxpayer_id from TAXPAYER where occupation='Businessman');
select* from business;

create view taxpayer as
SELECT*
FROM TAXPAYER
WHERE taxpayer_id=ANY(SELECT taxpayer_id FROM Income_Record );
select* from taxpayer;
create view business_taxpayers as
SELECT* 
FROM Income_Record
WHERE taxpayer_id IN (SELECT taxpayer_id FROM Income_Record where income_source='Business') AND income_source='Business';
select* from business_taxpayers;
create view income_financial_year_25_26 as
SELECT i.income_id,i.income_source,i.income_amount,f.financial_year,i.year_id as income_year_id
FROM Income_Record i
inner join Financial_Year f on i.year_id=f.year_id
 WHERE f.financial_year='2025-2026';
 select* from income_financial_year_25_26;
 create view greater_minimum_business as
SELECT * 
 FROM Income_Record
 WHERE income_amount>(SELECT MIN(income_amount) FROM Income_Record WHERE income_source='Business');
 select* from greater_minimum_business;
create view less_salary as
SELECT * 
 FROM Income_Record
 WHERE income_amount<(SELECT MAX(income_amount) FROM Income_Record WHERE income_source='Salary');
 select* from less_salary;
 create view average_greater as 
 SELECT * 
 FROM Income_Record
 WHERE income_amount>(SELECT AVG(income_amount) FROM Income_Record);
 select* from average_greater;
 create view income_category_record as
 SELECT *
 FROM Income_category
 WHERE category_id =ANY(Select category_id FROM Income_Record);
 select* from income_category_record;
 create view no_investment as
 Select* from TAXPAYER
 where taxpayer_id NOT IN(select taxpayer_id from Income_Record where income_source='Investment');
 select* from no_investment;
 
 
 create view taxpayer_high_income as
 select taxpayer_id from Income_Record
 where income_amount=(SELECT MAX(income_amount) FROM Income_Record);
 select* from taxpayer_high_income;
 create view greater_income_than_business as
  select * from Income_Record 
 where income_amount>(SELECT AVG(income_amount) from Income_Record WHERE income_source='Business');
select* from greater_income_than_business;
create view taxpayers_income_greater_than_avg_income as
select * from Income_Record 
 where income_amount>(SELECT AVG(income_amount) from TAXPAYER);
 select* from taxpayers_income_greater_than_avg_income;
 drop view greater_than_every_investment_record ;
 create view greater_than_every_investment_record as
  select* from Income_Record
 where income_id>ALL(select income_id from Income_Record where income_source='INVESTMENT');
 select* from greater_than_every_investment_record;
 create view greater_than_atleast_one_investment as
 select* from Income_Record
 where income_id>ANY(select income_id from Income_Record where income_source='INVESTMENT');
 select* from greater_than_atleast_one_investment;
 create view highest_income_record as
  select* from Income_Category
 where category_name=ANY(select max(income_amount) from Income_Record where category_name IN(select category_name from income_category));
select* from highest_income_record;
 
 
 
 
 
 
 
 
 
 





