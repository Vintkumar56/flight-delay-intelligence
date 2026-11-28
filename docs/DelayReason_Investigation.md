# DelayReason Missing Values Investigation
**Generated:** 2026-07-14 11:32:49
**Dataset:** flight_delays.csv
**Total Rows:** 1,747,627
**Rows with Missing DelayReason:** 468,873 (26.83%)

## 1. DelayMinutes Distribution (Missing DelayReason)
### Summary Statistics
- **Count:** 468,873
- **Mean:** -5.00
- **Median:** -5.00
- **Std Dev:** 3.16
- **Min:** -10.00
- **Max:** 0.00

## 2. DelayMinutes Categories (Missing DelayReason)
- **DelayMinutes < 0 (Early Arrivals):** 426,149 (90.89%)
- **DelayMinutes = 0 (On Time):** 42,724 (9.11%)
- **DelayMinutes > 0 (Delayed):** 0 (0.00%)

### DelayMinutes Value Distribution
| DelayMinutes | Count | Percentage |
|--------------|-------|------------|
| -10 | 42,583 | 9.08% |
| -9 | 42,442 | 9.05% |
| -8 | 42,581 | 9.08% |
| -7 | 42,577 | 9.08% |
| -6 | 42,686 | 9.10% |
| -5 | 42,873 | 9.14% |
| -4 | 42,769 | 9.12% |
| -3 | 42,851 | 9.14% |
| -2 | 42,466 | 9.06% |
| -1 | 42,321 | 9.03% |
| 0 | 42,724 | 9.11% |

## 3. Cancelled Distribution (Missing DelayReason)
- **Cancelled (True):** 234,862 (50.09%)
- **Not Cancelled (False):** 234,011 (49.91%)

### Cancelled vs DelayMinutes Categories
| Cancelled | DelayMinutes Category | Count |
|-----------|---------------------|-------|
| True | < 0 (Early) | 213,572 |
| True | = 0 (On Time) | 21,290 |
| True | > 0 (Delayed) | 0 |
| False | < 0 (Early) | 212,577 |
| False | = 0 (On Time) | 21,434 |
| False | > 0 (Delayed) | 0 |

## 4. Diverted Distribution (Missing DelayReason)
- **Diverted (True):** 234,134 (49.94%)
- **Not Diverted (False):** 234,739 (50.06%)

### Diverted vs DelayMinutes Categories
| Diverted | DelayMinutes Category | Count |
|----------|---------------------|-------|
| True | < 0 (Early) | 212,588 |
| True | = 0 (On Time) | 21,546 |
| True | > 0 (Delayed) | 0 |
| False | < 0 (Early) | 213,561 |
| False | = 0 (On Time) | 21,178 |
| False | > 0 (Delayed) | 0 |

## 5. Combined Status Analysis
### Flights with Both Cancelled and Diverted Flags
- **Both Cancelled and Diverted:** 117,315

## 6. Flights with Positive Delays but Missing DelayReason
- **Count:** 0
- **Percentage of missing DelayReason:** 0.00%
- **Cancelled:** 0 (nan%)
- **Diverted:** 0 (nan%)

## 7. On-Time Flights (DelayMinutes = 0) with Missing DelayReason
- **Count:** 42,724
- **Percentage of missing DelayReason:** 9.11%
- **Cancelled:** 21290 (49.83%)
- **Diverted:** 21546 (50.43%)

## 8. Early Arrivals (DelayMinutes < 0) with Missing DelayReason
- **Count:** 426,149
- **Percentage of missing DelayReason:** 90.89%
- **Cancelled:** 213572 (50.12%)
- **Diverted:** 212588 (49.89%)

## 9. Recommended Handling Strategy
### Analysis Summary
Based on the investigation, the missing DelayReason values follow a clear pattern:

1. **On-Time Flights (DelayMinutes = 0):** These flights have no delay, so DelayReason is logically missing
2. **Early Arrivals (DelayMinutes < 0):** These flights arrived early, so DelayReason is logically missing
3. **Delayed Flights (DelayMinutes > 0):** Some delayed flights also have missing DelayReason, which may indicate:
   - Data entry errors
   - Unknown/unclassified delay reasons
   - System limitations in capturing delay reasons

### Recommended Strategy

**Option 1: Categorical Imputation (RECOMMENDED)**

For rows with missing DelayReason:
- If DelayMinutes <= 0: Fill with 'No Delay' or 'On Time'
- If DelayMinutes > 0: Fill with 'Unknown' or 'Unspecified'

**Rationale:**
- Preserves the distinction between on-time/early flights and delayed flights with unknown reasons
- Maintains data integrity by not making assumptions about actual delay causes
- Allows for separate analysis of known vs unknown delay reasons
- Aligns with business logic (no delay = no delay reason)

**Option 2: Separate Category for All Missing Values**

Fill all missing DelayReason values with 'Unknown'

**Rationale:**
- Simpler implementation
- Consistent handling across all missing values
- May be appropriate if the distinction between on-time and delayed is captured elsewhere

**Option 3: Leave as Missing**

Keep DelayReason as missing (NaN) values

**Rationale:**
- Preserves original data state
- Some analyses may need to distinguish between missing and known values
- May be appropriate for certain statistical methods

### Final Recommendation

**Use Option 1 (Categorical Imputation)** as it provides the most business-logical approach:
- 'No Delay' for flights with DelayMinutes <= 0
- 'Unknown' for flights with DelayMinutes > 0

This approach:
- Aligns with business logic and domain knowledge
- Preserves meaningful distinctions in the data
- Enables comprehensive analysis of all flight categories
- Maintains transparency about data limitations