
"""
RetailNova Sales Analytics
Data Cleaning Pipeline

Purpose:
Load raw sales data, apply cleaning transformations,
and export a validated dataset.
"""

from pathlib import Path
import pandas as pd


def main():
    print("RetailNova Data Cleaning Pipeline")

    # Locate the project directory
    project_dir = Path(__file__).resolve().parent.parent

    # Define the raw dataset path
    raw_file = project_dir / "data" / "raw" / "Sample - Superstore.csv"

    # Load the original dataset
    df = pd.read_csv(raw_file, encoding="cp1252")


    # Convert date columns to datetime
    df["Order Date"] = pd.to_datetime(
        df["Order Date"], format="%m/%d/%Y"
    )

    df["Ship Date"] = pd.to_datetime(
        df["Ship Date"], format="%m/%d/%Y"
    )

    # Verify date column types
    print("\nDate column types:")
    print(df[["Order Date", "Ship Date"]].dtypes)


    # Verify loaded data
    print("Raw dataset loaded successfully!")
    print("Rows:", len(df))
    print("Columns:", len(df.columns))


    # Calculate shipping duration in calendar days
    df["Shipping Days"] = (
        df["Ship Date"] - df["Order Date"]
    ).dt.days

    # Validate shipping durations
    print("\nShipping Days validation:")
    print("Minimum:", df["Shipping Days"].min())
    print("Maximum:", df["Shipping Days"].max())
    print("Average:", round(df["Shipping Days"].mean(), 2))
    print("Negative durations:", (df["Shipping Days"] < 0).sum())


    # Verify the transformed dataset
    print("\nTransformed dataset:")
    print("Rows:", len(df))
    print("Columns:", len(df.columns))
    print("Shipping Days column exists:", "Shipping Days" in df.columns)


    # Standardize US postal codes as five-character strings
    df["Postal Code"] = (
        df["Postal Code"]
        .astype(str)
        .str.zfill(5)
    )

    # Validate postal code formatting
    print("\nPostal Code validation:")
    print("Data type:", df["Postal Code"].dtype)
    print("Postal codes shorter than 5 characters:",
          (df["Postal Code"].str.len() < 5).sum())
    print("Postal codes longer than 5 characters:",
          (df["Postal Code"].str.len() > 5).sum())
    print("Sample postal codes:")
    print(df["Postal Code"].head(5).tolist())


    # Check for missing values across all columns
    missing_by_column = df.isna().sum()
    total_missing = missing_by_column.sum()

    print("\nMissing Values Validation:")
    print("Total missing values:", total_missing)
    print("Columns containing missing values:")
    print(missing_by_column[missing_by_column > 0])


    # Check that every sales record has a unique Row ID
    duplicate_row_ids = df["Row ID"].duplicated().sum()
    unique_row_ids = df["Row ID"].nunique()

    print("\nRow ID Uniqueness Validation:")
    print("Total rows:", len(df))
    print("Unique Row IDs:", unique_row_ids)
    print("Duplicate Row IDs:", duplicate_row_ids)

    # Validate financial columns
    print("\nFinancial Data Validation:")

    for column in ["Sales", "Profit", "Discount"]:
        print(f"{column} data type:", df[column].dtype)

    print("Sales <= 0:", (df["Sales"] <= 0).sum())
    print("Negative Profit records:", (df["Profit"] < 0).sum())
    print("Discounts outside 0-1:",
          ((df["Discount"] < 0) | (df["Discount"] > 1)).sum())

    print("Minimum Discount:", df["Discount"].min())
    print("Maximum Discount:", df["Discount"].max())


    # Create the processed data directory
    processed_dir = project_dir / "data" / "processed"
    processed_dir.mkdir(parents=True, exist_ok=True)

    # Export the cleaned dataset
    output_path = processed_dir / "superstore_cleaned.csv"

    df.to_csv(
        output_path,
        index=False,
        encoding="utf-8"
    )

    print("\nCleaned Dataset Export:")
    print("File:", output_path)
    print("Export successful:", output_path.is_file())
    print("Exported rows:", len(df))
    print("Exported columns:", len(df.columns))


    # Reload the exported CSV for independent verification
    exported_df = pd.read_csv(
        output_path,
        encoding="utf-8",
        dtype={"Postal Code": str}
    )

    print("\nExported CSV Verification:")
    print("Reloaded rows:", len(exported_df))
    print("Reloaded columns:", len(exported_df.columns))
    print("Shipping Days exists:",
          "Shipping Days" in exported_df.columns)
    print("Postal codes shorter than 5:",
          (exported_df["Postal Code"].str.len() < 5).sum())
    print("Missing values:", exported_df.isna().sum().sum())


    # Reconcile financial totals before and after export
    original_sales = df["Sales"].sum()
    exported_sales = exported_df["Sales"].sum()

    original_profit = df["Profit"].sum()
    exported_profit = exported_df["Profit"].sum()

    print("\nFinancial Reconciliation:")
    print("Sales before export:", round(original_sales, 2))
    print("Sales after export:", round(exported_sales, 2))
    print("Profit before export:", round(original_profit, 2))
    print("Profit after export:", round(exported_profit, 2))

    print("Sales totals match:",
          abs(original_sales - exported_sales) < 1e-6)
    print("Profit totals match:",
          abs(original_profit - exported_profit) < 1e-6)





if __name__ == "__main__":
    main()
