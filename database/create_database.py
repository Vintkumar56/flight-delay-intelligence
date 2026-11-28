import sqlite3
import pandas as pd
import os

# Paths
csv_path = 'data/processed/flight_delays_cleaned.csv'
db_path = 'database/flight_delays.db'

# Create database directory if it doesn't exist
os.makedirs(os.path.dirname(db_path), exist_ok=True)

# Read CSV to get schema
print("Reading CSV file to determine schema...")
df = pd.read_csv(csv_path, nrows=1000)
print(f"Columns found: {df.columns.tolist()}")
print(f"Data types:\n{df.dtypes}")

# Create SQLite database and table
print(f"\nCreating database at {db_path}...")
conn = sqlite3.connect(db_path)
cursor = conn.cursor()

# Create table with appropriate schema
create_table_sql = """
CREATE TABLE flight_delays_cleaned (
    FlightID INTEGER,
    Airline TEXT,
    FlightNumber INTEGER,
    Origin TEXT,
    Destination TEXT,
    ScheduledDeparture TEXT,
    ActualDeparture TEXT,
    ScheduledArrival TEXT,
    ActualArrival TEXT,
    DelayMinutes INTEGER,
    DelayReason TEXT,
    Cancelled INTEGER,
    Diverted INTEGER,
    AircraftType TEXT,
    TailNumber TEXT,
    Distance INTEGER
);
"""

print("Creating table flight_delays_cleaned...")
cursor.execute(create_table_sql)

# Import data from CSV
print(f"\nImporting data from {csv_path}...")
# Read CSV in chunks and insert
chunk_size = 10000
total_rows = 0

for chunk in pd.read_csv(csv_path, chunksize=chunk_size):
    # Convert boolean columns to integer for SQLite
    chunk['Cancelled'] = chunk['Cancelled'].astype(int)
    chunk['Diverted'] = chunk['Diverted'].astype(int)
    
    # Insert chunk
    chunk.to_sql('flight_delays_cleaned', conn, if_exists='append', index=False)
    total_rows += len(chunk)
    print(f"Imported {total_rows} rows...")

conn.commit()
print(f"\nTotal rows imported: {total_rows}")

# Verify import
print("\n" + "="*50)
print("VERIFICATION")
print("="*50)

# Total number of rows
cursor.execute("SELECT COUNT(*) FROM flight_delays_cleaned")
row_count = cursor.fetchone()[0]
print(f"Total rows: {row_count}")

# Total number of columns
cursor.execute("PRAGMA table_info(flight_delays_cleaned)")
columns = cursor.fetchall()
print(f"Total columns: {len(columns)}")

# First 10 rows
print("\nFirst 10 rows:")
cursor.execute("SELECT * FROM flight_delays_cleaned LIMIT 10")
rows = cursor.fetchall()
for i, row in enumerate(rows, 1):
    print(f"Row {i}: {row}")

conn.close()
print("\nDatabase creation complete!")
