import pandas as pd
import os

# Dataset folder path
DATA_PATH = "dataset/raw"

# Load CSV files
patients = pd.read_csv(os.path.join(DATA_PATH, "patients.csv"))
encounters = pd.read_csv(os.path.join(DATA_PATH, "encounters.csv"))
conditions = pd.read_csv(os.path.join(DATA_PATH, "conditions.csv"))

# Display dataset information
print("\n========== PATIENT DATA ==========")
print("Rows and Columns:", patients.shape)
print(patients.head())
print("\nPatient Columns:")
print(patients.columns.tolist())

print("\n========== ENCOUNTER DATA ==========")
print("Rows and Columns:", encounters.shape)
print(encounters.head())
print("\nEncounter Columns:")
print(encounters.columns.tolist())

print("\n========== CONDITION DATA ==========")
print("Rows and Columns:", conditions.shape)
print(conditions.head())
print("\nCondition Columns:")
print(conditions.columns.tolist())