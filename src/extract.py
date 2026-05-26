import pandas as pd

def extract(filepath):
    print("Reading data from:", filepath)
    df = pd.read_csv(filepath, encoding='latin-1')
    print(f"Extracted {len(df):,} rows and {len(df.columns)} columns")
    return df