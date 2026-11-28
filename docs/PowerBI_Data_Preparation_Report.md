# Power BI Data Preparation Report
## Flight Delay Intelligence System

---

## 1. Dataset Suitability for Power BI

### ✅ **VERDICT: SUITABLE WITH MINOR ADJUSTMENTS**

The dataset is well-structured for Power BI with the following characteristics:

**Strengths:**
- **Clean data**: No missing values across all 16 columns
- **No duplicates**: Unique FlightID for each record
- **Appropriate data types**: Numeric, categorical, and boolean columns are properly formatted
- **Reasonable size**: 1.75M rows (190 MB) - manageable for Power BI Desktop
- **Rich categorical dimensions**: Airlines, airports, delay reasons, aircraft types

**Areas Requiring Attention:**
- **Datetime columns**: Currently stored as text (object) - Power BI will auto-detect but should verify
- **Single day data**: All records from 2024-09-01 only - limits time-based analysis
- **High cardinality**: 90,000 unique TailNumbers - consider if this level of granularity is needed
- **Data quality**: 69,415 flights with same origin/destination (4%) - may need investigation

---

## 2. Data Type Analysis

### **Datetime Columns** (Require Power BI Date/Time type)
| Column | Current Type | Power BI Type | Notes |
|--------|-------------|---------------|-------|
| ScheduledDeparture | object (text) | Date/Time | Format: YYYY-MM-DD HH:MM:SS |
| ActualDeparture | object (text) | Date/Time | Format: YYYY-MM-DD HH:MM:SS |
| ScheduledArrival | object (text) | Date/Time | Format: YYYY-MM-DD HH:MM:SS |
| ActualArrival | object (text) | Date/Time | Format: YYYY-MM-DD HH:MM:SS |

### **Numeric Columns** (Suitable as-is)
| Column | Current Type | Power BI Type | Notes |
|--------|-------------|---------------|-------|
| FlightID | int64 | Whole Number | Primary key, not for analysis |
| FlightNumber | int64 | Whole Number | Categorical, treat as text |
| DelayMinutes | int64 | Decimal Number | Key measure, can be negative |
| Distance | int64 | Decimal Number | Flight distance in miles |

### **Categorical Columns** (Suitable as Text)
| Column | Unique Values | Power BI Type | Notes |
|--------|---------------|---------------|-------|
| Airline | 4 | Text | Dimension: United, Delta, Southwest, American Airlines |
| Origin | 5 | Text | Dimension: Airport codes |
| Destination | 5 | Text | Dimension: Airport codes |
| DelayReason | 4 | Text | Dimension: Weather, ATC, No Delay, Maintenance |
| AircraftType | 3 | Text | Dimension: Boeing 737, Airbus A320, Boeing 777 |
| TailNumber | 90,000 | Text | High cardinality - consider if needed |

### **Boolean Columns** (Suitable as True/False)
| Column | Power BI Type | Notes |
|--------|---------------|-------|
| Cancelled | True/False | ~50% True, ~50% False |
| Diverted | True/False | ~50% True, ~50% False |

---

## 3. Calculated Columns to Create in Power BI

**DO NOT modify the source CSV. Create these in Power BI using DAX:**

### **Time-Based Calculated Columns**
```dax
// Departure Date (for date hierarchy)
DepartureDate = DATEVALUE('Flights'[ScheduledDeparture])

// Departure Hour (for time-of-day analysis)
DepartureHour = HOUR('Flights'[ScheduledDeparture])

// Departure Time Period (Morning/Afternoon/Evening/Night)
DepartureTimePeriod = 
SWITCH(
    TRUE(),
    'Flights'[DepartureHour] >= 6 && 'Flights'[DepartureHour] < 12, "Morning",
    'Flights'[DepartureHour] >= 12 && 'Flights'[DepartureHour] < 18, "Afternoon",
    'Flights'[DepartureHour] >= 18 && 'Flights'[DepartureHour] < 22, "Evening",
    "Night"
)

// Flight Duration in minutes
FlightDuration = 
DATEDIFF(
    'Flights'[ScheduledDeparture], 
    'Flights'[ScheduledArrival], 
    MINUTE
)
```

### **Delay Classification**
```dax
// Delay Category (for grouping)
DelayCategory = 
SWITCH(
    TRUE(),
    'Flights'[DelayMinutes] <= 0, "No Delay",
    'Flights'[DelayMinutes] <= 15, "Minor (1-15 min)",
    'Flights'[DelayMinutes] <= 60, "Moderate (16-60 min)",
    "Major (>60 min)"
)

// Is Delayed (boolean for easy filtering)
IsDelayed = 'Flights'[DelayMinutes] > 0
```

### **Route Information**
```dax
// Route (Origin -> Destination)
Route = 'Flights'[Origin] & " → " & 'Flights'[Destination]

// Is Same Airport (data quality flag)
IsSameAirport = 'Flights'[Origin] = 'Flights'[Destination]
```

### **Operational Status**
```dax
// Operational Status (combines cancelled/diverted)
OperationalStatus = 
SWITCH(
    TRUE(),
    'Flights'[Cancelled] = TRUE(), "Cancelled",
    'Flights'[Diverted] = TRUE(), "Diverted",
    'Flights'[DelayMinutes] > 15, "Delayed",
    'Flights'[DelayMinutes] > 0, "Slightly Delayed",
    "On Time"
)
```

---

## 4. Recommended DAX Measures

### **Core Performance Measures**
```dax
// Total Flights
Total Flights = COUNTROWS('Flights')

// Total Delay Minutes
Total Delay Minutes = SUM('Flights'[DelayMinutes])

// Average Delay Minutes
Avg Delay Minutes = AVERAGE('Flights'[DelayMinutes])

// Median Delay Minutes
Median Delay Minutes = MEDIAN('Flights'[DelayMinutes])

// On-Time Performance (%)
On-Time Rate = 
DIVIDE(
    COUNTROWS(FILTER('Flights', 'Flights'[DelayMinutes] <= 15)),
    [Total Flights]
)

// Cancellation Rate (%)
Cancellation Rate = 
DIVIDE(
    COUNTROWS(FILTER('Flights', 'Flights'[Cancelled] = TRUE())),
    [Total Flights]
)

// Diversion Rate (%)
Diversion Rate = 
DIVIDE(
    COUNTROWS(FILTER('Flights', 'Flights'[Diverted] = TRUE())),
    [Total Flights]
)
```

### **Delay Analysis Measures**
```dax
// Total Delayed Flights
Total Delayed Flights = 
COUNTROWS(FILTER('Flights', 'Flights'[DelayMinutes] > 0))

// Delay Rate (%)
Delay Rate = 
DIVIDE([Total Delayed Flights], [Total Flights])

// Major Delay Rate (>15 min)
Major Delay Rate = 
DIVIDE(
    COUNTROWS(FILTER('Flights', 'Flights'[DelayMinutes] > 15)),
    [Total Flights]
)

// Average Delay by Reason (requires context)
Avg Delay by Reason = 
AVERAGEX(
    VALUES('Flights'[DelayReason]),
    CALCULATE(AVERAGE('Flights'[DelayMinutes]))
)
```

### **Airline Performance Measures**
```dax
// Airline Rank by On-Time Performance
Airline On-Time Rank = 
RANKX(
    ALL('Flights'[Airline]),
    [On-Time Rate],
    ,
    DESC
)

// Airline Market Share (%)
Airline Market Share = 
DIVIDE(
    [Total Flights],
    CALCULATE([Total Flights], ALL('Flights'[Airline]))
)
```

### **Route Analysis Measures**
```dax
// Busiest Routes (by flight count)
Busiest Routes = 
TOPN(
    10,
    VALUES('Flights'[Route]),
    [Total Flights],
    DESC
)

// Average Distance
Avg Distance = AVERAGE('Flights'[Distance])
```

---

## 5. Recommended Star Schema

### **Current Structure: Single Flat Table**
The dataset is currently a single denormalized table. For a professional Power BI model, I recommend converting to a star schema:

### **Proposed Star Schema**

```
                    ┌─────────────────┐
                    │   Date Table    │
                    │  (Calendar)     │
                    └────────┬────────┘
                             │
                             │
┌─────────────────┐         │         ┌─────────────────┐
│  Airline Dim    │         │         │  Airport Dim    │
│  - AirlineKey   │         │         │  - AirportKey   │
│  - AirlineName  │         │         │  - AirportCode  │
│  - AirlineCode  │         │         │  - AirportName  │
│  - Region       │         │         │  - City         │
│  - HubAirport   │         │         │  - State        │
└────────┬────────┘         │         └────────┬────────┘
         │                  │                  │
         │                  │                  │
         └──────────────────┼──────────────────┘
                            │
                            │
                   ┌────────▼────────┐
                   │  Flights Fact   │
                   │  - FlightKey    │
                   │  - AirlineKey   │
                   │  - OriginKey    │
                   │  - DestKey      │
                   │  - DateKey      │
                   │  - FlightNumber │
                   │  - ScheduledDep │
                   │  - ActualDep    │
                   │  - ScheduledArr │
                   │  - ActualArr    │
                   │  - DelayMinutes │
                   │  - Distance     │
                   │  - Cancelled    │
                   │  - Diverted     │
                   └────────┬────────┘
                            │
                            │
         ┌──────────────────┼──────────────────┐
         │                  │                  │
┌────────▼────────┐ ┌──────▼───────┐ ┌────────▼────────┐
│ DelayReason Dim │ │Aircraft Dim  │ │ TimePeriod Dim  │
│ - ReasonKey     │ │- AircraftKey │ │ - PeriodKey     │
│ - ReasonName    │ │- AircraftType│ │ - PeriodName    │
│ - Category      │ │- Manufacturer │ │ - Hour          │
│ - Severity      │ │- Capacity     │ │ - IsPeakHour    │
└─────────────────┘ └──────────────┘ └─────────────────┘
```

### **Dimension Tables to Create**

#### **1. Airline Dimension**
```dax
// Create from unique airlines in Flights table
Airline = 
SELECTCOLUMNS(
    DISTINCT('Flights'[Airline]),
    "AirlineKey", 'Flights'[Airline],
    "AirlineName", 'Flights'[Airline],
    "AirlineCode", 
        SWITCH('Flights'[Airline],
            "United", "UA",
            "Delta", "DL",
            "Southwest", "WN",
            "American Airlines", "AA"
        )
)
```

#### **2. Airport Dimension**
```dax
// Create from unique origin and destination airports
Airport = 
UNION(
    SELECTCOLUMNS(
        DISTINCT('Flights'[Origin]),
        "AirportKey", 'Flights'[Origin],
        "AirportCode", 'Flights'[Origin],
        "AirportName", 
            SWITCH('Flights'[Origin],
                "ORD", "Chicago O'Hare",
                "LAX", "Los Angeles Intl",
                "DFW", "Dallas/Fort Worth",
                "ATL", "Hartsfield-Jackson Atlanta",
                "JFK", "John F. Kennedy Intl",
                "SFO", "San Francisco Intl",
                "MIA", "Miami Intl",
                "BOS", "Boston Logan",
                "SEA", "Seattle-Tacoma"
            )
    ),
    SELECTCOLUMNS(
        DISTINCT('Flights'[Destination]),
        "AirportKey", 'Flights'[Destination],
        "AirportCode", 'Flights'[Destination],
        "AirportName", 
            SWITCH('Flights'[Destination],
                "ORD", "Chicago O'Hare",
                "LAX", "Los Angeles Intl",
                "DFW", "Dallas/Fort Worth",
                "ATL", "Hartsfield-Jackson Atlanta",
                "JFK", "John F. Kennedy Intl",
                "SFO", "San Francisco Intl",
                "MIA", "Miami Intl",
                "BOS", "Boston Logan",
                "SEA", "Seattle-Tacoma"
            )
    )
)
```

#### **3. Delay Reason Dimension**
```dax
DelayReason = 
SELECTCOLUMNS(
    DISTINCT('Flights'[DelayReason]),
    "ReasonKey", 'Flights'[DelayReason],
    "ReasonName", 'Flights'[DelayReason],
    "Category",
        SWITCH('Flights'[DelayReason],
            "Weather", "External",
            "Air Traffic Control", "External",
            "Maintenance", "Internal",
            "No Delay", "None"
        ),
    "Severity",
        SWITCH('Flights'[DelayReason],
            "Weather", "High",
            "Air Traffic Control", "Medium",
            "Maintenance", "Medium",
            "No Delay", "None"
        )
)
```

#### **4. Aircraft Dimension**
```dax
Aircraft = 
SELECTCOLUMNS(
    DISTINCT('Flights'[AircraftType]),
    "AircraftKey", 'Flights'[AircraftType],
    "AircraftType", 'Flights'[AircraftType],
    "Manufacturer",
        SWITCH('Flights'[AircraftType],
            "Boeing 737", "Boeing",
            "Boeing 777", "Boeing",
            "Airbus A320", "Airbus"
        )
)
```

#### **5. Date Dimension** (Auto-generated in Power BI)
Use Power BI's built-in Date table feature or create with CALENDAR function.

### **Relationships**
- **Flights[Airline]** → **Airline[AirlineKey]** (Many-to-One)
- **Flights[Origin]** → **Airport[AirportKey]** (Many-to-One)
- **Flights[Destination]** → **Airport[AirportKey]** (Many-to-One)
- **Flights[DelayReason]** → **DelayReason[ReasonKey]** (Many-to-One)
- **Flights[AircraftType]** → **Aircraft[AircraftKey]** (Many-to-One)
- **Flights[DepartureDate]** → **Date[Date]** (Many-to-One)

---

## 6. Data Quality Recommendations

### **Issues to Address**
1. **Same Origin/Destination (69,415 records - 4%)**
   - These may be legitimate (positioning flights) or data errors
   - Create calculated column to flag for filtering
   - Consider excluding from route analysis

2. **Single Day Data Limitation**
   - Current data only covers 2024-09-01
   - Limits time-based trend analysis
   - Consider if this is sample data or production limitation

3. **High Cancellation/Diversion Rates (~50%)**
   - Unusually high for real-world data
   - May be synthetic/test data
   - Clarify with stakeholders if this is expected

4. **TailNumber High Cardinality (90,000 unique)**
   - May not be needed for executive dashboard
   - Consider excluding TailNumber dimension unless aircraft-level analysis is required

### **Recommended Data Quality Flags**
```dax
// Data Quality Score (0-100)
Data Quality Score = 
1 - 
DIVIDE(
    COUNTROWS(FILTER('Flights', 'Flights'[IsSameAirport] = TRUE())),
    [Total Flights]
) * 100
```

---

## 7. Power BI Implementation Steps

### **Step 1: Load Data**
1. Open Power BI Desktop
2. Get Data → CSV
3. Select `flight_delays_cleaned.csv`
4. Verify data types in Power Query Editor

### **Step 2: Data Type Validation**
1. Confirm datetime columns are detected as Date/Time
2. Confirm numeric columns as Decimal Number
3. Confirm categorical columns as Text
4. Confirm boolean columns as True/False

### **Step 3: Create Calculated Columns**
1. Add time-based columns (DepartureHour, DepartureTimePeriod)
2. Add delay classification (DelayCategory, IsDelayed)
3. Add route information (Route, IsSameAirport)
4. Add operational status (OperationalStatus)

### **Step 4: Build Star Schema**
1. Create dimension tables (Airline, Airport, DelayReason, Aircraft)
2. Create Date table (auto-generated or custom)
3. Establish relationships (Many-to-One)
4. Set relationship cross-filter direction to Single

### **Step 5: Create Measures**
1. Core performance measures (Total Flights, Avg Delay, On-Time Rate)
2. Delay analysis measures (Delay Rate, Major Delay Rate)
3. Airline performance measures (Market Share, On-Time Rank)
4. Route analysis measures (Busiest Routes, Avg Distance)

### **Step 6: Data Model Validation**
1. Check for inactive relationships
2. Verify measure calculations
3. Test filters and slicers
4. Validate data quality flags

---

## 8. Summary

**Dataset Status:** ✅ Ready for Power BI with minor adjustments

**Key Actions Required:**
1. Verify datetime column detection in Power BI
2. Create calculated columns in Power BI (not in source)
3. Implement star schema for better performance
4. Create DAX measures for analysis
5. Add data quality flags for filtering

**Estimated Implementation Time:** 2-3 hours for data model setup

**Next Steps:** Begin building visualizations once data model is validated.
