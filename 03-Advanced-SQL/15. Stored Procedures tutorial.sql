# create a procedure
create procedure large_salaries()
select * 
from employee_salary
where salary >= 50000
;

# call a procedure
call large_salaries();

# creating procedure with multiple queires
create procedure large_salaries2()
select * 
from employee_salary
where salary >= 50000
;
select * 
from employee_salary
where salary >= 10000
;
# The large_salaries2 procedure didn't count this 2nd query as it consider it as another different query coz of the delimiter (;)

# How to fix this?
# we can also use // 
# here we changed the delimiter into $$
delimiter $$ 
create procedure large_salaries3()
begin
	select * 
	from employee_salary
	where salary >= 50000
	;
	select * 
	from employee_salary
	where salary >= 10000
	;
end $$
delimiter ;
-- here we changed the delimiter back to ';'

call large_salaries3();


# Parameters
delimiter $$ 
create procedure search_salaries(huggymuffin int) #input value
begin
	select salary
	from employee_salary
    where employee_id = huggymuffin
	;
end $$
delimiter ;
# Better parameter naming ways:
-- 1. employee_id_param
-- 2. p_employee_id

call search_salaries(1); # 1 is the input parameter - huggymuffin