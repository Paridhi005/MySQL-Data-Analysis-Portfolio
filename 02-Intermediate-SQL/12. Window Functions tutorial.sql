# group by
select gender, avg(salary) avg_salary
from employee_demographics dem
join employee_salary sal
	on dem.employee_id = sal.employee_id
group by gender
;

# now we'll use the window function instead of group by
select dem.first_name, dem.last_name, avg(salary) over (partition by gender) 
# here we were about to group it only by gender without being afected by the other columns like first_name n last_name
from employee_demographics dem
join employee_salary sal
	on dem.employee_id = sal.employee_id
;

# Rolling total with gender division
select dem.first_name, 
dem.last_name, gender, salary,
sum(salary) over (partition by gender order by dem.employee_id) as Rolling_Total 
from employee_demographics dem
join employee_salary sal
	on dem.employee_id = sal.employee_id
;

# row number, rank, dense rank
select dem.employee_id, dem.first_name, 
dem.last_name, gender, salary,
row_number() over(partition by gender order by salary desc) row_num,
rank() over(partition by gender order by salary desc) rank_num, # see tom and jerry's rank
dense_rank() over(partition by gender order by salary desc) dense_rank_num # see tom and jerry's rank
from employee_demographics dem
join employee_salary sal
	on dem.employee_id = sal.employee_id
;