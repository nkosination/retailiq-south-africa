import pandas as pd
from pathlib import Path

PROJECT_DIR = Path(__file__).resolve().parents[2]

file_path = PROJECT_DIR / "data" / "processed" / "online_retail_cleaned.csv"

print("Checking file:", file_path)
print("File exists:", file_path.exists())

df = pd.read_csv(file_path)

print("\nDataset loaded successfully!")
print("Shape:", df.shape)

print("\nColumns:")
print(df.columns.tolist())

print("\nFirst 5 records:")
print(df.head())

print("\nMissing values:")
print(df.isna().sum())