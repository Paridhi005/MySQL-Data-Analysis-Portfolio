SELECT * 
FROM parks_and_recreation.employee_demographics;

SELECT first_name, 
last_name,
age,
age + 10 * 10,
(age + 10) * 10
FROM parks_and_recreation.employee_demographics;

# PEMDAS (It's a comment)
-- Parenthesis
-- Exponent
-- Multiplication
-- Division
-- Addition
-- Subtraction

select distinct first_name
from parks_and_recreation.employee_demographics;
# disctint means unique

select gender
from parks_and_recreation.employee_demographics;

select distinct gender
from parks_and_recreation.employee_demographics;

select distinct first_name, gender
from parks_and_recreation.employee_demographics;
# unique names are prioritized & hence the gender is repeating