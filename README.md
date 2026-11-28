# Flight Delay Intelligence System

An analytics project that uses SQL (SQLite) and Python (pandas, matplotlib) to explore flight delay patterns by airline, airport, route, aircraft type, time of day and delay reason.

## Problem

Flight delays cost airlines and passengers time and money. This project asks a set of business questions about a flight operations dataset:

- How many flights are delayed, early, or on time?
- Do delays differ by airline, origin/destination airport, route, or aircraft type?
- Which delay reasons account for the most delay minutes?
- Does delay vary by time of day or flight distance?

The questions are listed in `docs/Business_Question_Mapping_v2.md`. Each question maps to a query in `sql/` and a CSV in `results/`.

## Dataset

- **File:** `flight_delays.csv`, about 1.75M rows and 16 columns (`FlightID`, `Airline`, `FlightNumber`, `Origin`, `Destination`, `ScheduledDeparture`, `ActualDeparture`, `ScheduledArrival`, `ActualArrival`, `DelayMinutes`, `DelayReason`, `Cancelled`, `Diverted`, `AircraftType`, `TailNumber`, `Distance`).
- **Source:** the repository does not record where the dataset came from. The project's own data-quality review (`docs/Data_Cleaning_Plan.md`) concludes that the data **looks synthetic**. Category counts are almost perfectly even, and the `Cancelled` and `Diverted` flags are each about 50% True.
- **Coverage:** a single day of scheduled departures (2024-09-01). It covers 4 airlines (American Airlines, Delta, Southwest, United), 5 origin airports (ATL, DFW, JFK, LAX, ORD), 5 destination airports (BOS, JFK, MIA, SEA, SFO) and 3 aircraft types (Airbus A320, Boeing 737, Boeing 777).
- **Not in the repo:** the raw CSV, the cleaned CSV and the SQLite database are each over 250 MB, so `.gitignore` excludes them. To run the project, put the raw file at `data/raw/flight_delays.csv`.

## Approach

1. **Data quality assessment** (`docs/Data_Quality_Report.md`): no duplicate rows or duplicate FlightIDs. `DelayReason` was the only column with missing values (468,873 rows, 26.83%), and it was missing only where `DelayMinutes <= 0`.
2. **Cleaning** (`docs/Data_Cleaning_Plan.md`, `docs/Cleaning_Validation.md`):
   - converted the four datetime columns to datetime;
   - filled the missing `DelayReason` values with `"No Delay"`;
   - kept negative `DelayMinutes`, which are early arrivals;
   - left `Cancelled` and `Diverted` unchanged but treated them as unreliable.
   No rows were removed (1,747,627 before and after). The cleaning script is not in the repo. Only its validation report is.
3. **Database:** `database/create_database.py` loads `data/processed/flight_delays_cleaned.csv` into SQLite (`database/flight_delays.db`), table `flight_delays_cleaned`. The schema is in `sql/schema.sql`.
4. **SQL analysis:** the modules in `sql/` (executive KPIs, airline, airport, route, time, aircraft, delay intelligence) produce the CSVs in `results/`.
5. **Notebook analysis** (`notebooks/`): data loading, EDA, univariate, bivariate, time-of-day and correlation analysis, plus an executive summary.
6. **Power BI dashboard planning:** `notebooks/03_PowerBI_Data_Preparation.ipynb`, `notebooks/analyze_powerbi_data.py` and the `docs/PowerBI_*.md` guides. No `.pbix` file is in the repo.

**Status definitions** used in the analysis: Early = `DelayMinutes < 0`, On Time = `DelayMinutes = 0`, Delayed = `DelayMinutes > 0`.

## Key Findings

The figures below come from `results/` and the saved notebook outputs.

| Metric | Value |
|---|---|
| Total flights | 1,747,627 |
| Delayed | 1,278,754 (73.17%) |
| Early | 426,149 (24.38%) |
| On time | 42,724 (2.44%) |
| Average `DelayMinutes`, all flights | 10.0 |
| Average delay, delayed flights only | 15.5 min (range 1–30) |
| Total delay minutes | 19,818,694 |
| Distance | avg 1,549.94 mi (range 100–3,000) |

- **Delay reasons are split almost evenly.** Air Traffic Control is 33.35% of delayed flights, Maintenance 33.33% and Weather 33.32%. Each averages about 15.5 minutes.
- **Airlines, airports, aircraft types and routes barely differ.** Each airline has about 25% of flights, and each origin airport about 20%. Delayed flights average 15.4–15.6 minutes in every group. On-time rates range from 2.35% to 2.59%, and early-arrival rates from 23.97% to 24.70%.
- **Distance and delay are not related.** The Pearson correlation between `Distance` and `DelayMinutes` is 0.0004 (`06_Advanced_Analysis.ipynb`).
- **Flights are spread evenly across the day.** Every scheduled departure hour has roughly 72,300–73,200 flights (`05_Time_Analysis.ipynb`).
- **Delay severity is split into equal thirds.** Minor, Moderate and Severe delays are each about 33.3% (`results/delay_intelligence/DI004_Delay_Severity.csv`).

**Interpretation:** the dataset shows almost no variation between groups. This matches the project's own conclusion that the data is probably synthetic. The findings describe this dataset, not real airline performance.

### Known limitations

- The dataset covers only one day, so trend, day-of-week and seasonal analysis is not possible.
- The `Cancelled` and `Diverted` flags are not realistic (about 50% each), so questions that depend on them were dropped (`docs/Business_Question_Mapping_v2.md`).
- The CSVs in `results/time_analysis/` put every flight in departure hour 20. That conflicts with the notebook, which shows flights spread across hours 0–23. The SQL hour extraction against the SQLite database probably needs fixing.
- Some markdown cells in the notebooks contain general commentary that the printed outputs do not support. For example, `05_Time_Analysis.ipynb` describes morning and evening peaks, but its own output shows flat hourly volume. The numbers above come from the printed outputs only.

## How to Run

```bash
# 1. Clone and enter the repo
git clone https://github.com/Vintkumar56/flight-delay-intelligence.git
cd flight-delay-intelligence

# 2. Create a virtual environment and install dependencies
python -m venv .venv
# Windows: .venv\Scripts\activate    macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt

# 3. Add the data
#    Place the raw file at data/raw/flight_delays.csv, then produce
#    data/processed/flight_delays_cleaned.csv by applying the steps in
#    docs/Data_Cleaning_Plan.md (the cleaning script is not in the repo).

# 4. Build the SQLite database (run from the repo root)
python database/create_database.py

# 5. Run SQL modules with any SQLite client, e.g.
sqlite3 database/flight_delays.db < sql/executive_kpis.sql

# 6. Open the notebooks (they read ../data/processed/flight_delays_cleaned.csv)
jupyter notebook notebooks/
```

`notebooks/analyze_powerbi_data.py` uses a hardcoded absolute Windows path to the cleaned CSV. Change that path before you run it on another machine.

## Project Structure

```
├── data/            # README only; raw/processed CSVs are git-ignored
├── database/        # create_database.py (the .db file is git-ignored)
├── sql/             # schema + analysis query modules
├── results/         # CSV outputs of the SQL modules, by module
├── notebooks/       # Jupyter notebooks 01–07 + Power BI data check script
├── docs/            # data quality, cleaning, question mapping, Power BI guides
├── reports/         # executive KPI results write-up
├── dashboard/       # dashboard notes
└── requirements.txt
```

## Tech Stack

- **Python:** pandas, NumPy, matplotlib (`plotly` and `openpyxl` are listed in `requirements.txt`, but the notebooks do not import them)
- **SQL:** SQLite through Python's `sqlite3`
- **Jupyter Notebook**
- **Power BI** (dashboard design and data-preparation docs only)
