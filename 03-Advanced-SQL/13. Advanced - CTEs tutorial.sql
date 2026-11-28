# cte = common table expression = almost like a temporary table
with cte_example as
(
select gender, avg(salary) avg_sal, max(salary) max_sal, min(salary) min_sal, count(salary) cou_sal
# instead of this way of naming the columns
# we can do - with cte_example (Gender, avg_sal, max_sal, min_sal, cou_sal) as
from employee_demographics dem
join employee_salary sal
	on dem.employee_id = sal.employee_id
group by gender
)
select avg(avg_sal) total_avg
from cte_example
;


# subquery
select avg(avg_sal) total_avg
from (
select gender, avg(salary) avg_sal, max(salary) max_sal, min(salary) min_sal, count(salary) cou_sal
from employee_demographics dem
join employee_salary sal
	on dem.employee_id = sal.employee_id
group by gender
) as example_subquery
;
# Both get the same output


# creating multiple ctes
with cte_example as
(
select employee_id, gender, birth_date
from employee_demographics dem
where birth_date > '1985-01-01'
),
cte_example2 as
(
select employee_id, salary
from employee_salary
where salary > 50000
)
select *
from cte_example
join cte_example2
	on cte_example.employee_id = cte_example2.employee_id
;