import os
from pathlib import Path

import pandas as pd
from sqlalchemy import create_engine, text
from sqlalchemy.engine import URL

CSV_PATH = Path(__file__).resolve().parent.parent / "data" / "Superstore.csv"
df = pd.read_csv(CSV_PATH)

df.columns = ["row_id", "order_id", "order_date", "ship_date", "ship_mode",
              "customer_id", "customer_name", "segment", "country", "city",
              "state", "postal_code", "region", "product_id", "category",
              "sub_category", "product_name", "sales", "quantity",
              "discount", "profit"]

df["order_date"] = pd.to_datetime(df["order_date"], format="%m/%d/%Y")
df["ship_date"]  = pd.to_datetime(df["ship_date"],  format="%m/%d/%Y")

url = URL.create(
    "postgresql+psycopg2",
    username="postgres",
    password=os.environ["PG_PASSWORD"],
    host="localhost",
    port=5432,
    database="superstore",
)
engine = create_engine(url)

with engine.begin() as conn:
    conn.execute(text("TRUNCATE TABLE orders"))
df.to_sql("orders", engine, if_exists="append", index=False)

print("Loaded", len(df), "rows")