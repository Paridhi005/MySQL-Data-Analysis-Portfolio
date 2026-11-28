# Trigger is a block of code that executes automatically when an event occurs.

select *
from employee_demographics
;

select * 
from employee_salary
;

# Write a trigger that when data is updated in salary it's gonna also update the demographics for us

delimiter $$
create trigger employee_insert
	after insert on employee_salary
    for each row
begin
	insert into employee_demographics (employee_id, first_name, last_name)
    values (new.employee_id, new.first_name, new.last_name);
end $$
delimiter ;

insert into employee_salary (employee_id, first_name, last_name, occupation, salary, dept_id)
values (13, 'Aaron', 'Blackford', 'Sales Manager', 1000000, null);


# An event takes place when it is scheduled.
# event: check employee's age and remove the once above a certain age limit

select *
from employee_demographics
;

delimiter $$
create event delete_retirees
on schedule every 30 second
do
begin
	delete
    from employee_demographics
    where age>=60;
end $$
delimiter ;

# issues to look for if this doesn't work:
-- 1. 
show variables like 'event%';
# this could be off sometimes, so we need to turn it on.alter

-- 2. we migth not have permission to delete things
-- edit > preferences > sql editor > untick safe updates (at the bottom) > ok