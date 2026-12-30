
import pandas as pd
import os

RAW_PATH = "dataset/raw"
PROCESSED_PATH = "dataset/processed"

os.makedirs(PROCESSED_PATH, exist_ok=True)

# Load datasets
patients = pd.read_csv(f"{RAW_PATH}/patients.csv")
encounters = pd.read_csv(f"{RAW_PATH}/encounters.csv")
conditions = pd.read_csv(f"{RAW_PATH}/conditions.csv")

# Remove duplicate records
patients = patients.drop_duplicates(subset=["Id"])
encounters = encounters.drop_duplicates(subset=["Id"])
conditions = conditions.drop_duplicates()

# Convert date columns
patients["BIRTHDATE"] = pd.to_datetime(
    patients["BIRTHDATE"], errors="coerce"
)
patients["DEATHDATE"] = pd.to_datetime(
    patients["DEATHDATE"], errors="coerce"
)

encounters["START"] = pd.to_datetime(
    encounters["START"], errors="coerce"
)
encounters["STOP"] = pd.to_datetime(
    encounters["STOP"], errors="coerce"
)

conditions["START"] = pd.to_datetime(
    conditions["START"], errors="coerce"
)
conditions["STOP"] = pd.to_datetime(
    conditions["STOP"], errors="coerce"
)

# Handle missing categorical values
patients["MARITAL"] = patients["MARITAL"].fillna("Unknown")

# Save cleaned datasets
patients.to_csv(
    f"{PROCESSED_PATH}/patients_cleaned.csv", index=False
)

encounters.to_csv(
    f"{PROCESSED_PATH}/encounters_cleaned.csv", index=False
)

conditions.to_csv(
    f"{PROCESSED_PATH}/conditions_cleaned.csv", index=False
)

print("DATA CLEANING COMPLETED")
print("Patients:", patients.shape)
print("Encounters:", encounters.shape)
print("Conditions:", conditions.shape)
print("\nCleaned files saved successfully!")
