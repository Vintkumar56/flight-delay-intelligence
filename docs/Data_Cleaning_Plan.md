# Data Cleaning Plan

## Objective

The purpose of this data cleaning plan is to prepare the flight delays dataset for comprehensive analysis while maintaining data integrity and transparency. The cleaning actions address identified data quality issues, ensure proper data types for analysis, and resolve logical inconsistencies. All cleaning decisions are documented with business justifications to support reproducibility and auditability of the analysis process.

---

## Cleaning Rules

### Rule 1: Convert Datetime Columns to Proper Data Type

**Issue:**
Datetime columns (ScheduledDeparture, ActualDeparture, ScheduledArrival, ActualArrival) are stored as object/string data types instead of datetime objects.

**Investigation Findings:**
- All four datetime columns are currently stored as object type
- 100% of values in these columns are successfully parseable as datetime
- Consistent format: "YYYY-MM-DD HH:MM"
- Date range: September 1, 2024 to September 2, 2024
- No missing values in datetime columns

**Cleaning Decision:**
Convert the following columns from object to datetime data type:
- ScheduledDeparture
- ActualDeparture
- ScheduledArrival
- ActualArrival

**Business Justification:**
Datetime analysis, feature engineering, and time-based visualizations require proper datetime objects. Converting these columns enables:
- Time-based calculations (delay durations, time-of-day analysis)
- Temporal aggregations (hourly, daily patterns)
- Date-based filtering and grouping
- Proper sorting and chronological ordering
- Integration with time series analysis tools

**Expected Impact:**
- Enables all time-based analysis and visualization
- No data loss during conversion
- Improves computational efficiency for datetime operations
- Facilitates feature engineering (hour of day, day of week, etc.)

---

### Rule 2: Handle Missing DelayReason Values

**Issue:**
DelayReason column contains 468,873 missing values (26.83% of total rows).

**Investigation Findings:**
- Missing DelayReason values occur only when DelayMinutes ≤ 0
- 90.89% of missing values are early arrivals (DelayMinutes < 0)
- 9.11% of missing values are on-time flights (DelayMinutes = 0)
- 0% of missing values are delayed flights (DelayMinutes > 0)
- This pattern is logically consistent: flights with no delay have no delay reason

**Cleaning Decision:**
Replace missing DelayReason values with "No Delay" for all rows where DelayReason is currently missing.

**Business Justification:**
Flights that arrived early or on time do not require a delay reason. The missing values represent a logical absence rather than data quality issues. Filling with "No Delay" provides:
- Complete categorical data for analysis
- Clear distinction between delayed flights (with specific reasons) and non-delayed flights
- Consistent handling of all flight statuses
- Transparency about the nature of non-delayed operations

**Expected Impact:**
- Eliminates missing values in DelayReason column
- Enables comprehensive categorical analysis
- Preserves the logical relationship between delay status and delay reason
- No distortion of delay patterns (since no delayed flights are affected)

---

### Rule 3: Preserve Negative DelayMinutes Values

**Issue:**
DelayMinutes contains 426,149 negative values (24.38% of total rows).

**Investigation Findings:**
- Negative values range from -10 to -1 minutes
- Evenly distributed across all negative values
- Represent early arrivals
- No data quality issues detected
- Statistically consistent with early arrival patterns

**Cleaning Decision:**
Keep all negative DelayMinutes values without modification.

**Business Justification:**
Negative values represent early arrivals and are operationally meaningful. Early arrivals are:
- Legitimate operational outcomes
- Important for schedule analysis and buffer time optimization
- Relevant for customer experience metrics
- Valuable for airline performance assessment
- Not data errors but actual operational results

**Expected Impact:**
- Preserves complete operational picture
- Enables analysis of early arrival patterns
- Supports schedule optimization analysis
- Maintains data integrity and accuracy

---

### Rule 4: Preserve Cancelled and Diverted Columns

**Issue:**
Cancelled and Diverted columns show unrealistic distributions and logical inconsistencies when compared to industry standards and operational logic.

**Investigation Findings:**
- Cancellation rate: 49.96% (industry typical: 1-3%)
- Diversion rate: 49.98% (industry typical: 0.1-0.5%)
- 436,810 flights (24.99%) are both Cancelled and Diverted (mutually exclusive states)
- 638,331 cancelled flights have delay reasons assigned
- Cancelled and non-cancelled flights have identical delay distributions
- Distributions appear synthetic rather than operationally realistic

**Cleaning Decision:**
Do NOT modify the Cancelled or Diverted columns.

**Business Justification:**
Although the distributions appear unrealistic and contain logical inconsistencies, these columns are part of the original dataset. The project will document this as a limitation rather than altering the source data because:
- Modifying these columns would require assumptions about correct values
- The underlying data generation process is unknown
- Altering source data could introduce bias
- Transparency about data limitations is preferable to speculative corrections
- Analysis can proceed while acknowledging these limitations

**Expected Impact:**
- Maintains data provenance and integrity
- Ensures reproducibility of analysis
- Allows for transparent documentation of limitations
- Prevents introduction of subjective corrections

---

### Rule 5: Preserve All Rows

**Issue:**
Potential consideration for row removal based on data quality criteria.

**Investigation Findings:**
- No duplicate FlightIDs detected
- No duplicate rows detected
- No invalid airport codes detected
- No invalid distance values detected (all positive)
- No rows with critical data quality issues that would necessitate removal

**Cleaning Decision:**
Do not remove any rows from the dataset.

**Business Justification:**
The dataset contains no rows that meet criteria for removal:
- Unique FlightIDs ensure no duplicate records
- Complete data in critical columns (FlightID, times, locations)
- No invalid or out-of-range values in key fields
- All rows contain potentially valuable information for analysis
- Row removal would reduce sample size without quality justification

**Expected Impact:**
- Maintains maximum sample size for analysis
- Preserves all available information
- Ensures statistical power for analysis
- No loss of potentially valuable insights

---

## Cleaning Summary

| Cleaning Action | Rows Affected | Reason |
|-----------------|---------------|---------|
| Convert datetime columns to datetime type | 1,747,627 rows (4 columns) | Enable time-based analysis and feature engineering |
| Fill missing DelayReason with "No Delay" | 468,873 rows | Logical imputation for non-delayed flights |
| Preserve negative DelayMinutes values | 426,149 rows | Early arrivals are operationally meaningful |
| Preserve Cancelled column | 873,193 rows | Document as limitation rather than modify |
| Preserve Diverted column | 873,393 rows | Document as limitation rather than modify |
| Preserve all rows | 1,747,627 rows | No duplicates or invalid data detected |

---

## Dataset Limitations

This dataset contains several characteristics that suggest it may be synthetic or have significant data quality limitations. These limitations will be acknowledged in the final analysis report rather than addressed through data cleaning:

### Synthetic-Looking Distributions

**Even Category Distributions:**
- Airlines: Nearly equal distribution (~25% each across 4 airlines)
- Delay reasons: Nearly equal distribution (~33% each across 3 reasons)
- Aircraft types: Nearly equal distribution (~33% each across 3 types)
- Cancelled/Diverted flags: Nearly 50/50 split across all combinations

These perfectly even distributions are atypical of real-world operational data and suggest synthetic generation.

### Unrealistic Operational Rates

**Cancellation Rate: 49.96%**
- Industry typical: 1-3%
- This rate is approximately 17-50 times higher than industry standards
- Suggests data generation issues rather than operational reality

**Diversion Rate: 49.98%**
- Industry typical: 0.1-0.5%
- This rate is approximately 100-500 times higher than industry standards
- Extremely unrealistic for normal airline operations

**Delay Rate: 73.17%**
- Industry typical: 15-25%
- This rate is 3-5 times higher than industry standards
- May indicate synthetic data generation parameters

### Logical Inconsistencies

**Mutually Exclusive States:**
- 436,810 flights (24.99%) are both Cancelled and Diverted
- These states should be mutually exclusive in real operations
- Suggests random flag assignment rather than operational logic

**Cancelled Flight Characteristics:**
- 73.10% of cancelled flights have delay reasons assigned
- Cancelled flights with positive delay minutes
- Cancelled flights should not operate and thus cannot have delays

**Diverted Flight Characteristics:**
- 24.34% of diverted flights have negative delays (early arrivals)
- Diverted flights typically experience delays, not early arrivals
- Suggests random assignment rather than operational causality

### Impact on Analysis

These limitations will be addressed in the final analysis by:
- Documenting all identified limitations transparently
- Focusing analysis on relationships that remain valid despite limitations
- Avoiding conclusions that depend on realistic operational rates
- Using the dataset for analytical methodology demonstration rather than operational insights
- Acknowledging that findings may not generalize to real-world airline operations

The dataset remains valuable for:
- Demonstrating data analysis techniques and methodologies
- Practicing data cleaning and quality assessment processes
- Developing analytical workflows and visualizations
- Learning approaches to handling data limitations

However, operational insights and business recommendations should be tempered by the acknowledged limitations of the underlying data.
