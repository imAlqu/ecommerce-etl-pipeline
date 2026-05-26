import pandas as pd
from sqlalchemy import create_engine

def load(df):
    print("Loading data into PostgreSQL...")

    # connect to your ecommerce database
    # format: postgresql://username:password@host:port/database_name
    engine = create_engine('postgresql://postgres:postgres@localhost:5433/ecommerce')

    # load the data into a table called sales
    df.to_sql(
        name='sales',
        con=engine,
        if_exists='replace',
        index=False,
        chunksize=1000
    )

    print(f"Done! {len(df):,} rows loaded into the sales table")