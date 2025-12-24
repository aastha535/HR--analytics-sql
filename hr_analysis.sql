create database hr_project;
use hr_project;


---creating table---

create table hr_data (
satisfaction_level decimal (3,2),
last_evaluation decimal(3,2),
number_project int ,
average_monthly_hours int,
time_spend_company int,
work_accident tinyint,
`left` tinyint,
promotion_last_5years tinyint,
sales varchar(50),
salary varchar(20)
);

describe hr_data;
show tables;

step 1- data cleaning-------

select count(*) as total_rows
from hr_comma_sep;

---checking null values---
select
sum( satisfaction_level is null) as null_satisfaction,
sum(last_evaluation is null) as null_evaluation,
sum(number_project is null) as null_projects,
sum(average_montly_hours is null) as
null_satisfaction_hours,
sum(time_spend_company is null)as null_time_spent,
sum(work_accident is null ) as null_work_acccident,
sum(`left`is null) as null_left,
sum(promotion_last_5years is null) as null_promotion,
sum(sales is null) as null_department,
sum(salary is null) as null_salary
from hr_comma_sep;


----checking invalid values---

select *
from hr_comma_sep
where satisfaction_level not between 0 and 1
or last_evaluation not between 0 and 1;



---renaming bad column----

alter table hr_comma_sep
change average_montly_hours
average_monthly_hours int;

select count(*) from hr_comma_sep;



---data analysis----

---total employees--


select count(*) as total_employees 
from hr_comma_sep;


--empoyees who left---

select count(*) as employees_left
from hr_comma_sep
where `left`= 1


----attrition rate(%)---

select
round(sum(`left`) / count(*) * 100,2) as attrition_rate 
from hr_comma_sep;


----satisfaction level vs attrition---

select
`left`,
round(avg(satisfaction_level), 2) as avg_satisfaction
from hr_comma_sep
group by `left` ;

---average monthly hours vs attrition----

select
`left`,
round(avg( average_montly_hours), 0) as avg_montly_hours
from hr_comma_sep
group by `left`;


---department wise attiration---
select
sales as department,
count(*) as total_employees,
sum(`left`) as employees_left
from hr_comma_sep
group by sales
order by employees_left desc;


----salary vs attrition---
select
salary,
count(*) as total_employees,
sum(`left`) as employees_left
from hr_comma_sep
group by salary;


-----promotion impact---


select
promotion_last_5years,
count(*) as employees,
sum(`left`) as employees_left
from hr_comma_sep
group by promotion_last_5years;


------work accident vs attrition-----

select
work_accident,
count(*) as total_employees,
sum(`left`) as emloyees_left
from hr_comma_sep
group by work_accident;



---high risk employees(important bussiness insight---

select *
from hr_comma_sep
where satisfaction_level < 0.4
and average_montly_hours > 200
and promotion_last_5years = 0
and `left` =1;


----workload categorization---

select
case
when average_montly_hours >250 then 'overload'
when average_montly_hours between 180 and 250 then 'normal'
else 'underworked'
end as workload,
count(*) as employee_count
from hr_comma_sep
group by workload;

-----end of project-----



