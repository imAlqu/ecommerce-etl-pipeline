# E-Commerce ETL Pipeline

Built this as my first real data engineering project. Used a real UK retail
dataset from Kaggle with over 1 million rows — not fake generated data.

## Why I built this

I wanted to work with messy real-world data instead of clean tutorial datasets.
This dataset had cancelled orders, missing customer IDs, negative quantities —
exactly the kind of problems you face in actual data engineering jobs.

## What it does

Reads raw sales CSV → cleans the data → loads into PostgreSQL → runs SQL analysis

- 1,067,371 raw rows extracted
- 6,207 bad rows removed during cleaning
- 19,494 cancelled orders flagged
- 19,493 returns flagged
- 1,061,164 clean rows loaded into PostgreSQL
- 10 SQL queries written for business analysis

## Interesting things I found in the data

- United Kingdom accounts for almost all revenue — £17.8 million out of total
- Nearly 243,000 rows had no Customer ID — kept them as guest orders
- Cancelled invoices always start with the letter C — used that to flag them
- Negative quantities mean returns — flagged separately instead of deleting

## Tech Stack

- Python 3.12
- Pandas
- SQLAlchemy
- PostgreSQL 18
- pgAdmin 4

## Project Structure

ecommerce_etl/
├── data/
│   ├── online_retail_II.csv       # raw data from Kaggle
│   └── online_retail_clean.csv    # cleaned output
├── src/
│   ├── extract.py                 # reads raw CSV
│   ├── transform.py               # all cleaning logic
│   ├── load.py                    # loads into PostgreSQL
│   └── pipeline.py                # runs all 3 steps
├── sql/
│   └── analytics.sql              # 10 business queries
└── README.md


## How to run it

```bash
# install dependencies
pip install pandas sqlalchemy psycopg2-binary openpyxl

# update your DB password in load.py
# change this line:
engine = create_engine('postgresql://postgres:YOUR_PASSWORD@localhost:5433/ecommerce')

# run the pipeline
cd src
python pipeline.py
```

## SQL queries included

1. Top 10 countries by revenue
2. Top 10 best selling products
3. Monthly revenue trend
4. Return rate by country
5. Best day of the week for sales
6. Top 10 customers by total spend
7. Running total revenue by month
8. Country revenue ranking using RANK()
9. Month over month growth using LAG()
10. Full executive KPI summary

## Cleaning decisions I made

- Kept cancelled orders but flagged them — useful for return rate analysis
- Kept guest orders (no Customer ID) — revenue data is still valid
- Filled missing product descriptions with 'No Description'
- Removed rows where price was zero or negative — not real transactions

## What I learned

- Writing modular ETL code — extract, transform and load as separate files
- Real datasets are always messier than you expect
- SQLAlchemy lets you swap databases without changing your Python code
- Window functions like LAG() and RANK() are powerful for business analysis
