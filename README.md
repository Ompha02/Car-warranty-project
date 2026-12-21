# Car Warranty Claims Analysis

## Project Overview
Analysing car warranty claims by model and region using R, SQL and ETL to find which models cost the most in claims.

## Tools Used
- R (tidyverse, dplyr)
- SQL
- Excel / CSV
- GitHub

## ETL Process
1. **Extract:** Loaded raw `car_data.csv` from `data_raw/`
2. **Transform:** Cleaned missing values, fixed dates, removed duplicates, created `claim_cost` and `claim_month` columns
3. **Load:** Saved cleaned data to `data_clean/car_data_clean.csv`

## Key Findings
- Total claims analysed
- Top 3 models with highest warranty cost
- Region with highest claims
- Average claim cost by model

## Files
- `analysis.R` - Full R analysis code
- `queries.sql` - SQL queries for claims by model and region
- `data_raw/car_data.csv` - Original raw data
- `data_clean/car_data_clean.csv` - Cleaned data

## How to Run
1. Open `analysis.R` in RStudio
2. Run all lines to reproduce the cleaning and analysis
