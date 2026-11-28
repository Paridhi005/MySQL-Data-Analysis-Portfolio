select first_name,
last_name,
age,
case
	when age <= 30 then 'Young'
    when age between 31 and 50 then 'Old'
    when age > 51 then 'Senior citizen'
end as age_bracket
from employee_demographics
;


-- Giving bonus w.r.t. pay increase
-- 1. < 50000 = 5% bonus
-- 2. > 50000 = 7% bonus
-- 3. Finance department = 10% bonus
select first_name, last_name, salary,
case
	when salary < 50000 then salary * (1+0.05)
    when salary > 50000 then salary * (1+0.07)
end as new_salary,
case
	when dept_id = 6 then salary * .10
end as bonus
from employee_salary
;

select *
from employee_salary
;
# know the dept id

select * 
from parks_departments
;
# know the department names to select finance