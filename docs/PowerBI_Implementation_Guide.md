# Power BI Dashboard Implementation Guide
## Step-by-Step Instructions for Manual Power BI Desktop Build

---

## Prerequisites

Before starting, ensure you have:
1. Loaded `flight_delays_cleaned.csv` into Power BI Desktop
2. Verified data types (datetime columns as Date/Time, numeric as Decimal, categorical as Text)
3. Created the calculated columns from the Data Preparation Report
4. Created the DAX measures from the Data Preparation Report

---

## Visualization 1: Airline Slicer

### 1. Visualization Type
**Dropdown Slicer**

### 2. Fields
- **Field:** `Airline` (from Flights table)

### 3. Axis
Not applicable for slicer

### 4. Values
Not applicable for slicer

### 5. Legend
Not applicable for slicer

### 6. Filters
- **No additional filters** (this is a filter itself)

### 7. Formatting Recommendations

**General Settings:**
- **Header:** Show header = ON
- **Title:** "Airline"
- **Font Size:** 12 pt
- **Font Weight:** Semi-bold
- **Text Color:** #333333
- **Background Color:** Transparent

**Slicer Settings:**
- **Style:** Dropdown (recommended for space efficiency)
- **Allow Multiselect:** ON
- **Search:** ON (enables search within dropdown)
- **Select All:** ON (shows "All" option)

**Items Settings:**
- **Font Size:** 11 pt
- **Text Color:** #333333
- **Selected Item Color:** #007CBA (Power BI Blue)
- **Background Color:** #F5F5F5

**Border:**
- **Show Border:** ON
- **Border Color:** #E0E0E0
- **Border Radius:** 4px

**Size & Position:**
- **Width:** 250px
- **Height:** 150px
- **Position:** Top-left of slicer row

**Interaction:**
- **Edit Interactions:** Cross-filter all other visuals
- **Filter Type:** Cross-filter (not cross-highlight)

---

## Visualization 2: Airport Slicer

### 1. Visualization Type
**Dropdown Slicer**

### 2. Fields
- **Field:** `Origin` (from Flights table)
- **Alternative:** Create combined Airport field from Origin and Destination

### 3. Axis
Not applicable for slicer

### 4. Values
Not applicable for slicer

### 5. Legend
Not applicable for slicer

### 6. Filters
- **No additional filters**

### 7. Formatting Recommendations

**General Settings:**
- **Header:** Show header = ON
- **Title:** "Airport"
- **Font Size:** 12 pt
- **Font Weight:** Semi-bold
- **Text Color:** #333333
- **Background Color:** Transparent

**Slicer Settings:**
- **Style:** Dropdown
- **Allow Multiselect:** ON
- **Search:** ON
- **Select All:** ON

**Items Settings:**
- **Font Size:** 11 pt
- **Text Color:** #333333
- **Selected Item Color:** #007CBA
- **Background Color:** #F5F5F5

**Border:**
- **Show Border:** ON
- **Border Color:** #E0E0E0
- **Border Radius:** 4px

**Size & Position:**
- **Width:** 250px
- **Height:** 150px
- **Position:** Next to Airline slicer

**Interaction:**
- **Edit Interactions:** Cross-filter all other visuals

---

## Visualization 3: Aircraft Type Slicer

### 1. Visualization Type
**Dropdown Slicer**

### 2. Fields
- **Field:** `AircraftType` (from Flights table)

### 3. Axis
Not applicable for slicer

### 4. Values
Not applicable for slicer

### 5. Legend
Not applicable for slicer

### 6. Filters
- **No additional filters**

### 7. Formatting Recommendations

**General Settings:**
- **Header:** Show header = ON
- **Title:** "Aircraft Type"
- **Font Size:** 12 pt
- **Font Weight:** Semi-bold
- **Text Color:** #333333
- **Background Color:** Transparent

**Slicer Settings:**
- **Style:** Dropdown
- **Allow Multiselect:** ON
- **Search:** ON
- **Select All:** ON

**Items Settings:**
- **Font Size:** 11 pt
- **Text Color:** #333333
- **Selected Item Color:** #007CBA
- **Background Color:** #F5F5F5

**Border:**
- **Show Border:** ON
- **Border Color:** #E0E0E0
- **Border Radius:** 4px

**Size & Position:**
- **Width:** 250px
- **Height:** 150px
- **Position:** Next to Airport slicer

**Interaction:**
- **Edit Interactions:** Cross-filter all other visuals

---

## Visualization 4: Delay Reason Slicer

### 1. Visualization Type
**Dropdown Slicer**

### 2. Fields
- **Field:** `DelayReason` (from Flights table)

### 3. Axis
Not applicable for slicer

### 4. Values
Not applicable for slicer

### 5. Legend
Not applicable for slicer

### 6. Filters
- **No additional filters**

### 7. Formatting Recommendations

**General Settings:**
- **Header:** Show header = ON
- **Title:** "Delay Reason"
- **Font Size:** 12 pt
- **Font Weight:** Semi-bold
- **Text Color:** #333333
- **Background Color:** Transparent

**Slicer Settings:**
- **Style:** Dropdown
- **Allow Multiselect:** ON
- **Search:** ON
- **Select All:** ON

**Items Settings:**
- **Font Size:** 11 pt
- **Text Color:** #333333
- **Selected Item Color:** #007CBA
- **Background Color:** #F5F5F5

**Border:**
- **Show Border:** ON
- **Border Color:** #E0E0E0
- **Border Radius:** 4px

**Size & Position:**
- **Width:** 250px
- **Height:** 150px
- **Position:** Next to Aircraft Type slicer

**Interaction:**
- **Edit Interactions:** Cross-filter all other visuals

---

## Visualization 5: Total Flights KPI Card

### 1. Visualization Type
**Card Visual**

### 2. Fields
- **Data Field:** `[Total Flights]` (DAX Measure)

### 3. Axis
Not applicable for Card visual

### 4. Values
- **Display:** `[Total Flights]` measure

### 5. Legend
Not applicable for Card visual

### 6. Filters
- **No additional filters** (affected by slicers)

### 7. Formatting Recommendations

**Callout Values:**
- **Display Units:** Auto (or "None" for full number)
- **Decimal Places:** 0
- **Font Size:** 28 pt (large, prominent)
- **Font Weight:** Bold
- **Color:** #007CBA (Power BI Blue)
- **Alignment:** Center

**Label:**
- **Show Label:** ON
- **Label Text:** "Total Flights"
- **Font Size:** 12 pt
- **Font Weight:** Semi-bold
- **Color:** #666666
- **Position:** Above value

**Background:**
- **Background Color:** #F5F5F5 (light gray)
- **Transparency:** 0%
- **Border Radius:** 8px

**Border:**
- **Show Border:** ON
- **Border Color:** #E0E0E0
- **Border Width:** 1px

**Size & Position:**
- **Width:** 200px
- **Height:** 120px
- **Position:** First KPI card in row

**Effects:**
- **Shadow:** Light shadow for depth
- **Glow:** None

**Secondary Metric (Optional):**
- Add a small trend indicator below the main value
- Use a sparkline or text showing "% change" if historical data available

---

## Visualization 6: Average Delay KPI Card

### 1. Visualization Type
**Card Visual with Conditional Formatting**

### 2. Fields
- **Data Field:** `[Avg Delay Minutes]` (DAX Measure)

### 3. Axis
Not applicable for Card visual

### 4. Values
- **Display:** `[Avg Delay Minutes]` measure

### 5. Legend
Not applicable for Card visual

### 6. Filters
- **No additional filters** (affected by slicers)

### 7. Formatting Recommendations

**Callout Values:**
- **Display Units:** None (show actual minutes)
- **Decimal Places:** 1
- **Font Size:** 28 pt
- **Font Weight:** Bold
- **Color:** **Conditional Formatting** based on value:
  - ≤ 15 minutes: #4CAF50 (Green)
  - 16-30 minutes: #FF9800 (Orange)
  - > 30 minutes: #F44336 (Red)
- **Alignment:** Center

**Conditional Formatting Setup:**
1. Click on the value field
2. Go to "Data color" in Visualizations pane
3. Select "Rules" for "Default color"
4. Set rules:
   - If value is less than or equal to 15, color = #4CAF50
   - If value is greater than 15 and less than or equal to 30, color = #FF9800
   - If value is greater than 30, color = #F44336

**Label:**
- **Show Label:** ON
- **Label Text:** "Average Delay (min)"
- **Font Size:** 12 pt
- **Font Weight:** Semi-bold
- **Color:** #666666
- **Position:** Above value

**Background:**
- **Background Color:** #F5F5F5
- **Transparency:** 0%
- **Border Radius:** 8px

**Border:**
- **Show Border:** ON
- **Border Color:** #E0E0E0
- **Border Width:** 1px

**Size & Position:**
- **Width:** 200px
- **Height:** 120px
- **Position:** Second KPI card in row

**Secondary Metric:**
- Add target threshold indicator
- Show "Target: 15 min" in smaller text below value
- Color: #999999

---

## Visualization 7: Delayed Flights KPI Card

### 1. Visualization Type
**Card Visual**

### 2. Fields
- **Data Field:** `[Total Delayed Flights]` (DAX Measure)

### 3. Axis
Not applicable for Card visual

### 4. Values
- **Display:** `[Total Delayed Flights]` measure

### 5. Legend
Not applicable for Card visual

### 6. Filters
- **No additional filters** (affected by slicers)

### 7. Formatting Recommendations

**Callout Values:**
- **Display Units:** Auto
- **Decimal Places:** 0
- **Font Size:** 28 pt
- **Font Weight:** Bold
- **Color:** #FF9800 (Warning Orange)
- **Alignment:** Center

**Label:**
- **Show Label:** ON
- **Label Text:** "Delayed Flights"
- **Font Size:** 12 pt
- **Font Weight:** Semi-bold
- **Color:** #666666
- **Position:** Above value

**Secondary Metric:**
- Add delay rate percentage below main value
- Use `[Delay Rate]` measure
- Font Size: 14 pt
- Color: #FF9800
- Format: Percentage with 1 decimal place

**Background:**
- **Background Color:** #F5F5F5
- **Transparency:** 0%
- **Border Radius:** 8px

**Border:**
- **Show Border:** ON
- **Border Color:** #E0E0E0
- **Border Width:** 1px

**Size & Position:**
- **Width:** 200px
- **Height:** 120px
- **Position:** Third KPI card in row

**Icon (Optional):**
- Add warning triangle icon next to label
- Color: #FF9800

---

## Visualization 8: On-Time Flights KPI Card

### 1. Visualization Type
**Card Visual**

### 2. Fields
- **Data Field:** Measure for on-time flights
- **Calculation:** `CALCULATE([Total Flights], 'Flights'[DelayMinutes] <= 15)`

### 3. Axis
Not applicable for Card visual

### 4. Values
- **Display:** On-time flights measure

### 5. Legend
Not applicable for Card visual

### 6. Filters
- **No additional filters** (affected by slicers)

### 7. Formatting Recommendations

**Callout Values:**
- **Display Units:** Auto
- **Decimal Places:** 0
- **Font Size:** 28 pt
- **Font Weight:** Bold
- **Color:** #4CAF50 (Success Green)
- **Alignment:** Center

**Label:**
- **Show Label:** ON
- **Label Text:** "On-Time Flights"
- **Font Size:** 12 pt
- **Font Weight:** Semi-bold
- **Color:** #666666
- **Position:** Above value

**Secondary Metric:**
- Add on-time rate percentage below main value
- Use `[On-Time Rate]` measure
- Font Size: 14 pt
- Color: #4CAF50
- Format: Percentage with 1 decimal place

**Background:**
- **Background Color:** #F5F5F5
- **Transparency:** 0%
- **Border Radius:** 8px

**Border:**
- **Show Border:** ON
- **Border Color:** #E0E0E0
- **Border Width:** 1px

**Size & Position:**
- **Width:** 200px
- **Height:** 120px
- **Position:** Fourth KPI card in row

**Icon (Optional):**
- Add checkmark icon next to label
- Color: #4CAF50

---

## Visualization 9: Early Flights KPI Card

### 1. Visualization Type
**Card Visual**

### 2. Fields
- **Data Field:** Measure for early flights
- **Calculation:** `CALCULATE([Total Flights], 'Flights'[DelayMinutes] < 0)`

### 3. Axis
Not applicable for Card visual

### 4. Values
- **Display:** Early flights measure

### 5. Legend
Not applicable for Card visual

### 6. Filters
- **No additional filters** (affected by slicers)

### 7. Formatting Recommendations

**Callout Values:**
- **Display Units:** Auto
- **Decimal Places:** 0
- **Font Size:** 28 pt
- **Font Weight:** Bold
- **Color:** #2196F3 (Informational Blue)
- **Alignment:** Center

**Label:**
- **Show Label:** ON
- **Label Text:** "Early Flights"
- **Font Size:** 12 pt
- **Font Weight:** Semi-bold
- **Color:** #666666
- **Position:** Above value

**Secondary Metric:**
- Add early arrival rate percentage below main value
- Font Size: 14 pt
- Color: #2196F3
- Format: Percentage with 1 decimal place

**Background:**
- **Background Color:** #F5F5F5
- **Transparency:** 0%
- **Border Radius:** 8px

**Border:**
- **Show Border:** ON
- **Border Color:** #E0E0E0
- **Border Width:** 1px

**Size & Position:**
- **Width:** 200px
- **Height:** 120px
- **Position:** Fifth KPI card in row

**Icon (Optional):**
- Add fast-forward icon next to label
- Color: #2196F3

---

## Visualization 10: Delay by Airline Chart

### 1. Visualization Type
**Clustered Bar Chart**

### 2. Fields
- **Axis:** `Airline` (from Flights table)
- **Values:** `DelayMinutes` (from Flights table) - set to Average aggregation

### 3. Axis
- **X-Axis:** `Airline`
- **Type:** Categorical
- **Sort:** Descending by Average DelayMinutes

### 4. Values
- **Values:** `DelayMinutes`
- **Aggregation:** Average
- **Format:** Decimal number with 1 decimal place

### 5. Legend
- **Show Legend:** OFF (single series)
- **Position:** Not applicable

### 6. Filters
- **No additional filters** (affected by slicers)
- **Filter:** Exclude "No Delay" from DelayReason if desired

### 7. Formatting Recommendations

**General Settings:**
- **Title:** "Average Delay by Airline"
- **Font Size:** 14 pt
- **Font Weight:** Semi-bold
- **Color:** #333333
- **Background Color:** Transparent

**X-Axis (Airline):**
- **Type:** Categorical
- **Show Axis:** ON
- **Title:** "Airline"
- **Font Size:** 11 pt
- **Color:** #666666
- **Label Orientation:** Horizontal
- **Concatenate Labels:** OFF

**Y-Axis (DelayMinutes):**
- **Type:** Continuous
- **Show Axis:** ON
- **Title:** "Average Delay (minutes)"
- **Font Size:** 11 pt
- **Color:** #666666
- **Start:** 0 (or auto)
- **End:** Auto

**Data Colors:**
- **Default Color:** #007CBA (Power BI Blue)
- **Alternative:** Use airline-specific colors:
  - United: #005DAA
  - Delta: #E31837
  - Southwest: #F9A01B
  - American Airlines: #0078D2

**Data Labels:**
- **Show Data Labels:** ON
- **Position:** Outside End
- **Font Size:** 10 pt
- **Color:** #333333
- **Format:** Decimal with 1 decimal place
- **Background:** Transparent

**Bars:**
- **Bar Width:** Adjust for optimal spacing (0.8 recommended)
- **Border Radius:** 2px (for modern look)
- **Border:** None

**Gridlines:**
- **Horizontal Gridlines:** ON
- **Color:** #E0E0E0
- **Style:** Solid
- **Width:** 1px
- **Vertical Gridlines:** OFF

**Plot Area:**
- **Background Color:** Transparent
- **Border:** None

**Size & Position:**
- **Width:** 400px
- **Height:** 300px
- **Position:** Left side of primary chart area

**Tooltips:**
- **Show Tooltips:** ON
- **Include:** Airline, Average Delay, Flight Count

**Sort Order:**
- **Sort by:** Average DelayMinutes
- **Direction:** Descending (highest delay first)

---

## Visualization 11: Delay by Airport Chart

### 1. Visualization Type
**Clustered Bar Chart**

### 2. Fields
- **Axis:** `Origin` (from Flights table)
- **Values:** `DelayMinutes` (from Flights table) - set to Average aggregation

### 3. Axis
- **X-Axis:** `Origin`
- **Type:** Categorical
- **Sort:** Descending by Average DelayMinutes

### 4. Values
- **Values:** `DelayMinutes`
- **Aggregation:** Average
- **Format:** Decimal number with 1 decimal place

### 5. Legend
- **Show Legend:** OFF (single series)

### 6. Filters
- **No additional filters** (affected by slicers)

### 7. Formatting Recommendations

**General Settings:**
- **Title:** "Average Delay by Airport"
- **Font Size:** 14 pt
- **Font Weight:** Semi-bold
- **Color:** #333333
- **Background Color:** Transparent

**X-Axis (Airport):**
- **Type:** Categorical
- **Show Axis:** ON
- **Title:** "Airport"
- **Font Size:** 11 pt
- **Color:** #666666
- **Label Orientation:** Horizontal

**Y-Axis (DelayMinutes):**
- **Type:** Continuous
- **Show Axis:** ON
- **Title:** "Average Delay (minutes)"
- **Font Size:** 11 pt
- **Color:** #666666
- **Start:** 0

**Data Colors:**
- **Default Color:** #007CBA
- **Alternative:** Color by delay severity (conditional formatting)

**Data Labels:**
- **Show Data Labels:** ON
- **Position:** Outside End
- **Font Size:** 10 pt
- **Color:** #333333
- **Format:** Decimal with 1 decimal place

**Bars:**
- **Bar Width:** 0.8
- **Border Radius:** 2px
- **Border:** None

**Gridlines:**
- **Horizontal Gridlines:** ON
- **Color:** #E0E0E0
- **Style:** Solid
- **Width:** 1px
- **Vertical Gridlines:** OFF

**Size & Position:**
- **Width:** 400px
- **Height:** 300px
- **Position:** Right side of primary chart area

**Tooltips:**
- **Show Tooltips:** ON
- **Include:** Airport, Average Delay, Flight Count

**Sort Order:**
- **Sort by:** Average DelayMinutes
- **Direction:** Descending

---

## Visualization 12: Delay by Departure Hour Chart

### 1. Visualization Type
**Line Chart with Area Fill**

### 2. Fields
- **Axis:** `DepartureHour` (calculated column)
- **Values:** `DelayMinutes` (from Flights table) - set to Average aggregation

### 3. Axis
- **X-Axis:** `DepartureHour`
- **Type:** Continuous (0-23)
- **Type:** Numeric

### 4. Values
- **Values:** `DelayMinutes`
- **Aggregation:** Average
- **Format:** Decimal number with 1 decimal place

### 5. Legend
- **Show Legend:** OFF (single series)

### 6. Filters
- **No additional filters** (affected by slicers)

### 7. Formatting Recommendations

**General Settings:**
- **Title:** "Delay Pattern by Departure Hour"
- **Font Size:** 14 pt
- **Font Weight:** Semi-bold
- **Color:** #333333
- **Background Color:** Transparent

**X-Axis (DepartureHour):**
- **Type:** Continuous
- **Show Axis:** ON
- **Title:** "Hour of Day"
- **Font Size:** 11 pt
- **Color:** #666666
- **Start:** 0
- **End:** 23
- **Interval:** 1 (show each hour)

**Y-Axis (DelayMinutes):**
- **Type:** Continuous
- **Show Axis:** ON
- **Title:** "Average Delay (minutes)"
- **Font Size:** 11 pt
- **Color:** #666666
- **Start:** 0

**Lines:**
- **Line Color:** #007CBA
- **Line Width:** 3pt
- **Line Style:** Solid
- **Markers:** Circle markers on each data point
- **Marker Size:** 8pt
- **Marker Color:** #007CBA

**Area Fill:**
- **Show Area:** ON
- **Area Color:** #007CBA with 20% transparency
- **Gradient:** Optional (fade from top to bottom)

**Data Labels:**
- **Show Data Labels:** OFF (too many points)
- **Alternative:** Show labels on hover only

**Gridlines:**
- **Horizontal Gridlines:** ON
- **Color:** #E0E0E0
- **Style:** Solid
- **Width:** 1px
- **Vertical Gridlines:** ON
- **Color:** #E0E0E0
- **Style:** Dotted
- **Width:** 1px

**Size & Position:**
- **Width:** 400px
- **Height:** 200px
- **Position:** Left side of secondary chart area

**Tooltips:**
- **Show Tooltips:** ON
- **Include:** Hour, Average Delay, Flight Count

**Smoothing:**
- **Line Smoothing:** ON (spline for smoother appearance)

---

## Visualization 13: Delay Reasons Chart

### 1. Visualization Type
**Donut Chart**

### 2. Fields
- **Category:** `DelayReason` (from Flights table)
- **Values:** `FlightID` (from Flights table) - set to Count aggregation

### 3. Axis
Not applicable for Donut chart

### 4. Values
- **Values:** `FlightID`
- **Aggregation:** Count
- **Format:** Whole number

### 5. Legend
- **Show Legend:** ON
- **Position:** Right of chart
- **Font Size:** 10 pt

### 6. Filters
- **No additional filters** (affected by slicers)
- **Optional:** Filter to exclude "No Delay" if focusing on delays only

### 7. Formatting Recommendations

**General Settings:**
- **Title:** "Delay Reasons Distribution"
- **Font Size:** 14 pt
- **Font Weight:** Semi-bold
- **Color:** #333333
- **Background Color:** Transparent

**Data Colors:**
- **Weather:** #F44336 (Red)
- **Air Traffic Control:** #FF9800 (Orange)
- **Maintenance:** #007CBA (Blue)
- **No Delay:** #4CAF50 (Green)

**Labels:**
- **Show Labels:** ON
- **Style:** "Category, percent"
- **Font Size:** 10 pt
- **Color:** #333333
- **Position:** Outside
- **Background:** Transparent

**Detail Labels:**
- **Show Detail Labels:** ON
- **Content:** "Percent of total"
- **Font Size:** 9 pt
- **Color:** #666666

**Donut Settings:**
- **Inner Radius:** 50% (creates donut shape)
- **Rotation:** 0 degrees
- **Thickness:** Adjust for optimal appearance

**Center Text:**
- **Show Center Text:** ON
- **Text:** Total delayed flights count
- **Font Size:** 16 pt
- **Font Weight:** Bold
- **Color:** #333333
- **Subtitle:** "Delayed Flights"
- **Subtitle Font Size:** 10 pt

**Legend:**
- **Position:** Right
- **Font Size:** 10 pt
- **Color:** #666666
- **Title:** "Delay Reason"

**Size & Position:**
- **Width:** 200px
- **Height:** 200px
- **Position:** Middle of secondary chart area

**Tooltips:**
- **Show Tooltips:** ON
- **Include:** Delay Reason, Count, Percentage, Average Delay

**Sort Order:**
- **Sort by:** Count (descending)
- **Direction:** Clockwise from largest to smallest

---

## Visualization 14: Flight Status Distribution Chart

### 1. Visualization Type
**Stacked Bar Chart**

### 2. Fields
- **Axis:** `Airline` (from Flights table)
- **Values:** `FlightID` (from Flights table) - set to Count aggregation
- **Legend:** Create calculated column for Flight Status

### 3. Axis
- **X-Axis:** `Airline`
- **Type:** Categorical

### 4. Values
- **Values:** `FlightID`
- **Aggregation:** Count
- **Format:** Whole number

### 5. Legend
- **Show Legend:** ON
- **Position:** Bottom or Right
- **Field:** Flight Status (calculated column)

### 6. Filters
- **No additional filters** (affected by slicers)

### 7. Formatting Recommendations

**Prerequisite: Create Flight Status Calculated Column**
```dax
Flight Status = 
SWITCH(
    TRUE(),
    'Flights'[Cancelled] = TRUE(), "Cancelled",
    'Flights'[Diverted] = TRUE(), "Diverted",
    'Flights'[DelayMinutes] > 15, "Delayed",
    'Flights'[DelayMinutes] > 0, "Slightly Delayed",
    'Flights'[DelayMinutes] <= 0, "On Time"
)
```

**General Settings:**
- **Title:** "Flight Status Distribution by Airline"
- **Font Size:** 14 pt
- **Font Weight:** Semi-bold
- **Color:** #333333
- **Background Color:** Transparent

**X-Axis (Airline):**
- **Type:** Categorical
- **Show Axis:** ON
- **Title:** "Airline"
- **Font Size:** 11 pt
- **Color:** #666666

**Y-Axis (Flight Count):**
- **Type:** Continuous
- **Show Axis:** ON
- **Title:** "Flight Count"
- **Font Size:** 11 pt
- **Color:** #666666
- **Start:** 0

**Data Colors (by Flight Status):**
- **On Time:** #4CAF50 (Green)
- **Slightly Delayed:** #FFC107 (Yellow)
- **Delayed:** #FF9800 (Orange)
- **Cancelled:** #F44336 (Red)
- **Diverted:** #9E9E9E (Gray)

**Data Labels:**
- **Show Data Labels:** ON
- **Position:** Center
- **Font Size:** 9 pt
- **Color:** White (for contrast on colored bars)
- **Format:** Whole number
- **Show for:** Values greater than 0

**Bars:**
- **Bar Width:** 0.8
- **Border Radius:** 0 (stacked bars)
- **Inner Padding:** 0

**Gridlines:**
- **Horizontal Gridlines:** ON
- **Color:** #E0E0E0
- **Style:** Solid
- **Width:** 1px
- **Vertical Gridlines:** OFF

**Legend:**
- **Position:** Bottom
- **Font Size:** 10 pt
- **Color:** #666666
- **Title:** "Flight Status"

**Size & Position:**
- **Width:** 400px
- **Height:** 200px
- **Position:** Right side of secondary chart area

**Tooltips:**
- **Show Tooltips:** ON
- **Include:** Airline, Flight Status, Count, Percentage

**Stacking:**
- **Stack Type:** Standard (not 100%)
- **Sort Order:** On Time at bottom, Cancelled at top

---

## Visualization 15: Top Routes Table

### 1. Visualization Type
**Table Visual with Conditional Formatting**

### 2. Fields
- **Columns:**
  - `Route` (calculated column: Origin + " → " + Destination)
  - `FlightID` (Count aggregation)
  - `DelayMinutes` (Average aggregation)
  - On-Time Rate (calculated measure)
  - Cancellation Rate (calculated measure)

### 3. Axis
Not applicable for Table visual

### 4. Values
- **Route:** Text field
- **Flight Count:** Count of FlightID
- **Average Delay:** Average of DelayMinutes
- **On-Time Rate:** DAX measure
- **Cancellation Rate:** DAX measure

### 5. Legend
Not applicable for Table visual

### 6. Filters
- **Filter:** Top 10 by Flight Count
- **No additional filters** (affected by slicers)

### 7. Formatting Recommendations

**Prerequisite: Create Route Calculated Column**
```dax
Route = 'Flights'[Origin] & " → " & 'Flights'[Destination]
```

**Prerequisite: Create On-Time Rate Measure**
```dax
On-Time Rate = 
DIVIDE(
    CALCULATE(COUNTROWS('Flights'), 'Flights'[DelayMinutes] <= 15),
    COUNTROWS('Flights')
)
```

**Prerequisite: Create Cancellation Rate Measure**
```dax
Cancellation Rate = 
DIVIDE(
    CALCULATE(COUNTROWS('Flights'), 'Flights'[Cancelled] = TRUE()),
    COUNTROWS('Flights')
)
```

**General Settings:**
- **Title:** "Top 10 Routes by Flight Volume"
- **Font Size:** 14 pt
- **Font Weight:** Semi-bold
- **Color:** #333333
- **Background Color:** Transparent

**Column Headers:**
- **Show Headers:** ON
- **Font Size:** 11 pt
- **Font Weight:** Semi-bold
- **Color:** #333333
- **Background Color:** #F5F5F5
- **Alignment:** Center
- **Word Wrap:** OFF

**Column Settings:**

**Column 1: Route**
- **Width:** 150px
- **Font Size:** 11 pt
- **Color:** #333333
- **Alignment:** Left
- **Font Weight:** Normal

**Column 2: Flight Count**
- **Width:** 100px
- **Font Size:** 11 pt
- **Color:** #333333
- **Alignment:** Right
- **Format:** Whole number
- **Conditional Formatting:** Data bars (blue)

**Column 3: Average Delay**
- **Width:** 100px
- **Font Size:** 11 pt
- **Color:** #333333
- **Alignment:** Right
- **Format:** Decimal with 1 decimal place
- **Conditional Formatting:** Color scale
  - Green (low delay) to Red (high delay)
  - Minimum: 0, Maximum: 30

**Column 4: On-Time Rate**
- **Width:** 100px
- **Font Size:** 11 pt
- **Color:** #333333
- **Alignment:** Right
- **Format:** Percentage with 1 decimal place
- **Conditional Formatting:** Color scale
  - Red (low rate) to Green (high rate)
  - Minimum: 0%, Maximum: 100%

**Column 5: Cancellation Rate**
- **Width:** 100px
- **Font Size:** 11 pt
- **Color:** #333333
- **Alignment:** Right
- **Format:** Percentage with 1 decimal place
- **Conditional Formatting:** Color scale
  - Green (low rate) to Red (high rate)
  - Minimum: 0%, Maximum: 50%

**Grid:**
- **Grid Lines:** Horizontal only
- **Color:** #E0E0E0
- **Style:** Solid
- **Width:** 1px
- **Vertical Grid Lines:** OFF

**Row Height:**
- **Auto Size:** ON
- **Minimum Height:** 30px

**Size & Position:**
- **Width:** 550px
- **Height:** 200px
- **Position:** Right side of detailed analysis area

**Values:**
- **Show Values:** ON
- **Grand Total:** ON
- **Subtotals:** OFF

**Sorting:**
- **Sort by:** Flight Count
- **Direction:** Descending

**Filtering:**
- **Top N Filter:** ON
- **Top:** 10
- **By:** Flight Count

---

## Visualization 16: Aircraft Performance Chart

### 1. Visualization Type
**Clustered Bar Chart**

### 2. Fields
- **Axis:** `AircraftType` (from Flights table)
- **Values:** `DelayMinutes` (from Flights table) - set to Average aggregation

### 3. Axis
- **X-Axis:** `AircraftType`
- **Type:** Categorical
- **Sort:** Descending by Average DelayMinutes

### 4. Values
- **Values:** `DelayMinutes`
- **Aggregation:** Average
- **Format:** Decimal number with 1 decimal place

### 5. Legend
- **Show Legend:** OFF (single series)

### 6. Filters
- **No additional filters** (affected by slicers)

### 7. Formatting Recommendations

**General Settings:**
- **Title:** "Aircraft Performance by Type"
- **Font Size:** 14 pt
- **Font Weight:** Semi-bold
- **Color:** #333333
- **Background Color:** Transparent

**X-Axis (AircraftType):**
- **Type:** Categorical
- **Show Axis:** ON
- **Title:** "Aircraft Type"
- **Font Size:** 11 pt
- **Color:** #666666
- **Label Orientation:** Horizontal

**Y-Axis (DelayMinutes):**
- **Type:** Continuous
- **Show Axis:** ON
- **Title:** "Average Delay (minutes)"
- **Font Size:** 11 pt
- **Color:** #666666
- **Start:** 0

**Data Colors:**
- **Boeing 737:** #005DAA (Boeing Blue)
- **Boeing 777:** #003366 (Darker Boeing Blue)
- **Airbus A320:** #00205B (Airbus Blue)

**Data Labels:**
- **Show Data Labels:** ON
- **Position:** Outside End
- **Font Size:** 10 pt
- **Color:** #333333
- **Format:** Decimal with 1 decimal place
- **Background:** Transparent

**Bars:**
- **Bar Width:** 0.8
- **Border Radius:** 2px
- **Border:** None

**Gridlines:**
- **Horizontal Gridlines:** ON
- **Color:** #E0E0E0
- **Style:** Solid
- **Width:** 1px
- **Vertical Gridlines:** OFF

**Size & Position:**
- **Width:** 400px
- **Height:** 200px
- **Position:** Left side of detailed analysis area

**Tooltips:**
- **Show Tooltips:** ON
- **Include:** Aircraft Type, Average Delay, Flight Count, Manufacturer

**Sort Order:**
- **Sort by:** Average DelayMinutes
- **Direction:** Descending

**Secondary Axis (Optional):**
- Add Flight Count as secondary series
- Use dual axis for comparing delay vs volume
- Right axis for count, left axis for delay

---

## Final Layout Arrangement

### **Header**
- Title: "Flight Delay Intelligence System"
- Subtitle: "Executive Dashboard"
- Date: Dynamic date display

### **Row 1-2: Slicers**
- Horizontal arrangement: Airline | Airport | Aircraft Type | Delay Reason
- Equal spacing between slicers
- Align tops

### **Row 3: KPI Cards**
- Horizontal arrangement: Total Flights | Avg Delay | Delayed | On-Time | Early
- Equal width cards
- Align tops and bottoms

### **Row 4-6: Primary Charts**
- Left: Delay by Airline (tall)
- Right: Delay by Airport (tall)
- Equal height, aligned tops

### **Row 7: Secondary Charts**
- Left: Delay by Departure Hour (wide)
- Middle: Delay Reasons (donut)
- Right: Flight Status Distribution (stacked bar)
- Equal height, aligned tops

### **Row 8: Detailed Analysis**
- Left: Aircraft Performance (wide)
- Right: Top Routes Table (wide)
- Equal height, aligned tops

---

## Global Dashboard Settings

### **Page Size**
- **Type:** Custom
- **Width:** 1600px
- **Height:** 900px
- **Background Color:** #FFFFFF

### **Page Background**
- **Color:** #FFFFFF
- **Transparency:** 0%

### **Wallpaper**
- **Image:** None (clean white background)

### **Tooltips**
- **Enable Tooltips:** ON for all visuals
- **Page Tooltips:** OFF

### **Selection Pane**
- Use Selection Pane to organize visuals
- Group related visuals together
- Name visuals descriptively

### **Bookmarking**
- Create bookmark: "Default View"
- Create bookmark: "All Airlines Selected"
- Create bookmark: "High Delay Focus"

---

## Testing Checklist

- [ ] All slicers filter all visuals correctly
- [ ] KPI cards update when slicers change
- [ ] Charts show correct data labels
- [ ] Conditional formatting works as expected
- [ ] Tooltips display correct information
- [ ] Layout is responsive and aligned
- [ ] Colors are consistent and professional
- [ ] No overlapping visuals
- [ ] All titles are visible and readable
- [ ] Data refreshes correctly

---

## Next Steps

After completing all visualizations:

1. **Test Interactivity:** Verify cross-filtering works correctly
2. **Validate Data:** Check that measures calculate correctly
3. **Refine Styling:** Adjust colors, fonts, and spacing
4. **Add Bookmarks:** Create useful view states
5. **Test Performance:** Ensure dashboard loads quickly
6. **Publish:** Deploy to Power BI Service if needed
7. **Document:** Record any custom DAX or settings
