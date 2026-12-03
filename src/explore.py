
import pandas as pd
from pathlib import Path

project_dir = Path(__file__).resolve().parent.parent
file_path = project_dir / "data" / "raw" / "Sample - Superstore.csv"

df = pd.read_csv(file_path, encoding="cp1252")

print("Dataset loaded successfully!")
print("Number of rows:", df.shape[0])
print("Number of columns:", df.shape[1])


print("\nFirst five records:")
print(df.head().to_string())


print("\nColumn data types:")
print(df.dtypes)

#Date text to Date Time
df["Order Date"] = pd.to_datetime(
    df["Order Date"],
    format="%m/%d/%Y"
)

print("\nOrder Date data type:")
print(df["Order Date"].dtype)

print("\nFirst five converted dates:")
print(df["Order Date"].head())

#Text to Date Time
df["Ship Date"] = pd.to_datetime(
    df["Ship Date"],
    format="%m/%d/%Y"
)

print("\nDate column data types:")
print(df[["Order Date", "Ship Date"]].dtypes)

print("\nFirst five order and shipping dates:")
print(df[["Order Date", "Ship Date"]].head())

# Calculate shipping lead time into days
df["Shipping Days"] = (
    df["Ship Date"] - df["Order Date"]
).dt.days

print("\nFirst five shipping durations:")
print(
    df[["Order Date", "Ship Date", "Shipping Days"]]
    .head()
    .to_string(index=False)
)


# shipping duration validation
negative_shipping = (df["Shipping Days"] < 0).sum()

print("\nShipping duration validation:")
print("Negative shipping durations:", negative_shipping)


# shipping lead time statistics
print("\nShipping duration statistics:")

print("Minimum days:", df["Shipping Days"].min())
print("Maximum days:", df["Shipping Days"].max())
print("Average days:", round(df["Shipping Days"].mean(), 2))


# Calculate lead time to first shipment for each order
orders = df.groupby("Order ID").agg(
    order_date=("Order Date", "min"),
    first_ship_date=("Ship Date", "min")
)

orders["Shipping Days"] = (
    orders["first_ship_date"] - orders["order_date"]
).dt.days

print("\nOrder-level shipping analysis:")
print("Distinct orders:", len(orders))
print(
    "Average days to first shipment:",
    round(orders["Shipping Days"].mean(), 2)
)

# missing values check
print("\nMissing values by column:")

missing_values = df.isna().sum()

print(missing_values)

print("\nTotal missing values:", missing_values.sum())


#postal codes with fewer than five digits
short_postal_codes = df[
    df["Postal Code"].astype(str).str.len() < 5
]

print("\nPostal code validation:")
print("Records with fewer than 5 digits:", len(short_postal_codes))

print("\nExamples:")
print(
    short_postal_codes[
        ["City", "State", "Postal Code"]
    ].head(10).to_string(index=False)
)


# Convert Postal Code to text and restore lead zeros
df["Postal Code"] = (
    df["Postal Code"]
    .astype(str)
    .str.zfill(5)
)

print("\nPostal code cleaning results:")
print("Data type:", df["Postal Code"].dtype)

print(
    "Postal codes shorter than five digits:",
    (df["Postal Code"].str.len() < 5).sum()
)

print("\nExample corrected postal codes:")
print(
    df.loc[
        df["City"].isin(["Fairfield", "Westfield", "Morristown"]),
        ["City", "State", "Postal Code"]
    ].head(10).to_string(index=False)
)


# Sales and Profit
total_sales = df["Sales"].sum()
total_profit = df["Profit"].sum()

print("\nFinancial reconciliation:")
print(f"Total Revenue: {total_sales:.2f}")
print(f"Total Profit: {total_profit:.2f}")


# data quality summary
print("\n========== DATA QUALITY SUMMARY ==========")

print("Total records:", len(df))
print("Total columns:", len(df.columns))

print("Missing values:", df.isna().sum().sum())

print("Duplicate Row IDs:", df["Row ID"].duplicated().sum())

print("Negative shipping durations:",
      (df["Shipping Days"] < 0).sum())

print("Postal codes shorter than 5 digits:",
      (df["Postal Code"].str.len() < 5).sum())

print("==========================================")



# directory for processed data
processed_dir = project_dir / "data" / "processed"
processed_dir.mkdir(parents=True, exist_ok=True)

# cleaned dataset path
output_path = processed_dir / "superstore_cleaned.csv"

# export the transformed DataFrame
df.to_csv(output_path, index=False, encoding="utf-8")

print("\nCleaned dataset exported successfully!")
print("Output:", output_path)


# validation of the exported dataset
cleaned_df = pd.read_csv(
    output_path,
    dtype={"Postal Code": str},
    encoding="utf-8"
)

print("\n========== EXPORT VALIDATION ==========")

print("Exported rows:", len(cleaned_df))
print("Exported columns:", len(cleaned_df.columns))

print(
    "Shipping Days column exists:",
    "Shipping Days" in cleaned_df.columns
)

print(
    "Postal Code data type:",
    cleaned_df["Postal Code"].dtype
)

print(
    "Postal codes shorter than five digits:",
    (cleaned_df["Postal Code"].str.len() < 5).sum()
)

print("=======================================")


# Compare financial totals before and after
print("\n========== FINANCIAL EXPORT CHECK ==========")

sales_before = df["Sales"].sum()
sales_after = cleaned_df["Sales"].sum()

profit_before = df["Profit"].sum()
profit_after = cleaned_df["Profit"].sum()

print(f"Sales before export: {sales_before:.2f}")
print(f"Sales after export:  {sales_after:.2f}")

print(f"Profit before export: {profit_before:.2f}")
print(f"Profit after export:  {profit_after:.2f}")

print("Sales totals match:",
      abs(sales_before - sales_after) < 0.000001)

print("Profit totals match:",
      abs(profit_before - profit_after) < 0.000001)
