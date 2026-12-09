
import logging
from pathlib import Path

import pandas as pd
import numpy as np


# --------------------------------------------------
# 1. PROJECT PATHS AND LOGGING
# --------------------------------------------------

PROJECT_DIR = Path(__file__).resolve().parents[2]

INPUT_FILE = PROJECT_DIR / "data" / "raw" / "online_retail_II.xlsx"
OUTPUT_DIR = PROJECT_DIR / "data" / "processed"
OUTPUT_FILE = OUTPUT_DIR / "online_retail_cleaned.csv"
LOG_DIR = PROJECT_DIR / "logs"

OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
LOG_DIR.mkdir(parents=True, exist_ok=True)

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s | %(levelname)s | %(message)s",
    handlers=[
        logging.FileHandler(LOG_DIR / "etl.log", encoding="utf-8"),
        logging.StreamHandler()
    ],
    force=True
)

logger = logging.getLogger(__name__)


# --------------------------------------------------
# 2. EXTRACT
# --------------------------------------------------

def extract_data():
    """Read and combine both worksheets from the source workbook."""

    logger.info("Starting data extraction.")

    if not INPUT_FILE.exists():
        raise FileNotFoundError(f"Dataset not found: {INPUT_FILE}")

    sheet_1 = pd.read_excel(
        INPUT_FILE,
        sheet_name="Year 2009-2010"
    )

    sheet_2 = pd.read_excel(
        INPUT_FILE,
        sheet_name="Year 2010-2011"
    )

    df = pd.concat(
        [sheet_1, sheet_2],
        ignore_index=True
    )

    logger.info("Extracted %s records.", len(df))

    return df


# --------------------------------------------------
# 3. TRANSFORM
# --------------------------------------------------

def transform_data(df):
    """Standardise, clean and prepare transaction records."""

    logger.info("Starting data transformation.")

    # Standardise column names
    df = df.rename(columns={
        "Invoice": "invoice",
        "StockCode": "stock_code",
        "Description": "description",
        "Quantity": "quantity",
        "InvoiceDate": "invoice_date",
        "Price": "price",
        "Customer ID": "customer_id",
        "Country": "country"
    })

    # Standardise data types
    df["invoice"] = df["invoice"].astype("string")
    df["stock_code"] = df["stock_code"].astype("string")
    df["description"] = df["description"].astype("string")
    df["country"] = df["country"].astype("string")

    df["customer_id"] = pd.to_numeric(
        df["customer_id"], errors="coerce"
    ).astype("Int64")

    df["quantity"] = pd.to_numeric(
        df["quantity"], errors="raise"
    ).astype("int64")

    df["price"] = pd.to_numeric(
        df["price"], errors="raise"
    )

    df["invoice_date"] = pd.to_datetime(
        df["invoice_date"], errors="coerce"
    )

    # Identify transaction categories
    df["is_cancellation"] = df["invoice"].str.startswith(
        "C", na=False
    )

    df["is_adjustment"] = df["invoice"].str.startswith(
        "A", na=False
    )

    # Remove exact duplicate records
    duplicate_count = df.duplicated().sum()
    df = df.drop_duplicates().copy()

    logger.info("Removed %s exact duplicate records.", duplicate_count)

    # Handle missing descriptions
    df["description"] = df["description"].fillna(
        "Unknown product"
    )

    # Add data quality flags
    df["is_return"] = df["quantity"] < 0
    df["is_zero_price"] = df["price"] == 0
    df["is_negative_price"] = df["price"] < 0

    # Calculate transaction-line revenue
    df["line_revenue"] = df["quantity"] * df["price"]

    logger.info("Transformation completed: %s records remain.", len(df))

    return df


# --------------------------------------------------
# 4. VALIDATE
# --------------------------------------------------

def validate_data(df):
    """Check the cleaned dataset before saving."""

    logger.info("Starting data validation.")

    assert not df.duplicated().any(), "Duplicate records found."
    assert df["description"].notna().all(), "Missing descriptions found."
    assert df["invoice_date"].notna().all(), "Invalid invoice dates found."
    assert df["quantity"].notna().all(), "Missing quantities found."
    assert df["price"].notna().all(), "Missing prices found."

    logger.info("All validation checks passed.")


# --------------------------------------------------
# 5. LOAD
# --------------------------------------------------

def load_data(df):
    """Save the cleaned dataset as a CSV file."""

    logger.info("Saving cleaned dataset.")

    df.to_csv(
        OUTPUT_FILE,
        index=False,
        encoding="utf-8"
    )

    logger.info("Saved cleaned data to %s", OUTPUT_FILE)
    logger.info("Output size: %.2f MB", OUTPUT_FILE.stat().st_size / (1024 ** 2))


# --------------------------------------------------
# 6. RUN PIPELINE
# --------------------------------------------------

def main():
    logger.info("========== RETAILIQ ETL STARTED ==========")

    df = extract_data()
    cleaned_df = transform_data(df)

    validate_data(cleaned_df)
    load_data(cleaned_df)

    logger.info("Final dataset shape: %s", cleaned_df.shape)
    logger.info("========== RETAILIQ ETL COMPLETED ==========")


if __name__ == "__main__":
    main()
