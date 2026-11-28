select * 
from parks_and_recreation.employee_salary;

# Comparison operators: =, <, >, !=, <=, >=

select * 
from parks_and_recreation.employee_salary
where first_name = "Leslie";
# "" & '' both do the same work

select * 
from parks_and_recreation.employee_salary
where salary > 50000;
# excludes employees with salary of 50000 & below

select * 
from parks_and_recreation.employee_salary
where salary >= 50000;
# excludes employees with salary of below 50000

select *
from parks_and_recreation.employee_demographics
where gender != "female";
# = means select female
# != means select not female. Here it means select male

select *
from parks_and_recreation.employee_demographics
where birth_date > "1985-01-01";

# Logical operators: AND, OR, NOT

select *
from parks_and_recreation.employee_demographics
where birth_date > "1985-01-01"
and gender = 'male';

select *
from parks_and_recreation.employee_demographics
where birth_date > "1985-01-01"
or not gender = 'male';
# all females or male born after 1985-01-01

select *
from parks_and_recreation.employee_demographics
where (first_name = 'Leslie' and age = 44) or age >= 55;

# Like Statements
-- % means any value
-- _ specific amount of value

select *
from parks_and_recreation.employee_demographics
where first_name like '_err%';

select *
from parks_and_recreation.employee_demographics
where birth_date like '197%';