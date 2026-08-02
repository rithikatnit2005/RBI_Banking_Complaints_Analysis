from pathlib import Path

# Project folders
RAW_FOLDER = Path("../data/raw")
FINAL_FOLDER = Path("../data/final")

FINAL_FOLDER.mkdir(parents=True, exist_ok=True)

OUTPUT_FILE = FINAL_FOLDER / "master_dataset.csv"