import pandas as pd
from sqlalchemy import create_engine
from sqlalchemy.engine import URL

# ==========================================
# STEP 1 : Load Dataset
# ==========================================

df = pd.read_csv("superstore.csv", encoding="latin1")

# ==========================================
# STEP 2 : Standardize Column Names
# ==========================================

df.columns = (
    df.columns
      .str.strip()
      .str.lower()
      .str.replace(".", "_", regex=False)
)

# ==========================================
# STEP 3 : Rearrange Columns
# ==========================================

column_order = [
    "row_id",
    "order_id",
    "order_date",
    "ship_date",
    "ship_mode",
    "order_priority",

    "customer_id",
    "customer_name",
    "segment",

    "country",
    "market",
    "market2",
    "region",
    "state",
    "city",

    "product_id",
    "category",
    "sub_category",
    "product_name",

    "sales",
    "quantity",
    "discount",
    "profit",
    "shipping_cost",

    "weeknum",
    "year"
]

df = df[column_order]

# ==========================================
# STEP 4 : Convert Data Types
# ==========================================

df["order_date"] = pd.to_datetime(df["order_date"])
df["ship_date"] = pd.to_datetime(df["ship_date"])

# ==========================================
# STEP 5 : Feature Engineering
# ==========================================

df["month"] = df["order_date"].dt.month
df["month_name"] = df["order_date"].dt.month_name()
df["quarter"] = df["order_date"].dt.quarter
df["day_name"] = df["order_date"].dt.day_name()

# Shipping Duration
df["shipping_days"] = (
    df["ship_date"] - df["order_date"]
).dt.days

# Profit Margin
df["profit_margin"] = (
    df["profit"] / df["sales"] * 100
).round(2)

# ==========================================
# STEP 6 : Data Quality Check
# ==========================================

print("=" * 50)
print("DATA INFORMATION")
print("=" * 50)

print(df.info())

print("\nMissing Values")
print(df.isnull().sum())

print("\nDuplicate Rows :", df.duplicated().sum())

print("\nDataset Shape :", df.shape)

print("=" * 50)
print("First 5 Rows")
print("=" * 50)

print(df.head())

# ==========================================
# STEP 7 : Save Clean Dataset
# ==========================================

print("\nClean dataset exported successfully!")

# ==========================================
# STEP 8 : Export to PostgresSql
# ==========================================
url = URL.create(
    drivername="postgresql+psycopg2",
    username="postgres",
    password="Your_Password",
    host="localhost",
    port=5432,
    database="global_superstore"
)
engine = create_engine(url)
df.to_sql(
    "store_report",
    engine,
    if_exists="replace",
    index=False
)
print("Data Imported Successfully!")
