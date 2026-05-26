import pandas as pd

def transform(df):
    print("Starting transformation...")
    print(f"Rows before cleaning: {len(df):,}")

    # YOUR DECISION 1 — fix column names (remove space from Customer ID)
    df.columns = df.columns.str.strip().str.replace(' ', '_')

    # YOUR DECISION 2 — drop rows where both Description and Customer_ID are null
    df['Description'] = df['Description'].fillna('No Description')
    df['Customer_ID'] = df['Customer_ID'].fillna(0).astype(int)

    # Cancelled orders have a C prefix on invoice number e.g C489434
    # keeping them but marking them so we can analyse return rates later
    df['is_cancelled'] = df['Invoice'].astype(str).str.startswith('C')

    # YOUR DECISION 4 — flag returns (negative quantity)
    df['is_return'] = df['Quantity'] < 0

    # YOUR DECISION 5 — remove rows where Price is 0 or negative
    df = df[df['Price'] > 0]

    # YOUR DECISION 6 — convert InvoiceDate to datetime
    df['InvoiceDate'] = pd.to_datetime(df['InvoiceDate'])

    # YOUR DECISION 7 — add revenue column (your own feature)
    df['revenue'] = df['Quantity'] * df['Price']

    # YOUR DECISION 8 — add date parts for analysis
    df['year'] = df['InvoiceDate'].dt.year
    df['month'] = df['InvoiceDate'].dt.month
    df['day_of_week'] = df['InvoiceDate'].dt.day_name()

    print(f"Rows after cleaning: {len(df):,}")
    print(f"Cancelled orders: {df['is_cancelled'].sum():,}")
    print(f"Return rows: {df['is_return'].sum():,}")
    return df