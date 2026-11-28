import pandas as pd
import numpy as np

# Load the dataset
df = pd.read_csv('c:/Users/Vinit Kumar/Flight delay assistant/data/processed/flight_delays_cleaned.csv')

print(f"Dataset Shape: {df.shape}")
print(f"\nFirst few rows:")
print(df.head())

print("\n" + "="*50)
print("COLUMN INFORMATION")
print("="*50)
print(df.info())

print("\n" + "="*50)
print("MISSING VALUES")
print("="*50)
print(df.isnull().sum())

print("\n" + "="*50)
print("DUPLICATE RECORDS")
print("="*50)
duplicates = df.duplicated().sum()
print(f"Number of duplicate records: {duplicates}")

duplicate_flight_ids = df['FlightID'].duplicated().sum()
print(f"Number of duplicate FlightIDs: {duplicate_flight_ids}")

print("\n" + "="*50)
print("DATETIME COLUMNS")
print("="*50)
datetime_columns = ['ScheduledDeparture', 'ActualDeparture', 'ScheduledArrival', 'ActualArrival']
for col in datetime_columns:
    print(f"{col}: {df[col].dtype}")
    print(f"  Sample values: {df[col].head(3).tolist()}")
    print(f"  Range: {df[col].min()} to {df[col].max()}")
    print()

print("="*50)
print("NUMERIC COLUMNS")
print("="*50)
numeric_columns = ['FlightID', 'FlightNumber', 'DelayMinutes', 'Distance']
for col in numeric_columns:
    print(f"{col}: {df[col].dtype}")
    print(f"  Min: {df[col].min()}, Max: {df[col].max()}, Mean: {df[col].mean():.2f}")
    print()

print("="*50)
print("CATEGORICAL COLUMNS")
print("="*50)
categorical_columns = ['Airline', 'Origin', 'Destination', 'DelayReason', 'AircraftType', 'TailNumber']
for col in categorical_columns:
    print(f"{col}: {df[col].dtype}")
    print(f"  Unique values: {df[col].nunique()}")
    print(f"  Sample values: {df[col].head(5).tolist()}")
    print()

print("="*50)
print("BOOLEAN COLUMNS")
print("="*50)
boolean_columns = ['Cancelled', 'Diverted']
for col in boolean_columns:
    print(f"{col}: {df[col].dtype}")
    print(f"  Value counts: {df[col].value_counts().to_dict()}")
    print()

print("="*50)
print("UNIQUE VALUES ANALYSIS")
print("="*50)
print("UNIQUE AIRLINES:")
print(df['Airline'].unique())
print("\nUNIQUE DELAY REASONS:")
print(df['DelayReason'].unique())
print("\nUNIQUE AIRCRAFT TYPES:")
print(df['AircraftType'].unique())
print(f"\nNUMBER OF UNIQUE ORIGIN AIRPORTS: {df['Origin'].nunique()}")
print(f"NUMBER OF UNIQUE DESTINATION AIRPORTS: {df['Destination'].nunique()}")

print("\n" + "="*50)
print("DATA QUALITY CHECKS")
print("="*50)
early_departures = (df['ActualDeparture'] < df['ScheduledDeparture']).sum()
print(f"Flights departing before scheduled time: {early_departures}")

early_arrivals = (df['ActualArrival'] < df['ScheduledArrival']).sum()
print(f"Flights arriving before scheduled time: {early_arrivals}")

negative_delays = (df['DelayMinutes'] < 0).sum()
print(f"Flights with negative delay minutes: {negative_delays}")

zero_distance = (df['Distance'] == 0).sum()
print(f"Flights with zero distance: {zero_distance}")

same_airport = (df['Origin'] == df['Destination']).sum()
print(f"Flights with same origin and destination: {same_airport}")

print("\n" + "="*50)
print("DELAY DISTRIBUTION")
print("="*50)
print(df['DelayMinutes'].describe())

no_delay = (df['DelayMinutes'] <= 0).sum()
minor_delay = ((df['DelayMinutes'] > 0) & (df['DelayMinutes'] <= 15)).sum()
moderate_delay = ((df['DelayMinutes'] > 15) & (df['DelayMinutes'] <= 60)).sum()
major_delay = (df['DelayMinutes'] > 60).sum()

print(f"\nNo delay (<= 0 min): {no_delay} ({no_delay/len(df)*100:.1f}%)")
print(f"Minor delay (1-15 min): {minor_delay} ({minor_delay/len(df)*100:.1f}%)")
print(f"Moderate delay (16-60 min): {moderate_delay} ({moderate_delay/len(df)*100:.1f}%)")
print(f"Major delay (> 60 min): {major_delay} ({major_delay/len(df)*100:.1f}%)")

print("\n" + "="*50)
print("DELAYS BY REASON")
print("="*50)
delay_by_reason = df.groupby('DelayReason').agg({
    'FlightID': 'count',
    'DelayMinutes': ['mean', 'median', 'max']
}).round(2)
print(delay_by_reason)

print("\n" + "="*50)
print("FLIGHTS BY AIRLINE")
print("="*50)
flights_by_airline = df.groupby('Airline').agg({
    'FlightID': 'count',
    'DelayMinutes': 'mean',
    'Cancelled': 'sum',
    'Diverted': 'sum'
}).round(2)
flights_by_airline.columns = ['Total Flights', 'Avg Delay', 'Cancelled', 'Diverted']
print(flights_by_airline)

print("\n" + "="*50)
print("DATE RANGE ANALYSIS")
print("="*50)
df['ScheduledDeparture'] = pd.to_datetime(df['ScheduledDeparture'])
print(f"Date range: {df['ScheduledDeparture'].min()} to {df['ScheduledDeparture'].max()}")
print(f"Total days: {(df['ScheduledDeparture'].max() - df['ScheduledDeparture'].min()).days}")
print(f"Total months: {df['ScheduledDeparture'].dt.to_period('M').nunique()}")
