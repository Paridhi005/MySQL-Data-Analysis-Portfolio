# Data Cleaning – Layoffs Dataset

## Project Overview
This project focuses on cleaning and preparing a global layoffs dataset using MySQL. The objective was to improve data quality and consistency before performing exploratory data analysis.

## Key Findings
- Cleaned and standardized a multi-year global layoffs dataset in MySQL—deduplicating records, normalizing inconsistent industry and country labels, converting date formats, and handling nulls.
- Wrote multi-step CTEs and window functions (DENSE_RANK(), rolling SUM()) to track cumulative layoff waves, finding that ~65% of 2020's 80,998 layoffs hit in April–May alone and that Consumer (45,182) and Retail (43,613) were the hardest-hit sectors.
- Highlighted the structural shift among the top 5 companies laid off each year—from travel and mobility leaders during the 2020 pandemic shock (Uber: 7,525; Booking.com: 4,375) to Big Tech cost-cutting in 2022 (Meta: 11,000; Amazon: 10,150).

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
