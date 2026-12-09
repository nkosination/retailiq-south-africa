
from pathlib import Path
from getpass import getpass

import psycopg


# 1. Define project paths
PROJECT_ROOT = Path(__file__).resolve().parents[2]

CSV_FILE = PROJECT_ROOT / "data" / "processed" / "online_retail_cleaned.csv"

EXPECTED_ROWS = 1_033_036


def main():

    # 2. Check that the cleaned CSV exists
    if not CSV_FILE.exists():
        raise FileNotFoundError(f"CSV file not found: {CSV_FILE}")

    print("Connecting to RetailIQ PostgreSQL...")

    # 3. Request the database password securely
    password = getpass("Enter your PostgreSQL password: ")

    # 4. Connect to PostgreSQL
    with psycopg.connect(
        host="localhost",
        port=5432,
        dbname="retailiq",
        user="postgres",
        password=password
    ) as conn:

        with conn.cursor() as cur:

            # 5. Check that the destination table is empty
            cur.execute("""
                SELECT COUNT(*)
                FROM staging.online_retail;
            """)

            existing_rows = cur.fetchone()[0]

            if existing_rows != 0:
                raise RuntimeError(
                    f"Table is not empty. It contains {existing_rows} records. "
                    "Loading stopped to prevent duplicate data."
                )

            print("Database connection successful.")
            print("Starting CSV data transfer...")

            # 6. Define the COPY command
            copy_sql = """
                COPY staging.online_retail (
                    invoice,
                    stock_code,
                    description,
                    quantity,
                    invoice_date,
                    price,
                    customer_id,
                    country,
                    is_cancellation,
                    is_adjustment,
                    is_return,
                    is_zero_price,
                    is_negative_price,
                    line_revenue
                )
                FROM STDIN
                WITH (FORMAT CSV, HEADER TRUE, NULL '');
            """

            # 7. Stream the CSV into PostgreSQL
            with CSV_FILE.open(
                "r",
                encoding="utf-8",
                newline=""
            ) as csv_file:

                with cur.copy(copy_sql) as copy:
                    while True:
                        chunk = csv_file.read(1024 * 1024)

                        if not chunk:
                            break

                        copy.write(chunk)

            print("CSV transfer completed.")

            # 8. Verify the number of records loaded
            cur.execute("""
                SELECT COUNT(*)
                FROM staging.online_retail;
            """)

            loaded_rows = cur.fetchone()[0]

            print(f"Records loaded: {loaded_rows:,}")

            if loaded_rows != EXPECTED_ROWS:
                raise RuntimeError(
                    f"Expected {EXPECTED_ROWS:,} records, "
                    f"but loaded {loaded_rows:,}."
                )

            print("Validation successful!")
            print("RETAILIQ DATA LOAD COMPLETED SUCCESSFULLY.")


if __name__ == "__main__":
    main()
