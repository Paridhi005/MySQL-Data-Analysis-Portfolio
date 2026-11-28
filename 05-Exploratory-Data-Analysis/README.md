# Exploratory Data Analysis – Layoffs Dataset

## Project Overview
This project explores global company layoffs using MySQL. The objective was to identify patterns and trends across companies, industries, countries and time periods.

The analysis was performed using the cleaned layoffs dataset.

## Tools Used
- MySQL
- MySQL Workbench
- SQL

## Analysis Performed

1. **Overall Layoffs:** Identified maximum layoffs and the highest percentage of workforce reduction.
2. **Company Analysis:** Analysed total layoffs across companies.
3. **Industry Analysis:** Compared layoffs across different industries.
4. **Country Analysis:** Examined the distribution of layoffs by country.
5. **Time-Based Analysis:** Analysed yearly and monthly layoffs.
6. **Rolling Trends:** Calculated cumulative monthly layoffs using window functions.
7. **Company Rankings:** Identified top companies by layoffs for each year using `DENSE_RANK()`.

## SQL Concepts Demonstrated
- Aggregate Functions
- GROUP BY and ORDER BY
- Common Table Expressions (CTEs)
- Window Functions
- SUM() OVER()
- DENSE_RANK()
- Date Functions
- Subqueries

## Project Files
- SQL EDA script – Queries used for exploratory analysis

## Outcome
Identified patterns in global layoffs and demonstrated how SQL can be used to explore, aggregate and analyse real-world datasets.
