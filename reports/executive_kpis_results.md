# Executive KPI Analysis Results

**Database:** flight_delays.db
**Date:** 2026-07-15
**Module:** Executive KPI Analysis

---

## QUERY 1

**Business Question:** How many flights are included in the dataset?

**SQL Query Name:** QUERY 1

**Result Preview:**
```
 total_flights
       1747627
```

**Number of Rows Returned:** 1

**CSV File Location:** results/executive_kpis\Q1_Total_Flights.csv

---

## QUERY 2

**Business Question:** What is the average flight delay?

**SQL Query Name:** QUERY 2

**Result Preview:**
```
 average_delay_minutes
                  10.0
```

**Number of Rows Returned:** 1

**CSV File Location:** results/executive_kpis\Q2_Average_Delay.csv

---

## QUERY 3

**Business Question:** What is the operational status distribution?

**SQL Query Name:** QUERY 3

**Result Preview:**
```
operational_status  flight_count  percentage_of_flights
             Early        426149                  24.38
           On Time         42724                   2.44
           Delayed       1278754                  73.17
```

**Number of Rows Returned:** 3

**CSV File Location:** results/executive_kpis\Q3_Flight_Status_Distribution.csv

---

## QUERY 4

**Business Question:** What are the overall distance statistics?

**SQL Query Name:** QUERY 4

**Result Preview:**
```
 average_distance  minimum_distance  maximum_distance
          1549.94               100              3000
```

**Number of Rows Returned:** 1

**CSV File Location:** results/executive_kpis\Q4_Distance_Summary.csv

---

