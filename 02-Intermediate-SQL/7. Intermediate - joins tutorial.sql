select *
from parks_and_recreation.employee_demographics
;

select *
from parks_and_recreation.employee_salary
;

# employee id is present in both the tables & column name is also same

# inner join
-- returns rows that are the same in both columns from both tables
-- represented as "join" or "inner join"

select *
from parks_and_recreation.employee_demographics as dem
join parks_and_recreation.employee_salary as sal
	on dem.employee_id = sal.employee_id
;
# we are joining the demographics table to the salary table based on these 2 columns

select dem.employee_id, age, occupation
from parks_and_recreation.employee_demographics as dem
join parks_and_recreation.employee_salary as sal
	on dem.employee_id = sal.employee_id
;

# outer join
-- 1. Left join:
-- returns full left tabel & only the common rows from the right table
-- represented as "left join" or "left outer join"

select *
from parks_and_recreation.employee_demographics as dem #left table
left join parks_and_recreation.employee_salary as sal # right table
	on dem.employee_id = sal.employee_id
;

-- 2. Right join:
-- returns full right tabel & only the common rows from the left table
-- represented as "right join" or "right outer join"

select *
from parks_and_recreation.employee_demographics as dem #left table
right join parks_and_recreation.employee_salary as sal # right table
	on dem.employee_id = sal.employee_id
;

# Self join
-- It is a join where we tie the table to itself.
-- Why would we do that?

# Example asnwer = Assigning secret santa
select emp1.employee_id as emp_santa,
emp1.first_name as first_name_santa,
emp1.last_name as last_name_santa,
emp2.employee_id as emp_to_be_gifted,
emp2.first_name as first_name_emp,
emp2.last_name as last_name_emp
from employee_salary emp1
join employee_salary emp2
	on emp1.employee_id + 1 = emp2.employee_id
;

# Joining multiple tables together
select *
from parks_and_recreation.employee_demographics as dem
inner join parks_and_recreation.employee_salary as sal
	on dem.employee_id = sal.employee_id
inner join parks_departments as dept
	on sal.dept_id = dept.department_id
;

select *
from parks_departments
; 
# This is called as a reference table