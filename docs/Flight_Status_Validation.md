# Flight Status Validation Report
**Generated:** 2026-07-14 11:35:25
**Dataset:** flight_delays.csv
**Total Rows:** 1,747,627

## 1. Cancelled vs DelayReason
### Cross-Tabulation (Counts)
DelayReason  Air Traffic Control  Maintenance  Weather      All
Cancelled                                                      
False                     213500       213600   213323   640423
True                      212988       212568   212775   638331
All                       426488       426168   426098  1278754

### Cross-Tabulation (Percentages by Cancelled Status)
DelayReason  Air Traffic Control  Maintenance  Weather
Cancelled                                             
False                      33.34        33.35    33.31
True                       33.37        33.30    33.33

### Analysis
- **Cancelled flights with DelayReason:** 638,331 (73.10% of cancelled flights)
- **Total cancelled flights:** 873,193

## 2. Diverted vs DelayReason
### Cross-Tabulation (Counts)
DelayReason  Air Traffic Control  Maintenance  Weather      All
Diverted                                                       
False                     213544       212835   213116   639495
True                      212944       213333   212982   639259
All                       426488       426168   426098  1278754

### Cross-Tabulation (Percentages by Diverted Status)
DelayReason  Air Traffic Control  Maintenance  Weather
Diverted                                              
False                      33.39        33.28    33.33
True                       33.31        33.37    33.32

### Analysis
- **Diverted flights with DelayReason:** 639,259 (73.19% of diverted flights)
- **Total diverted flights:** 873,393

## 3. Cancelled vs Diverted
### Cross-Tabulation (Counts)
Diverted    False    True      All
Cancelled                         
False      437851  436583   874434
True       436383  436810   873193
All        874234  873393  1747627

### Cross-Tabulation (Percentages)
Diverted   False  True 
Cancelled              
False      25.05  24.98
True       24.97  24.99

### Analysis
- **Both Cancelled and Diverted:** 436,810 (24.99% of total flights)

## 4. Cancelled vs DelayMinutes
### Cross-Tabulation (Counts)
DelayMinutes_Category  Early (<0)  On Time (0)  Delayed (>0)      All
Cancelled                                                            
False                      212577        21434        640423   874434
True                       213572        21290        638331   873193
All                        426149        42724       1278754  1747627

### Cross-Tabulation (Percentages by Cancelled Status)
DelayMinutes_Category  Early (<0)  On Time (0)  Delayed (>0)
Cancelled                                                   
False                       24.31         2.45         73.24
True                        24.46         2.44         73.10

### DelayMinutes Statistics by Cancelled Status
**Cancelled Flights:**
- Mean: 10.00
- Median: 10.00
- Min: -10.00
- Max: 30.00

**Not Cancelled Flights:**
- Mean: 10.00
- Median: 10.00
- Min: -10.00
- Max: 30.00

## 5. Diverted vs DelayMinutes
### Cross-Tabulation (Counts)
DelayMinutes_Category  Early (<0)  On Time (0)  Delayed (>0)      All
Diverted                                                             
False                      213561        21178        639495   874234
True                       212588        21546        639259   873393
All                        426149        42724       1278754  1747627

### Cross-Tabulation (Percentages by Diverted Status)
DelayMinutes_Category  Early (<0)  On Time (0)  Delayed (>0)
Diverted                                                    
False                       24.43         2.42         73.15
True                        24.34         2.47         73.19

### DelayMinutes Statistics by Diverted Status
**Diverted Flights:**
- Mean: 10.01
- Median: 10.00
- Min: -10.00
- Max: 30.00

**Not Diverted Flights:**
- Mean: 9.99
- Median: 10.00
- Min: -10.00
- Max: 30.00

## 6. Logical Consistency Analysis
### Potential Issues Identified

**Issue 1: Cancelled flights with DelayReason**
- Count: 638,331
- Assessment: LOGICAL INCONSISTENCY
- Explanation: Cancelled flights typically don't have delay reasons since they don't operate. These flights should not have delay reasons assigned.

**Issue 2: Diverted flights with DelayReason**
- Count: 639,259
- Assessment: POTENTIAL ISSUE
- Explanation: Diverted flights may have delay reasons (weather, ATC) that caused the diversion, but this depends on business logic.

**Issue 3: Both Cancelled and Diverted**
- Count: 436,810
- Assessment: LOGICAL INCONSISTENCY
- Explanation: A flight cannot be both cancelled and diverted. These are mutually exclusive states.

**Issue 4: Cancelled flights with positive delays**
- Count: 638,331
- Assessment: LOGICAL INCONSISTENCY
- Explanation: Cancelled flights should not have positive delay minutes since they don't operate.

**Issue 5: Diverted flights with negative delays**
- Count: 212,588
- Assessment: POTENTIAL ISSUE
- Explanation: Diverted flights typically experience delays, not early arrivals. Negative delays may indicate data issues.

## 7. Realism Assessment for Airline Operations

### Cancelled Flights
- **Cancellation Rate:** 49.96%
- **Industry Typical:** 1-3%
- **Assessment:** UNUSUAL
- **Note:** Higher than typical industry rates, may indicate data issues or specific operational conditions

### Diverted Flights
- **Diversion Rate:** 49.98%
- **Industry Typical:** 0.1-0.5%
- **Assessment:** UNUSUAL
- **Note:** Higher than typical industry rates, may indicate data issues or specific operational conditions

### Delay Distribution
- **Delay Rate:** 73.17%
- **Industry Typical:** 15-25%
- **Assessment:** UNUSUAL

### Early Arrival Distribution
- **Early Arrival Rate:** 24.38%
- **Industry Typical:** 10-20%
- **Assessment:** REALISTIC

## 8. Overall Assessment

**Overall Status: MINOR ISSUES DETECTED**

The data contains some potential issues that should be reviewed but may not require immediate cleaning.