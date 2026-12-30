
import pandas as pd
import mysql.connector
from mysql.connector import Error

# Read cleaned patient data
df = pd.read_csv("dataset/processed/patients_cleaned.csv")

# Select and rename columns to match MySQL table
df = df[[
    "Id",
    "BIRTHDATE",
    "DEATHDATE",
    "GENDER",
    "RACE",
    "ETHNICITY",
    "MARITAL",
    "CITY",
    "STATE",
    "HEALTHCARE_EXPENSES",
    "HEALTHCARE_COVERAGE"
]]

df.columns = [
    "patient_id",
    "birth_date",
    "death_date",
    "gender",
    "race",
    "ethnicity",
    "marital_status",
    "city",
    "state",
    "healthcare_expenses",
    "healthcare_coverage"
]

# Convert missing values to None for MySQL
df = df.astype(object).where(pd.notna(df), None)

connection = None
cursor = None

try:
    connection = mysql.connector.connect(
        host="localhost",
        user="root",
        password="",
        database="healthcare_analytics"
    )

    cursor = connection.cursor()

    insert_query = """
        INSERT INTO patients (
            patient_id, birth_date, death_date, gender, race,
            ethnicity, marital_status, city, state,
            healthcare_expenses, healthcare_coverage
        )
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
    """

    records = [tuple(row) for row in df.itertuples(index=False, name=None)]

    cursor.executemany(insert_query, records)
    connection.commit()

    print("Patient data imported successfully!")
    print("Total records imported:", cursor.rowcount)

except Error as e:
    if connection and connection.is_connected():
        connection.rollback()
    print("MySQL Error:", e)

finally:
    if cursor:
        cursor.close()
    if connection and connection.is_connected():
        connection.close()
        print("MySQL connection closed.")
