
import pandas as pd
import mysql.connector
from mysql.connector import Error

# 1. Read cleaned conditions data
df = pd.read_csv("dataset/processed/conditions_cleaned.csv")

# 2. Convert date columns
for column in ["START", "STOP"]:
    df[column] = pd.to_datetime(df[column], errors="coerce")

# 3. Convert condition codes safely
def format_code(value):
    if pd.isna(value):
        return None
    if isinstance(value, float) and value.is_integer():
        return str(int(value))
    return str(value)

df["CODE"] = df["CODE"].apply(format_code)

# 4. Select and rename columns
df = df[[
    "PATIENT",
    "ENCOUNTER",
    "START",
    "STOP",
    "CODE",
    "DESCRIPTION"
]]

df.columns = [
    "patient_id",
    "encounter_id",
    "start_date",
    "stop_date",
    "condition_code",
    "description"
]

# 5. Prepare records for MySQL
records = []

for row in df.itertuples(index=False, name=None):
    values = []

    for value in row:
        if pd.isna(value):
            values.append(None)
        elif isinstance(value, pd.Timestamp):
            values.append(value.date())
        else:
            values.append(value)

    records.append(tuple(values))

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

    # Prevent duplicate imports
    cursor.execute("SELECT COUNT(*) FROM conditions")
    existing_count = cursor.fetchone()[0]

    if existing_count > 0:
        print("Import stopped: conditions table already contains records.")
        print("Existing records:", existing_count)

    else:
        insert_query = """
            INSERT INTO conditions (
                patient_id,
                encounter_id,
                start_date,
                stop_date,
                condition_code,
                description
            )
            VALUES (%s, %s, %s, %s, %s, %s)
        """

        batch_size = 1000

        for start in range(0, len(records), batch_size):
            batch = records[start:start + batch_size]
            cursor.executemany(insert_query, batch)

        connection.commit()

        print("Condition data imported successfully!")
        print("Total records imported:", len(records))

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
