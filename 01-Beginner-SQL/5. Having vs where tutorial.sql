select gender, avg(age)
from parks_and_recreation.employee_demographics
where avg(age) > 40
group by gender
;
# Thia won't run. Bcoz where karne pehle group karna hoga & group wala function toh baadme aata hai.

# Hence we use having here
select gender, avg(age)
from parks_and_recreation.employee_demographics
group by gender
having avg(age) > 40
;

select occupation, avg(salary)
from parks_and_recreation.employee_salary
group by occupation
;

select occupation, avg(salary)
from parks_and_recreation.employee_salary
where occupation like '%manager%'
group by occupation
;

select occupation, avg(salary)
from parks_and_recreation.employee_salary
where occupation like '%manager%'
group by occupation
having avg(salary) > 75000
;