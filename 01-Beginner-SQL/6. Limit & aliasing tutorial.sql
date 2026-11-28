# Limit

select * 
from parks_and_recreation.employee_demographics
limit 3
# top 3
;

select * 
from parks_and_recreation.employee_demographics
order by age desc
limit 3
# oldest 3
;

select * 
from parks_and_recreation.employee_demographics
order by age desc
limit 2, 1
# start after row 2 and take only 1 row
;

# Aliasing

select gender, avg(age)
from parks_and_recreation.employee_demographics
group by gender
having avg(age) > 40
;
# column name = avg(age)

select gender, avg(age) as avg_age_above_40
from parks_and_recreation.employee_demographics
group by gender
having avg_age_above_40 > 40
;
# column name = avg_age_above_40
# aliasing ways:
-- 1. avg(age) as avg_age_above_40
-- 2. avg(age) avg_age_above_40
