# Data Cleaning – Layoffs Dataset

## Project Overview
This project focuses on cleaning and preparing a global layoffs dataset using MySQL. The objective was to improve data quality and consistency before performing exploratory data analysis.

## Tools Used
- MySQL
- MySQL Workbench
- SQL

## Data Cleaning Process

The following operations were performed:

1. **Staging Table Creation:** Created staging tables to preserve the original dataset during cleaning.
2. **Duplicate Removal:** Used `ROW_NUMBER()` with `PARTITION BY` to identify duplicate records.
3. **Data Standardisation:** Standardised company names, industry categories and country values.
4. **Date Formatting:** Converted date values into the appropriate SQL `DATE` data type.
5. **Missing Value Handling:** Identified blank and NULL values and populated missing industry information where matching records were available.
6. **Unnecessary Record Removal:** Removed records where both total layoffs and percentage laid off were missing.
7. **Final Validation:** Reviewed the cleaned dataset and removed temporary helper columns.

## SQL Concepts Demonstrated
- CREATE TABLE
- INSERT INTO
- Window Functions
- ROW_NUMBER()
- Common Table Expressions (CTEs)
- UPDATE and DELETE
- NULL handling
- STR_TO_DATE()
- Data type modification

## Project Files
- `layoffs.csv` – Original dataset
- SQL cleaning script – Queries used for data preparation

## Outcome
Prepared a cleaner and more consistent dataset suitable for further exploratory analysis.
