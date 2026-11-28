USE world_layoffs;

select * 
from layoffs
;

-- Steps:
-- 1. Remove duplicates
-- 2. Standardize the Data
-- 3. Null values or blank values
-- 4. Remove any unnecessary rows and columns


-- 1. Remove duplicates

create table layoffs_staging
like layoffs
;
# working on the staging data to keep the og raw data safe.

select * 
from layoffs_staging
;

insert layoffs_staging
select *
from layoffs
;

select *,
row_number() over(
partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions
) as row_num
from layoffs_staging
;
# date me ``(back ticks) hai coz date is a keyword.
# yaha kiska row_num 2 hai toh means uska duplicate hai.

# Let's see the duplicate rows only
with duplicate_cte as
(
select *,
row_number() over(
partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions
) as row_num
from layoffs_staging
) select *
from duplicate_cte
where row_num > 1
;
# This has the list of duplicate companys.

# Let's recheck for a company. eg: Casper
select *
from layoffs_staging
where company = 'Casper'
;
# Here we see that only row 1 & 3 are duplicates. Row 2 is not.
# In duplicates also we don't wanna remove both. We want to remove just one duplicate.

# creating a duplicate table of layoffs_staging
-- schemas > world_layoffs > layoffs_staging (right click) > copy to clipboard >  create statement > paste it on the sql sheet

-- table name edited
CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int
-- this is the new column added
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select *
from layoffs_staging2
;

# we just created a copy of layoffs_staging and added a new row called row_num
insert into layoffs_staging2
select *,
row_number() over(
partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions
) as row_num
from layoffs_staging
;

# selecting the duplicates
select *
from layoffs_staging2
where row_num > 1
;

# deleting the duplicates
delete
from layoffs_staging2
where row_num > 1
;

select *
from layoffs_staging2
;


-- 2. Standardize the Data

# removing the extra spaces before the company names
select company, trim(company)
from layoffs_staging2
;

update layoffs_staging2
set company = trim(company)
;

# checking industries
select distinct industry
from layoffs_staging2
order by 1
;

select *
from layoffs_staging2
where industry like 'Crypto%'
;

update layoffs_staging2
set industry = 'Crypto'
where industry like 'Crypto%'
;

# checking location
select distinct location
from layoffs_staging2
order by 1
;
# everything looks okay

# checking country
select distinct country
from layoffs_staging2
order by 1
;
# united states got the issue

update layoffs_staging2
set country = 'United States'
where country like 'United State%'
;

# another way to fix it for multiple countires with period in the end:
select distinct country, trim(trailing '.' from country)
from layoffs_staging2
order by 1
;
update layoffs_staging2
set country = trim(trailing '.' from country)
where country like 'United State%'
;


# fixing date from 'text' to 'date' column
select `date`,
str_to_date(`date`, '%m/%d/%Y')
from layoffs_staging2
;
# small d n m. whereas caps Y represents yyyy.

update layoffs_staging2
set `date` = str_to_date(`date`, '%m/%d/%Y')
;

select `date`
from layoffs_staging2
;
# But isse sirf format fix hua hai. schemas me date ka type abhi bhi text hi hai. Now we can fix that since it is correctly formatted.

alter table layoffs_staging2
modify column `date` date
;
# Fixed!


-- 3. Null values or blank values

select * 
from layoffs_staging2
;

# industry
select distinct industry
from layoffs_staging2
;
# It has missing and null values

select * 
from layoffs_staging2
where industry is null
or industry = ''
;
# now we can look for campany entries and add their industry as per the other entries.

# look for Aidbnb
select *
from layoffs_staging2
where company = 'Airbnb'
;
# here we got to know ki SF Bay Area ki Airbnb is a Travel industry company.

select *
from layoffs_staging2 t1
join layoffs_staging2 t2
	on t1.company = t2.company
    and t1.location = t2.location
where (t1.industry is null or t1.industry = '')
and t2.industry is not null
;

# set blanks also as null
update layoffs_staging2
set industry = null
where industry = ''
;

select t1.industry, t2.industry
from layoffs_staging2 t1
join layoffs_staging2 t2
	on t1.company = t2.company
    and t1.location = t2.location
where t1.industry is null
and t2.industry is not null
;

update layoffs_staging2 t1
join layoffs_staging2 t2
	on t1.company = t2.company
set t1.industry = t2.industry
where t1.industry is null
and t2.industry is not null
;

# recheck
select * 
from layoffs_staging2
where industry is null
or industry = ''
;
-- Bally's left coz it had only 1 row
-- we can fill null values for columns like total_laid_off etc. coz we don't have the total no. of employees.


# deleting unwanted info. (only if we are super sure)
select * 
from layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null
;

delete
from layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null
;

select *
from layoffs_staging2
;

alter table layoffs_staging2
drop column row_num
;