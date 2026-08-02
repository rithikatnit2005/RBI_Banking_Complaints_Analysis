from pathlib import Path
import pandas as pd

# Path to raw Excel files
folder = Path("../data/raw")

all_columns = set()

for file in sorted(folder.glob("*.xlsx")):
    print("=" * 70)
    print(file.name)

    df = pd.read_excel(file)

    print(df.columns.tolist())

    all_columns.update(df.columns)

print("\n" + "=" * 70)
print("ALL UNIQUE COLUMN NAMES")
print("=" * 70)

for col in sorted(all_columns):
    print(col)