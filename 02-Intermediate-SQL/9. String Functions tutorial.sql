select length('paridhi');

select first_name, length(first_name) as len
from employee_demographics
order by len
;


select upper('paridhi');
select lower('PARIDHI');

select first_name, upper(first_name) as CAPS 
from employee_demographics
;


select trim('      sky        ');
select ltrim('      sky        ');
select rtrim('      sky        ');


select first_name, 
left(first_name, 4),
# selecting 4 characters from the left
right(first_name, 4),
substring(first_name, 3, 2),
birth_date,
substring(birth_date, 6, 2) as month
from employee_demographics
;


select first_name, replace(first_name, 'a', 'z')
# it's case sensitive
from employee_demographics
;


select locate('r', 'April');

select first_name, locate('an', first_name)
from employee_demographics
;


select first_name, last_name,
concat(first_name, ' ', last_name) as full_name
from employee_demographics
;