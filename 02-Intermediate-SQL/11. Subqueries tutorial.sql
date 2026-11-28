select *
from employee_demographics
;

select *
from employee_demographics
where employee_id in 
	(select employee_id # we can only have 1 column here
    from employee_salary
    where dept_id = 1)
;


# compare everyone's salary with the average salary
select first_name, salary, avg(salary)
from employee_salary
group by first_name, salary
;
# not working. we need the avg of the entire salary column

select first_name, 
salary,
(select avg(salary)
from employee_salary) as avg_salary,
case
	when salary < (select avg(salary) from employee_salary) then "Salary is less than avg"
    when salary > (select avg(salary) from employee_salary) then "Salary is more than avg"
    when salary + (select avg(salary) from employee_salary) then "Salary is equal than avg"
end as salary_comparison
from employee_salary
;


select gender, avg(age), min(age), max(age), count(age)
from employee_demographics
group by gender
;

select avg(max_age) # this is avg of both the gender's max ages
# if alias not given the we have to write avg(`max(age)`)
from (select gender, avg(age) as avg_age, min(age) as min_age, max(age) as max_age, count(age) as count_age
from employee_demographics
group by gender) as agg_table
;