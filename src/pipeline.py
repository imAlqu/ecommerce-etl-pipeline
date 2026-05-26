import pandas as pd
from extract import extract
from transform import transform
from load import load

# paths
RAW_FILE = '../data/online_retail_II.csv'
CLEAN_FILE = '../data/online_retail_clean.csv'

# step 1 - extract
df = extract(RAW_FILE)

# step 2 - transform
df = transform(df)

# step 3 - save clean file for now (we'll load to PostgreSQL next)
#df.to_csv(CLEAN_FILE, index=False)
#print(f"Clean data saved to {CLEAN_FILE}")
#print(f"\nSample of clean data:")
#print(df.head(3))
#print(f"\nNew columns we added:")
#print(df.columns.tolist())

# step 3 - save clean csv backup
df.to_csv(CLEAN_FILE, index=False)
print(f"Clean data saved to {CLEAN_FILE}")

# step 4 - load into PostgreSQL
load(df)