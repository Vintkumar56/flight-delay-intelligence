# Power BI Dashboard Interactivity Guide
## Flight Delay Intelligence System - Advanced Interactions

---

## Executive Summary

This guide provides detailed instructions for adding advanced interactivity to the dashboard, including slicer configuration, visual interactions, custom tooltips, drill-down capabilities, and bookmarks for enhanced user experience.

---

## 1. Slicer Configuration

### **Slicer Overview**

The dashboard requires 5 slicers to enable comprehensive filtering:

1. **Airline Slicer** - Filter by airline
2. **Origin Airport Slicer** - Filter by departure airport
3. **Destination Airport Slicer** - Filter by arrival airport
4. **Aircraft Type Slicer** - Filter by aircraft type
5. **Delay Reason Slicer** - Filter by delay reason

### **Slicer 1: Airline**

**Configuration Steps:**

1. **Create Slicer**
   - Insert → Slicer visual
   - Add field: `Airline` (from Flights table)
   - Resize to 200px × 100px

2. **Slicer Header**
   - Show header: ON
   - Title: "Airline"
   - Font: 12 pt, Semi-bold, #343a40
   - Background: Transparent

3. **Slicer Style**
   - Type: Dropdown (recommended for space)
   - Allow multiselect: ON
   - Search: ON
   - Select All: ON

4. **Items Formatting**
   - Font: 11 pt, Regular, #343a40
   - Selected item color: #0056b3
   - Background: Transparent
   - Border: None

5. **Default Selection**
   - Set to: All selected (default)
   - No specific airline pre-selected

6. **Position**
   - Place in slicer row, first position
   - Align top with other slicers

**Advanced Options:**
- **Filter Type:** Cross-filter (not cross-highlight)
- **Edit Interactions:** Cross-filter all other visuals

---

### **Slicer 2: Origin Airport**

**Configuration Steps:**

1. **Create Slicer**
   - Insert → Slicer visual
   - Add field: `Origin` (from Flights table)
   - Resize to 200px × 100px

2. **Slicer Header**
   - Show header: ON
   - Title: "Origin Airport"
   - Font: 12 pt, Semi-bold, #343a40
   - Background: Transparent

3. **Slicer Style**
   - Type: Dropdown
   - Allow multiselect: ON
   - Search: ON
   - Select All: ON

4. **Items Formatting**
   - Font: 11 pt, Regular, #343a40
   - Selected item color: #0056b3
   - Background: Transparent
   - Border: None

5. **Default Selection**
   - Set to: All selected

6. **Position**
   - Place in slicer row, second position
   - 16px gap from Airline slicer

**Advanced Options:**
- **Filter Type:** Cross-filter
- **Edit Interactions:** Cross-filter all other visuals

---

### **Slicer 3: Destination Airport**

**Configuration Steps:**

1. **Create Slicer**
   - Insert → Slicer visual
   - Add field: `Destination` (from Flights table)
   - Resize to 200px × 100px

2. **Slicer Header**
   - Show header: ON
   - Title: "Destination Airport"
   - Font: 12 pt, Semi-bold, #343a40
   - Background: Transparent

3. **Slicer Style**
   - Type: Dropdown
   - Allow multiselect: ON
   - Search: ON
   - Select All: ON

4. **Items Formatting**
   - Font: 11 pt, Regular, #343a40
   - Selected item color: #0056b3
   - Background: Transparent
   - Border: None

5. **Default Selection**
   - Set to: All selected

6. **Position**
   - Place in slicer row, third position
   - 16px gap from Origin Airport slicer

**Advanced Options:**
- **Filter Type:** Cross-filter
- **Edit Interactions:** Cross-filter all other visuals

---

### **Slicer 4: Aircraft Type**

**Configuration Steps:**

1. **Create Slicer**
   - Insert → Slicer visual
   - Add field: `AircraftType` (from Flights table)
   - Resize to 200px × 100px

2. **Slicer Header**
   - Show header: ON
   - Title: "Aircraft Type"
   - Font: 12 pt, Semi-bold, #343a40
   - Background: Transparent

3. **Slicer Style**
   - Type: Dropdown
   - Allow multiselect: ON
   - Search: ON
   - Select All: ON

4. **Items Formatting**
   - Font: 11 pt, Regular, #343a40
   - Selected item color: #0056b3
   - Background: Transparent
   - Border: None

5. **Default Selection**
   - Set to: All selected

6. **Position**
   - Place in slicer row, fourth position
   - 16px gap from Destination Airport slicer

**Advanced Options:**
- **Filter Type:** Cross-filter
- **Edit Interactions:** Cross-filter all other visuals

---

### **Slicer 5: Delay Reason**

**Configuration Steps:**

1. **Create Slicer**
   - Insert → Slicer visual
   - Add field: `DelayReason` (from Flights table)
   - Resize to 200px × 100px

2. **Slicer Header**
   - Show header: ON
   - Title: "Delay Reason"
   - Font: 12 pt, Semi-bold, #343a40
   - Background: Transparent

3. **Slicer Style**
   - Type: Dropdown
   - Allow multiselect: ON
   - Search: ON
   - Select All: ON

4. **Items Formatting**
   - Font: 11 pt, Regular, #343a40
   - Selected item color: #0056b3
   - Background: Transparent
   - Border: None

5. **Default Selection**
   - Set to: All selected

6. **Position**
   - Place in slicer row, fifth position
   - 16px gap from Aircraft Type slicer

**Advanced Options:**
- **Filter Type:** Cross-filter
- **Edit Interactions:** Cross-filter all other visuals

---

### **Slicer Layout Arrangement**

**Horizontal Layout:**
```
┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐
│ Airline  │ │  Origin  │ │Dest. Air.│ │ Aircraft │ │  Delay   │
│          │ │ Airport  │ │          │ │  Type    │ │  Reason  │
└──────────┘ └──────────┘ └──────────┘ └──────────┘ └──────────┘
```

**Spacing:**
- Width: 200px each
- Gap: 16px between slicers
- Height: 100px each
- Top alignment

**Slicer Grouping:**
- Select all 5 slicers
- Group → Create group
- Name: "Filters"
- Lock aspect ratio: OFF

---

## 2. Visual Interactions Configuration

### **Interaction Overview**

Configure all visuals to respond to slicer selections and enable cross-filtering between visuals for deeper analysis.

### **Step-by-Step Interaction Setup**

#### **Step 1: Enable Cross-Filtering for Slicers**

For each slicer:

1. Select the slicer
2. Go to "Format" tab
3. Click "Edit interactions"
4. For each other visual:
   - Click the visual icon
   - Select "Filter" (not "Highlight")
   - This ensures slicers filter, not highlight

**Repeat for all 5 slicers**

---

#### **Step 2: Configure Chart Interactions**

**For Delay by Airline Chart:**

1. Select the "Delay by Airline" bar chart
2. Click "Edit interactions"
3. Configure interactions with other visuals:

**With KPI Cards:**
- Click each KPI card icon
- Select "Filter" (recommended)
- Result: Clicking an airline bar filters KPIs

**With Delay by Airport Chart:**
- Click the chart icon
- Select "Filter"
- Result: Clicking an airline filters airport data

**With Delay by Departure Hour Chart:**
- Click the chart icon
- Select "Filter"
- Result: Clicking an airline filters hour patterns

**With Delay Reasons Chart:**
- Click the chart icon
- Select "Filter"
- Result: Clicking an airline filters delay reasons

**With Flight Status Chart:**
- Click the chart icon
- Select "Filter"
- Result: Clicking an airline filters status distribution

**With Top Routes Table:**
- Click the table icon
- Select "Filter"
- Result: Clicking an airline filters routes

**With Aircraft Performance Chart:**
- Click the chart icon
- Select "Filter"
- Result: Clicking an airline filters aircraft data

**With Slicers:**
- Click each slicer icon
- Select "None" (slicers don't need to be filtered by charts)

---

**For Delay by Airport Chart:**

1. Select the "Delay by Airport" bar chart
2. Click "Edit interactions"
3. Configure similarly:
   - Filter KPI Cards
   - Filter Delay by Airline Chart
   - Filter Delay by Departure Hour Chart
   - Filter Delay Reasons Chart
   - Filter Flight Status Chart
   - Filter Top Routes Table
   - Filter Aircraft Performance Chart
   - None for slicers

---

**For Delay by Departure Hour Chart:**

1. Select the "Delay by Departure Hour" line chart
2. Click "Edit interactions"
3. Configure:
   - Filter KPI Cards
   - Filter Delay by Airline Chart
   - Filter Delay by Airport Chart
   - Filter Delay Reasons Chart
   - Filter Flight Status Chart
   - Filter Top Routes Table
   - Filter Aircraft Performance Chart
   - None for slicers

---

**For Delay Reasons Donut Chart:**

1. Select the "Delay Reasons" donut chart
2. Click "Edit interactions"
3. Configure:
   - Filter KPI Cards
   - Filter Delay by Airline Chart
   - Filter Delay by Airport Chart
   - Filter Delay by Departure Hour Chart
   - Filter Flight Status Chart
   - Filter Top Routes Table
   - Filter Aircraft Performance Chart
   - None for slicers

---

**For Flight Status Stacked Bar Chart:**

1. Select the "Flight Status" stacked bar chart
2. Click "Edit interactions"
3. Configure:
   - Filter KPI Cards
   - Filter Delay by Airline Chart
   - Filter Delay by Airport Chart
   - Filter Delay by Departure Hour Chart
   - Filter Delay Reasons Chart
   - Filter Top Routes Table
   - Filter Aircraft Performance Chart
   - None for slicers

---

**For Top Routes Table:**

1. Select the "Top Routes" table
2. Click "Edit interactions"
3. Configure:
   - Filter KPI Cards
   - Filter Delay by Airline Chart
   - Filter Delay by Airport Chart
   - Filter Delay by Departure Hour Chart
   - Filter Delay Reasons Chart
   - Filter Flight Status Chart
   - Filter Aircraft Performance Chart
   - None for slicers

---

**For Aircraft Performance Chart:**

1. Select the "Aircraft Performance" bar chart
2. Click "Edit interactions"
3. Configure:
   - Filter KPI Cards
   - Filter Delay by Airline Chart
   - Filter Delay by Airport Chart
   - Filter Delay by Departure Hour Chart
   - Filter Delay Reasons Chart
   - Filter Flight Status Chart
   - Filter Top Routes Table
   - None for slicers

---

#### **Step 3: Configure KPI Card Interactions**

**For All KPI Cards:**

1. Select each KPI card
2. Click "Edit interactions"
3. Configure with charts:
   - Click each chart icon
   - Select "None" (KPIs don't filter charts)
   - KPIs are display-only, not interactive

**Rationale:** KPI cards show summary metrics and shouldn't filter other visuals.

---

### **Interaction Best Practices**

**Cross-Filter vs Cross-Highlight:**
- **Use Filter:** When you want to reduce data to selected items
- **Use Highlight:** When you want to keep context but emphasize selection
- **Recommendation:** Use "Filter" for most interactions in this dashboard

**Interaction Direction:**
- **Slicers → Charts:** Filter (slicers control the view)
- **Charts → Charts:** Filter (enable drill-down analysis)
- **Charts → KPIs:** Filter (KPIs update to reflect selection)
- **KPIs → Charts:** None (KPIs are display-only)

**Performance Considerations:**
- Too many cross-filters can slow performance
- Consider using "Highlight" for complex interactions
- Test performance after configuring all interactions

---

## 3. Custom Tooltip Page

### **Tooltip Page Overview**

Create a dedicated tooltip page that displays detailed information when hovering over visuals. This provides richer context than default tooltips.

### **Step 1: Create Tooltip Page**

1. **Add New Page**
   - Click "+" at bottom of report
   - Name: "Tooltip Page"
   - Page size: 320px × 240px (tooltip size)

2. **Configure Page Settings**
   - Page size: Custom
   - Width: 320px
   - Height: 240px
   - Background: #ffffff
   - Page view: Actual size

3. **Set as Tooltip Page**
   - Select the page
   - In Format pane → Page information
   - Set "Tooltip" to ON
   - This enables it as a custom tooltip

---

### **Step 2: Design Tooltip Layout**

**Layout Structure (320px × 240px):**

```
┌─────────────────────────────────────┐
│  Header Section (60px)              │
│  Airline Name                       │
│  Icon + Label                      │
├─────────────────────────────────────┤
│  Metrics Section (100px)            │
│  Avg Delay: 12.5 min                │
│  Flight Count: 1,234                │
│  Delay Rate: 85.5%                  │
├─────────────────────────────────────┤
│  Details Section (60px)             │
│  Top Route: ORD → LAX               │
│  Top Reason: Weather                │
├─────────────────────────────────────┤
│  Footer Section (20px)              │
│  Click for details                 │
└─────────────────────────────────────┘
```

---

### **Step 3: Add Tooltip Visuals**

#### **Header Section**

**1. Airline Name Card**
- **Type:** Card visual
- **Field:** Selected Airline (use field parameter)
- **Position:** Top-left
- **Size:** 200px × 40px
- **Font:** 16 pt, Bold, #343a40
- **Background:** Transparent

**2. Airline Icon**
- **Type:** Image visual (optional)
- **Position:** Top-right
- **Size:** 40px × 40px
- **Image:** Airline logo or generic airplane icon

---

#### **Metrics Section**

**1. Average Delay Card**
- **Type:** Multi-row card
- **Fields:**
  - Label: "Avg Delay"
  - Value: `[Avg Delay Minutes]` measure
- **Position:** Left side
- **Size:** 140px × 30px
- **Label Font:** 10 pt, Regular, #6c757d
- **Value Font:** 14 pt, Bold, #0056b3
- **Format:** 1 decimal place

**2. Flight Count Card**
- **Type:** Multi-row card
- **Fields:**
  - Label: "Flights"
  - Value: `[Total Flights]` measure
- **Position:** Middle
- **Size:** 80px × 30px
- **Label Font:** 10 pt, Regular, #6c757d
- **Value Font:** 14 pt, Bold, #343a40
- **Format:** Thousand separator

**3. Delay Rate Card**
- **Type:** Multi-row card
- **Fields:**
  - Label: "Delay Rate"
  - Value: `[Delay Rate]` measure
- **Position:** Right side
- **Size:** 100px × 30px
- **Label Font:** 10 pt, Regular, #6c757d
- **Value Font:** 14 pt, Bold, Status color
- **Format:** Percentage, 1 decimal

---

#### **Details Section**

**1. Top Route Card**
- **Type:** Multi-row card
- **Fields:**
  - Label: "Top Route"
  - Value: Top route measure
- **Position:** Left
- **Size:** 150px × 25px
- **Label Font:** 9 pt, Regular, #6c757d
- **Value Font:** 11 pt, Semi-bold, #343a40

**2. Top Reason Card**
- **Type:** Multi-row card
- **Fields:**
  - Label: "Top Reason"
  - Value: Top delay reason
- **Position:** Right
- **Size:** 150px × 25px
- **Label Font:** 9 pt, Regular, #6c757d
- **Value Font:** 11 pt, Semi-bold, #343a40

---

#### **Footer Section**

**1. Instruction Text**
- **Type:** Text box
- **Content:** "Click for detailed analysis"
- **Position:** Bottom-center
- **Font:** 9 pt, Regular, #6c757d
- **Italic:** ON

---

### **Step 4: Configure Tooltip Page Filters**

**Page-Level Filter:**
- Add filter to show data for selected context
- Use field parameters to pass selected values
- Ensure tooltip shows data for hovered item

---

### **Step 5: Apply Tooltip to Visuals**

**For Delay by Airline Chart:**
1. Select the chart
2. In Format pane → General
3. Set "Tooltip" to "Tooltip Page"
4. Configure tooltip fields:
   - Drag `Airline` to tooltip fields
   - This passes airline context to tooltip

**For Delay by Airport Chart:**
1. Select the chart
2. Set "Tooltip" to "Tooltip Page"
3. Configure tooltip fields:
   - Drag `Origin` to tooltip fields

**For Delay by Departure Hour Chart:**
1. Select the chart
2. Set "Tooltip" to "Tooltip Page"
3. Configure tooltip fields:
   - Drag `DepartureHour` to tooltip fields

**For Delay Reasons Chart:**
1. Select the chart
2. Set "Tooltip" to "Tooltip Page"
3. Configure tooltip fields:
   - Drag `DelayReason` to tooltip fields

**For Aircraft Performance Chart:**
1. Select the chart
2. Set "Tooltip" to "Tooltip Page"
3. Configure tooltip fields:
   - Drag `AircraftType` to tooltip fields

**For Top Routes Table:**
1. Select the table
2. Set "Tooltip" to "Tooltip Page"
3. Configure tooltip fields:
   - Drag `Route` to tooltip fields

---

### **Tooltip Page Styling**

**Background:**
- Color: #ffffff
- Border: 1px solid #e9ecef
- Border Radius: 8px
- Shadow: Subtle drop shadow

**Spacing:**
- Padding: 12px around all content
- Gap: 8px between sections
- Consistent alignment

**Typography:**
- Font: Segoe UI
- Consistent with main dashboard
- Readable at small size

---

## 4. Report Page Tooltips

### **Default Tooltip Enhancement**

For visuals not using custom tooltips, enhance default tooltips:

#### **Delay by Airline Chart**

**Tooltip Fields:**
1. Airline
2. Average Delay Minutes
3. Flight Count
4. Delay Rate
5. On-Time Rate

**Configuration:**
1. Select chart
2. In Format pane → General
3. Keep "Tooltip" as "Default"
4. In Fields pane → Tooltips
5. Add fields:
   - `Airline`
   - `[Avg Delay Minutes]`
   - `[Total Flights]`
   - `[Delay Rate]`
   - `[On-Time Rate]`

**Tooltip Formatting:**
- Font: 10 pt
- Background: #ffffff
- Border: 1px solid #e9ecef

---

#### **Delay by Airport Chart**

**Tooltip Fields:**
1. Airport Code
2. Average Delay Minutes
3. Flight Count
4. Cancellation Rate
5. Diversion Rate

**Configuration:**
1. Select chart
2. Add tooltip fields:
   - `Origin`
   - `[Avg Delay Minutes]`
   - `[Total Flights]`
   - `[Cancellation Rate]`
   - `[Diversion Rate]`

---

#### **Delay by Departure Hour Chart**

**Tooltip Fields:**
1. Hour
2. Average Delay Minutes
3. Flight Count
4. Delay Rate
5. Peak/Off-Peak indicator

**Configuration:**
1. Select chart
2. Add tooltip fields:
   - `DepartureHour`
   - `[Avg Delay Minutes]`
   - `[Total Flights]`
   - `[Delay Rate]`
   - Calculated field for peak hours

---

#### **Delay Reasons Donut Chart**

**Tooltip Fields:**
1. Delay Reason
2. Count
3. Percentage
4. Average Delay for this reason
5. Severity level

**Configuration:**
1. Select donut chart
2. Add tooltip fields:
   - `DelayReason`
   - `FlightID` (Count)
   - Percentage measure
   - `[Avg Delay Minutes]`
   - Severity category

---

#### **Flight Status Stacked Bar Chart**

**Tooltip Fields:**
1. Airline
2. Flight Status
3. Count
4. Percentage of total
5. Average delay for this status

**Configuration:**
1. Select stacked bar chart
2. Add tooltip fields:
   - `Airline`
   - `Flight Status`
   - `FlightID` (Count)
   - Percentage measure
   - `[Avg Delay Minutes]`

---

#### **Top Routes Table**

**Tooltip Fields:**
1. Route
2. Total Flights
3. Average Delay
4. On-Time Rate
5. Cancellation Rate

**Configuration:**
1. Select table
2. Add tooltip fields:
   - `Route`
   - `FlightID` (Count)
   - `[Avg Delay Minutes]`
   - `[On-Time Rate]`
   - `[Cancellation Rate]`

---

#### **Aircraft Performance Chart**

**Tooltip Fields:**
1. Aircraft Type
2. Manufacturer
3. Average Delay
4. Flight Count
5. Capacity (if available)

**Configuration:**
1. Select chart
2. Add tooltip fields:
   - `AircraftType`
   - Manufacturer field
   - `[Avg Delay Minutes]`
   - `[Total Flights]`
   - Capacity measure

---

### **Tooltip Formatting Standards**

**All Tooltips:**
- **Font:** Segoe UI, 10 pt
- **Background:** #ffffff
- **Border:** 1px solid #e9ecef
- **Border Radius:** 4px
- **Padding:** 8px
- **Max Width:** 300px

**Number Formatting:**
- **Delay Minutes:** 1 decimal
- **Percentages:** 1 decimal with "%"
- **Counts:** Thousand separator
- **Rates:** Percentage format

**Field Order:**
1. Category/Identifier
2. Primary metric
3. Secondary metrics
4. Contextual information

---

## 5. Drill-Down Configuration

### **Drill-Down Overview**

Enable drill-down on visuals that support hierarchical data to allow users to explore data at different levels of detail.

---

### **Drill-Down 1: Delay by Airline Chart**

**Hierarchy:**
- Level 1: Airline
- Level 2: Aircraft Type
- Level 3: Delay Reason

**Configuration:**

1. **Add Hierarchy to Axis**
   - Select "Delay by Airline" chart
   - In Fields pane → Axis
   - Add fields in drill-down order:
     - `Airline`
     - `AircraftType`
     - `DelayReason`

2. **Enable Drill-Down**
   - In Format pane → General
   - Set "Drill-down" to ON
   - Drill icon appears in top-left of chart

3. **Configure Drill-Down Behavior**
   - Click drill-down icon to enable
   - Click on airline bar to drill to aircraft types
   - Click again to drill to delay reasons
   - Use "Drill Up" button to return

4. **Add Drill-Down Buttons**
   - In Format pane → Buttons
   - Add "Drill down" button
   - Add "Drill up" button
   - Position: Top-right of chart

**Drill-Down Path:**
```
Airline → Aircraft Type → Delay Reason
United → Boeing 737 → Weather
United → Boeing 737 → Maintenance
United → Airbus A320 → Weather
```

---

### **Drill-Down 2: Delay by Airport Chart**

**Hierarchy:**
- Level 1: Airport
- Level 2: Airline
- Level 3: Route

**Configuration:**

1. **Add Hierarchy to Axis**
   - Select "Delay by Airport" chart
   - Add fields to axis:
     - `Origin`
     - `Airline`
     - `Route` (calculated column)

2. **Enable Drill-Down**
   - Set "Drill-down" to ON
   - Drill icon appears

3. **Configure Behavior**
   - Click airport to see airlines
   - Click airline to see routes
   - Use drill-up to return

**Drill-Down Path:**
```
Airport → Airline → Route
ORD → United → ORD → LAX
ORD → United → ORD → SFO
ORD → Delta → ORD → ATL
```

---

### **Drill-Down 3: Top Routes Table**

**Hierarchy:**
- Level 1: Route
- Level 2: Airline
- Level 3: Aircraft Type

**Configuration:**

1. **Add Hierarchy**
   - Select "Top Routes" table
   - Add fields in order:
     - `Route`
     - `Airline`
     - `AircraftType`

2. **Enable Drill-Down**
   - Set "Drill-down" to ON
   - Drill icon appears

3. **Configure Behavior**
   - Click route to see airlines
   - Click airline to see aircraft types
   - Use drill-up to return

**Drill-Down Path:**
```
Route → Airline → Aircraft Type
ORD → LAX → United → Boeing 737
ORD → LAX → Delta → Airbus A320
```

---

### **Drill-Down 4: Delay by Departure Hour**

**Hierarchy:**
- Level 1: Hour
- Level 2: Time Period
- Level 3: Airline

**Configuration:**

1. **Add Hierarchy**
   - Select "Delay by Departure Hour" chart
   - Add fields:
     - `DepartureHour`
     - `DepartureTimePeriod` (calculated column)
     - `Airline`

2. **Enable Drill-Down**
   - Set "Drill-down" to ON
   - Drill icon appears

3. **Configure Behavior**
   - Click hour to see time periods
   - Click time period to see airlines
   - Use drill-up to return

**Drill-Down Path:**
```
Hour → Time Period → Airline
8 AM → Morning → United
8 AM → Morning → Delta
```

---

### **Drill-Down Best Practices**

**Visual Indicators:**
- Show drill-down icon when drill is enabled
- Use consistent drill-down behavior
- Provide clear drill-up options

**Performance:**
- Limit drill-down depth to 3 levels
- Test performance at each level
- Consider using bookmarks for complex drill paths

**User Experience:**
- Provide context at each level
- Show breadcrumb navigation
- Allow easy return to top level

**Drill-Down Buttons:**
- Add "Drill down" button for explicit control
- Add "Drill up" button for navigation
- Add "Expand all down" for quick overview

---

## 6. Bookmarks Configuration

### **Bookmark Overview**

Bookmarks save specific view states of the dashboard, allowing users to quickly switch between different perspectives or filtered views.

---

### **Bookmark 1: Default View**

**Purpose:** Reset dashboard to initial state

**Configuration:**

1. **Set Dashboard State**
   - Clear all slicer selections (All selected)
   - Reset all drill-downs to top level
   - Clear all visual selections
   - Ensure all visuals are visible

2. **Create Bookmark**
   - View tab → Bookmarks → Add
   - Name: "Default View"
   - Description: "Initial dashboard state with all data"

3. **Bookmark Options**
   - Data: ON (saves slicer selections)
   - Display: ON (saves visual state)
   - Page: ON (saves current page)
   - All filters: ON

**Use Case:** Reset button to return to default view

---

### **Bookmark 2: High Delay Focus**

**Purpose:** Focus on flights with significant delays

**Configuration:**

1. **Set Dashboard State**
   - Delay Reason slicer: Select "Weather", "Air Traffic Control", "Maintenance"
   - Exclude "No Delay"
   - Clear other slicers

2. **Create Bookmark**
   - View tab → Bookmarks → Add
   - Name: "High Delay Focus"
   - Description: "View only delayed flights (excluding no delay)"

3. **Bookmark Options**
   - Data: ON
   - Display: ON
   - Page: ON
   - All filters: ON

**Use Case:** Quick access to delay analysis

---

### **Bookmark 3: Airline Comparison**

**Purpose:** Compare performance across all airlines

**Configuration:**

1. **Set Dashboard State**
   - Clear all slicer selections
   - Ensure Delay by Airline chart is prominent
   - Set drill-down to top level

2. **Create Bookmark**
   - View tab → Bookmarks → Add
   - Name: "Airline Comparison"
   - Description: "Compare delay performance across all airlines"

3. **Bookmark Options**
   - Data: ON
   - Display: ON
   - Page: ON
   - All filters: ON

**Use Case:** Executive airline performance review

---

### **Bookmark 4: Airport Analysis**

**Purpose:** Focus on airport-specific performance

**Configuration:**

1. **Set Dashboard State**
   - Clear all slicers except Airport
   - Highlight Delay by Airport chart
   - Set drill-down to top level

2. **Create Bookmark**
   - View tab → Bookmarks → Add
   - Name: "Airport Analysis"
   - Description: "Analyze delay performance by airport"

3. **Bookmark Options**
   - Data: ON
   - Display: ON
   - Page: ON
   - All filters: ON

**Use Case:** Operations manager airport review

---

### **Bookmark 5: On-Time Performance**

**Purpose:** Focus on on-time flights and success metrics

**Configuration:**

1. **Set Dashboard State**
   - Delay Reason slicer: Select "No Delay" only
   - Highlight On-Time Flights KPI card
   - Clear other slicers

2. **Create Bookmark**
   - View tab → Bookmarks → Add
   - Name: "On-Time Performance"
   - Description: "Focus on on-time flight performance"

3. **Bookmark Options**
   - Data: ON
   - Display: ON
   - Page: ON
   - All filters: ON

**Use Case:** Positive performance review

---

### **Bookmark 6: Critical Issues**

**Purpose:** Identify and focus on problematic areas

**Configuration:**

1. **Set Dashboard State**
   - Delay Reason slicer: Select "Weather", "Air Traffic Control"
   - Cancelled slicer: Select "True" (if available)
   - Highlight Delayed Flights KPI card

2. **Create Bookmark**
   - View tab → Bookmarks → Add
   - Name: "Critical Issues"
   - Description: "Focus on critical delays and cancellations"

3. **Bookmark Options**
   - Data: ON
   - Display: ON
   - Page: ON
   - All filters: ON

**Use Case:** Problem identification and resolution

---

### **Bookmark Navigation**

**Add Bookmark Navigator:**

1. **Insert Bookmark Navigator**
   - Insert tab → Buttons → Bookmark navigator
   - Position: Top-right of dashboard
   - Style: Horizontal list

2. **Configure Navigator**
   - Select all bookmarks
   - Show: All bookmarks
   - Label: Bookmark names
   - Style: Modern, professional

3. **Navigator Styling**
   - Font: 11 pt, Regular
   - Color: #343a40
   - Selected color: #0056b3
   - Background: Transparent
   - Border: None

---

### **Bookmark Buttons (Alternative)**

**Add Individual Bookmark Buttons:**

1. **Insert Bookmark Buttons**
   - Insert tab → Buttons → Bookmark
   - Select "Default View"
   - Position: Top-right
   - Label: "Reset"

2. **Configure Button**
   - Text: "Reset View"
   - Icon: Refresh icon
   - Action: Bookmark → Default View
   - Style: Button

3. **Repeat for Key Bookmarks**
   - Add "High Delay Focus" button
   - Add "Airline Comparison" button
   - Add "Airport Analysis" button

**Button Styling:**
- Font: 11 pt, Semi-bold
- Color: #ffffff
- Background: #0056b3
- Border Radius: 4px
- Padding: 8px 16px

---

### **Bookmark Best Practices**

**Naming:**
- Use clear, descriptive names
- Keep names short (2-3 words)
- Use consistent naming convention

**Organization:**
- Group related bookmarks
- Order bookmarks logically
- Use most-used bookmarks first

**Performance:**
- Limit to 5-7 bookmarks (avoid clutter)
- Test bookmark restoration
- Ensure bookmarks work correctly

**User Experience:**
- Provide clear labels
- Use icons for visual cues
- Consider bookmark navigator vs buttons

---

## 7. Testing Checklist

### **Slicer Testing**
- [ ] All slicers filter all visuals correctly
- [ ] Multiselect works on all slicers
- [ ] Clear selection works
- [ ] Slicer search functions properly
- [ ] Slicer "Select All" works

### **Visual Interaction Testing**
- [ ] Clicking chart bars filters other visuals
- [ ] Cross-filtering works in both directions
- [ ] KPI cards update when charts are clicked
- [ ] Slicers are not filtered by charts
- [ ] Interactions don't cause performance issues

### **Custom Tooltip Testing**
- [ ] Custom tooltip appears on hover
- [ ] Tooltip shows correct data
- [ ] Tooltip updates for different selections
- [ ] Tooltip formatting is correct
- [ ] Tooltip doesn't overlap visuals

### **Default Tooltip Testing**
- [ ] Default tooltips appear on hover
- [ ] Tooltips show all configured fields
- [ ] Number formatting is correct
- [ ] Tooltips are readable
- [ ] Tooltips don't disappear too quickly

### **Drill-Down Testing**
- [ ] Drill-down icon appears on enabled visuals
- [ ] Drill-down works to next level
- [ ] Drill-up returns to previous level
- [ ] Drill-down path is logical
- [ ] Drill-down doesn't cause errors

### **Bookmark Testing**
- [ ] All bookmarks save correctly
- [ ] Bookmarks restore correct state
- [ ] Bookmark navigator works
- [ ] Bookmark buttons work
- [ ] Bookmarks don't conflict with each other

---

## 8. Final Interactivity Summary

### **Implemented Features**

**Slicers (5):**
- Airline, Origin, Destination, Aircraft Type, Delay Reason
- Dropdown style with multiselect
- Cross-filter all visuals

**Visual Interactions:**
- Charts filter other charts
- Charts filter KPI cards
- Slicers filter all visuals
- KPI cards don't filter (display-only)

**Custom Tooltip Page:**
- Dedicated tooltip page (320px × 240px)
- Shows airline, metrics, details
- Applied to key charts

**Default Tooltips:**
- Enhanced with additional fields
- Consistent formatting
- Applied to all visuals

**Drill-Down (4 visuals):**
- Delay by Airline (3 levels)
- Delay by Airport (3 levels)
- Top Routes (3 levels)
- Delay by Departure Hour (3 levels)

**Bookmarks (6):**
- Default View
- High Delay Focus
- Airline Comparison
- Airport Analysis
- On-Time Performance
- Critical Issues

---

## 9. User Experience Improvements

### **Navigation**
- Bookmark navigator for quick view switching
- Drill-down for hierarchical exploration
- Clear visual indicators for interactivity

### **Discovery**
- Tooltips provide context on hover
- Drill-down reveals deeper insights
- Bookmarks offer curated perspectives

### **Performance**
- Efficient cross-filtering
- Optimized tooltip rendering
- Fast bookmark restoration

### **Accessibility**
- Clear visual indicators
- Keyboard navigation support
- Screen reader compatibility

---

## Summary

This interactivity guide transforms the static dashboard into an interactive, exploratory tool that enables executives to:

- **Filter data** using comprehensive slicers
- **Explore relationships** through cross-filtering
- **Access details** via custom and default tooltips
- **Drill down** into hierarchical data
- **Switch perspectives** using bookmarks

The result is a professional, user-friendly dashboard that supports both high-level monitoring and detailed analysis.
