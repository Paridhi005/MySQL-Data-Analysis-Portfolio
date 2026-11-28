-- GROUP BY

select gender
from parks_and_recreation.employee_demographics
group by gender
; 

select gender, AVG(age), max(age), min(age), count(age)
from parks_and_recreation.employee_demographics
group by gender
; 

select occupation, salary
from parks_and_recreation.employee_salary
group by occupation, salary
; 

-- ORDER BY
select *
from parks_and_recreation.employee_demographics
order by first_name DESC
; 
# default = ASC (Ascending order)

select *
from parks_and_recreation.employee_demographics
order by gender, age DESC
; 
# Here, gender is in ASC & age is in DESC

select *
from parks_and_recreation.employee_demographics
order by 5, 4 DESC
; 
# Note: prefer not doing this and column numbers can be mistaken easily
