"""
Merge and Clean RBI Banking Complaint Data
"""

from pathlib import Path
import pandas as pd
import re

from config import RAW_FOLDER, OUTPUT_FILE
from column_mapping import COLUMN_MAP


# =====================================================
# Normalize Column Names
# =====================================================

def normalize_column(col):

    col = str(col)

    col = col.strip()

    col = re.sub(r"\s+", " ", col)

    return col


# =====================================================
# Read Excel Files
# =====================================================

excel_files = sorted(RAW_FOLDER.glob("*.xlsx"))

print("=" * 70)
print(f"Found {len(excel_files)} Excel files")
print("=" * 70)

master = []

for file in excel_files:

    print(f"\nReading {file.name}")

    try:

        df = pd.read_excel(file)

        # ---------------------------------
        # Normalize column names
        # ---------------------------------

        df.columns = [normalize_column(c) for c in df.columns]

        # ---------------------------------
        # Rename columns
        # ---------------------------------

        df.rename(columns=COLUMN_MAP, inplace=True)

        # ---------------------------------
        # Remove duplicate column names
        # ---------------------------------

        if df.columns.duplicated().any():

            print("Duplicate columns found")

            print(df.columns[df.columns.duplicated()].tolist())

            df = df.loc[:, ~df.columns.duplicated()]

        # ---------------------------------
        # Remove blank rows
        # ---------------------------------

        df.dropna(how="all", inplace=True)

        # ---------------------------------
        # Remove duplicate rows
        # ---------------------------------

        df.drop_duplicates(inplace=True)

        # ---------------------------------
        # Reset index
        # ---------------------------------

        df.reset_index(drop=True, inplace=True)

        print(f"Rows : {len(df)}")
        print(f"Columns : {len(df.columns)}")

        master.append(df)

    except Exception as e:

        print(f"Error reading {file.name}")

        print(e)


# =====================================================
# Merge
# =====================================================

print("\n" + "=" * 70)

print(f"DataFrames Collected : {len(master)}")

if len(master) == 0:

    raise Exception("No dataframes collected")

master_df = pd.concat(master, ignore_index=True, sort=False)

print("\nMerge Completed")

print(f"Rows : {len(master_df)}")

print(f"Columns : {len(master_df.columns)}")


# =====================================================
# Save
# =====================================================

master_df.to_csv(OUTPUT_FILE, index=False)

print("\nMaster Dataset Saved")

print(OUTPUT_FILE)