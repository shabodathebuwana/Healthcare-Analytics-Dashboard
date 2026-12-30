
import pandas as pd
import os

DATA_PATH = "dataset/raw"

files = {
    "Patients": "patients.csv",
    "Encounters": "encounters.csv",
    "Conditions": "conditions.csv"
}

for name, filename in files.items():

    df = pd.read_csv(os.path.join(DATA_PATH, filename))

    print("\n" + "=" * 50)
    print(f"{name.upper()} DATA QUALITY REPORT")
    print("=" * 50)

    print("Total Records:", len(df))
    print("Total Columns:", len(df.columns))

    print("\nMissing Values:")
    print(df.isnull().sum())

    print("\nDuplicate Rows:", df.duplicated().sum())

    print("\nData Types:")
    print(df.dtypes)

    print("\nUnique Records:")
    if "Id" in df.columns:
        print("Unique IDs:", df["Id"].nunique())

    elif "PATIENT" in df.columns:
        print("Unique Patients:", df["PATIENT"].nunique())
