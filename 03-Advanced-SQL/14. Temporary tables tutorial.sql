# create temp table from scratch

create temporary table temp_table
(
first_name varchar(50),
last_name varchar(50),
favourite_movie varchar(100)
);

select *
from temp_table
;

insert into temp_table
values (
'Aanya', 'Dhanuka', 'Harry Potter and the magic stone'
);

# practical way of creating temp table

select * 
from employee_salary
;

create temporary table salary_over_50k
select *
from employee_salary
where salary >= 50000
;

select *
from salary_over_50k
;
# these temp tables are not stored in the database. hence, once you close the workbench the temp tables are gone.