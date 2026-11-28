# Business Question Mapping Document

**Project:** Flight Delay Intelligence System  
**Document Version:** 2.0  
**Date:** July 14, 2026  
**Purpose:** This document serves as the blueprint for the entire analytics project, mapping business questions to analytical requirements and deliverables.

---

## Executive Overview

| Question ID | Business Question | Business Objective | Stakeholder | SQL Operations Required | Expected Output | Recommended Visualization | Dashboard Page | Priority |
|-------------|-------------------|-------------------|-------------|------------------------|----------------|--------------------------|----------------|----------|
| EQ-001 | What is the overall on-time performance rate across all flights? | Establish baseline performance metric for executive reporting | Executive Leadership | COUNT, CASE WHEN, aggregation | Single percentage metric | KPI Card with breakdown | Executive Summary | High |
| EQ-002 | What is the distribution of flight statuses (early, on-time, delayed)? | Understand overall operational performance breakdown | Executive Leadership | CASE WHEN, COUNT, percentage | Flight status distribution | Donut chart with percentages | Executive Summary | High |
| EQ-003 | Which airlines have the highest and lowest overall performance rates? | Identify best and worst performers for benchmarking | Executive Leadership | GROUP BY airline, COUNT, CASE WHEN | Performance ranking by airline | Bar chart with best/worst highlighting | Executive Summary | High |
| EQ-004 | What are the primary delay causes and their relative frequency? | Understand main drivers of operational issues | Executive Leadership | GROUP BY delay reason, COUNT | Delay cause distribution | Pie chart with callouts | Executive Summary | High |

---

## Airline Performance

| Question ID | Business Question | Business Objective | Stakeholder | SQL Operations Required | Expected Output | Recommended Visualization | Dashboard Page | Priority |
|-------------|-------------------|-------------------|-------------|------------------------|----------------|--------------------------|----------------|----------|
| AP-001 | Which airline has the best on-time performance rate? | Identify top-performing carrier for benchmarking | Airline Management | GROUP BY airline, COUNT, CASE WHEN | Performance rate by airline | Bar chart with benchmark line | Airline Performance | High |
| AP-002 | What is the average delay duration by airline? | Compare delay severity across carriers | Airline Management | GROUP BY airline, AVG | Average delay minutes by airline | Horizontal bar chart | Airline Performance | High |
| AP-003 | How do delay reasons vary by airline? | Understand carrier-specific delay patterns | Airline Management | GROUP BY airline, delay reason, COUNT | Delay reason distribution by airline | Stacked bar chart | Airline Performance | Medium |
| AP-004 | Which airline has the highest percentage of early arrivals? | Identify schedule efficiency leaders | Airline Management | GROUP BY airline, COUNT, CASE WHEN | Early arrival rate by airline | Bar chart | Airline Performance | Medium |
| AP-005 | How does airline performance compare across different origin airports? | Understand airport-specific carrier performance | Airline Management | GROUP BY airline, origin, aggregation | Performance matrix | Heat map | Airline Performance | Low |

---

## Airport Performance

| Question ID | Business Question | Business Objective | Stakeholder | SQL Operations Required | Expected Output | Recommended Visualization | Dashboard Page | Priority |
|-------------|-------------------|-------------------|-------------|------------------------|----------------|--------------------------|----------------|----------|
| AR-001 | Which origin airports have the highest delay rates? | Identify problematic hubs for operational improvements | Airport Operations | GROUP BY origin, COUNT, percentage | Delay rate by origin airport | Bar chart with threshold highlighting | Airport Performance | High |
| AR-002 | Which destination airports have the highest delay rates? | Identify arrival bottlenecks for scheduling | Airport Operations | GROUP BY destination, COUNT, percentage | Delay rate by destination airport | Bar chart | Airport Performance | High |
| AR-003 | What are the busiest airports by flight volume? | Understand traffic distribution for resource allocation | Airport Operations | GROUP BY airport, COUNT | Flight volume by airport | Horizontal bar chart | Airport Performance | Medium |
| AR-004 | How do delay patterns differ between origin and destination airports? | Understand directional delay patterns | Airport Operations | GROUP BY origin, destination, aggregation | Comparative delay metrics | Heat map | Airport Performance | Medium |
| AR-005 | Which origin airports have the highest early arrival rates? | Identify schedule buffer effectiveness by hub | Airport Operations | GROUP BY origin, COUNT, percentage | Early arrival rate by origin | Bar chart | Airport Performance | Low |

---

## Route Analysis

| Question ID | Business Question | Business Objective | Stakeholder | SQL Operations Required | Expected Output | Recommended Visualization | Dashboard Page | Priority |
|-------------|-------------------|-------------------|-------------|------------------------|----------------|--------------------------|----------------|----------|
| RT-001 | Which routes have the highest delay rates? | Identify problematic routes for schedule optimization | Network Planning | GROUP BY origin, destination, COUNT, percentage | Delay rate by route | Heat map or ranked list | Route Analysis | High |
| RT-002 | What is the average delay duration by route? | Compare delay severity across routes | Network Planning | GROUP BY origin, destination, AVG | Average delay by route | Color-coded map or bar chart | Route Analysis | High |
| RT-003 | How does distance affect delay rates? | Understand relationship between route length and delays | Network Planning | GROUP BY distance ranges, COUNT, percentage | Delay rate by distance category | Scatter plot with trend line | Route Analysis | Medium |
| RT-004 | Which routes have the highest early arrival rates? | Identify efficiently operated routes | Network Planning | GROUP BY origin, destination, COUNT, percentage | Early arrival rate by route | Bar chart | Route Analysis | Medium |
| RT-005 | What are the top 10 most reliable routes by on-time performance? | Identify best-performing routes for marketing | Marketing Department | ORDER BY, TOP N, aggregation | Ranked list of routes | Leaderboard | Route Analysis | Low |

---

## Delay Analysis

| Question ID | Business Question | Business Objective | Stakeholder | SQL Operations Required | Expected Output | Recommended Visualization | Dashboard Page | Priority |
|-------------|-------------------|-------------------|-------------|------------------------|----------------|--------------------------|----------------|----------|
| DL-001 | What are the primary causes of flight delays? | Understand root causes for targeted improvements | Operations Management | GROUP BY delay reason, COUNT | Delay frequency by reason | Pie chart or donut chart | Delay Analysis | High |
| DL-002 | Which delay reasons cause the longest average delays? | Prioritize delay reduction efforts by impact | Operations Management | GROUP BY delay reason, AVG | Average delay duration by reason | Bar chart with impact scoring | Delay Analysis | High |
| DL-003 | How are delay minutes distributed across all flights? | Understand delay severity distribution | Operations Management | Histogram buckets, COUNT | Distribution of delay minutes | Histogram with percentiles | Delay Analysis | Medium |
| DL-004 | What percentage of flights arrive early vs on time vs delayed? | Establish overall performance baseline | Executive Leadership | CASE WHEN, COUNT, percentage | Flight status distribution | Stacked bar chart | Delay Analysis | Medium |
| DL-005 | How do delay reasons correlate with delay duration? | Understand which causes create the longest delays | Operations Management | GROUP BY delay reason, aggregation | Delay duration by reason | Box plot by delay reason | Delay Analysis | Low |

---

## Time Analysis

| Question ID | Business Question | Business Objective | Stakeholder | SQL Operations Required | Expected Output | Recommended Visualization | Dashboard Page | Priority |
|-------------|-------------------|-------------------|-------------|------------------------|----------------|--------------------------|----------------|----------|
| TM-001 | What are the peak delay hours during the day? | Identify high-risk time periods for staffing | Operations Management | EXTRACT hour, GROUP BY, COUNT | Delay rate by hour | Line chart or heat map | Time Analysis | High |
| TM-002 | How do early arrival rates vary by hour of day? | Understand schedule buffer effectiveness throughout the day | Schedule Planning | EXTRACT hour, GROUP BY, aggregation | Early arrival rate by hour | Line chart | Time Analysis | Medium |
| TM-003 | What is the relationship between departure time and delay duration? | Optimize departure scheduling | Schedule Planning | GROUP BY departure hour, AVG | Average delay by departure hour | Scatter plot with trend line | Time Analysis | Medium |
| TM-004 | Which departure hours have the highest on-time performance? | Identify optimal departure windows | Schedule Planning | EXTRACT hour, GROUP BY, COUNT, percentage | On-time rate by departure hour | Bar chart with optimal windows highlighted | Time Analysis | Low |

---

## Aircraft & Distance Analysis

| Question ID | Business Question | Business Objective | Stakeholder | SQL Operations Required | Expected Output | Recommended Visualization | Dashboard Page | Priority |
|-------------|-------------------|-------------------|-------------|------------------------|----------------|--------------------------|----------------|----------|
| AC-001 | Which aircraft types have the best on-time performance? | Inform fleet procurement decisions | Fleet Management | GROUP BY aircraft type, COUNT, percentage | Performance rate by aircraft type | Bar chart with benchmark | Aircraft Analysis | Medium |
| AC-002 | How does aircraft type affect delay duration? | Understand performance characteristics by aircraft | Fleet Management | GROUP BY aircraft type, AVG | Average delay by aircraft type | Box plot or bar chart | Aircraft Analysis | Medium |
| AC-003 | What is the relationship between flight distance and delay rates? | Optimize route planning based on distance | Network Planning | GROUP BY distance ranges, COUNT, percentage | Delay rate by distance category | Scatter plot with trend line | Distance Analysis | Medium |
| AC-004 | Which aircraft types are most frequently used on long-distance routes? | Understand fleet utilization patterns | Fleet Management | GROUP BY aircraft type, distance, COUNT | Aircraft usage by distance | Stacked bar chart | Aircraft Analysis | Low |

---

## Summary Statistics

**Total Business Questions:** 24  
**High Priority:** 12  
**Medium Priority:** 9  
**Low Priority:** 3  

**Questions by Category:**
- Executive Overview: 4 questions
- Airline Performance: 5 questions  
- Airport Performance: 5 questions
- Route Analysis: 5 questions
- Delay Analysis: 5 questions
- Time Analysis: 4 questions
- Aircraft & Distance Analysis: 4 questions

## Implementation Notes

1. **SQL Development:** Each question will be translated into optimized SQL queries for the business_queries.sql and advanced_queries.sql files.

2. **Dashboard Structure:** The recommended dashboard pages will guide the development of interactive visualizations in the dashboard module.

3. **Priority Implementation:** High-priority questions will be addressed first in the analysis phase, followed by medium and low priority questions.

4. **Stakeholder Communication:** Results will be tailored to each stakeholder group's specific information needs and decision-making requirements.

5. **Data Limitations:** All analysis will acknowledge the dataset limitations documented in the Data Cleaning Plan, particularly regarding:
   - Single day of data (September 1, 2024) - no trend or seasonal analysis possible
   - Synthetic Cancelled and Diverted flags - questions depending on these fields have been removed
   - Limited airport set (5 origin, 5 destination airports)
   - No cost data - financial impact questions removed

6. **Iterative Refinement:** Additional business questions may be added as analysis reveals new insights or stakeholder requirements evolve.

---

## Changes Made

### Questions Removed

**Executive Overview:**
- **EQ-002:** "What are the total operational costs associated with delays?" 
  - **Reason:** Dataset does not contain cost information. No financial data available to calculate operational costs.

- **EQ-003:** "How has overall flight performance trended over the analysis period?"
  - **Reason:** Dataset contains only one day of data (September 1, 2024). Trend analysis requires historical time series data.

- **EQ-004:** "What are the top 5 most critical performance issues requiring immediate attention?"
  - **Reason:** Too vague and subjective. Replaced with more specific question about delay causes.

**Airline Performance:**
- **AP-003:** "Which airline has the highest cancellation rate?"
  - **Reason:** Depends on synthetic Cancelled field with unrealistic 49.96% cancellation rate. Analysis would produce misleading conclusions.

- **AP-005:** "What is the diversion rate by airline?"
  - **Reason:** Depends on synthetic Diverted field with unrealistic 49.98% diversion rate. Analysis would produce misleading conclusions.

- **AP-006:** "Which airline shows the most consistent performance over time?"
  - **Reason:** Dataset contains only one day of data. Consistency analysis requires historical time series.

**Airport Performance:**
- **AR-004:** "Which airports have the highest cancellation rates?"
  - **Reason:** Depends on synthetic Cancelled field. Analysis would produce misleading conclusions.

- **AR-006:** "Which airports have the most consistent performance?"
  - **Reason:** Dataset contains only one day of data. Consistency analysis requires historical time series.

**Route Analysis:**
- **RT-003:** "Which routes have the highest cancellation rates?"
  - **Reason:** Depends on synthetic Cancelled field. Analysis would produce misleading conclusions.

- **RT-005:** "Which routes are most frequently diverted?"
  - **Reason:** Depends on synthetic Diverted field. Analysis would produce misleading conclusions.

**Delay Analysis:**
- **DL-006:** "What is the distribution of early arrival times?"
  - **Reason:** Overlaps with DL-003 (delay minutes distribution) and DL-004 (flight status distribution). Redundant question.

**Time Analysis:**
- **TM-002:** "How do delay rates vary by day of week?"
  - **Reason:** Dataset contains only one day of data. Day-of-week analysis requires multiple days.

- **TM-003:** "What are the seasonal patterns in flight delays?"
  - **Reason:** Dataset contains only one day of data. Seasonal analysis requires year-round data.

- **TM-004:** "Which time periods have the highest cancellation rates?"
  - **Reason:** Depends on synthetic Cancelled field. Analysis would produce misleading conclusions.

- **TM-006:** "What is the relationship between departure time and delay duration?"
  - **Reason:** Overlaps with TM-003 (departure time vs delay). Redundant question.

**Aircraft & Distance Analysis:**
- **AC-005:** "How does delay performance vary by distance category?"
  - **Reason:** Overlaps with AC-003 (distance vs delay rates). Redundant question.

- **AC-006:** "Are there specific aircraft with consistently poor performance?"
  - **Reason:** Dataset contains only one day of data. Consistency analysis requires historical data. Individual aircraft analysis may not be reliable given synthetic data concerns.

### Questions Added

**Executive Overview:**
- **EQ-002:** "What is the distribution of flight statuses (early, on-time, delayed)?"
  - **Reason:** Provides clear baseline performance breakdown that can be answered with available data.

- **EQ-004:** "What are the primary delay causes and their relative frequency?"
  - **Reason:** Specific, actionable question that provides executive-level insight into main operational issues.

**Airline Performance:**
- **AP-004:** "Which airline has the highest percentage of early arrivals?"
  - **Reason:** Provides insight into schedule efficiency that can be answered with available data.

- **AP-005:** "How does airline performance compare across different origin airports?"
  - **Reason:** Provides airport-specific carrier performance analysis using available data.

**Airport Performance:**
- **AR-005:** "Which origin airports have the highest early arrival rates?"
  - **Reason:** Provides insight into schedule buffer effectiveness by hub using available data.

**Route Analysis:**
- **RT-004:** "Which routes have the highest early arrival rates?"
  - **Reason:** Identifies efficiently operated routes using available data.

**Time Analysis:**
- **TM-002:** "How do early arrival rates vary by hour of day?"
  - **Reason:** Provides insight into schedule buffer effectiveness throughout the day using available data.

- **TM-004:** "Which departure hours have the highest on-time performance?"
  - **Reason:** Identifies optimal departure windows for scheduling using available data.

### Summary of Changes

- **Questions Removed:** 16
- **Questions Added:** 8
- **Net Reduction:** 8 questions (from 30 to 24)
- **Primary Reasons for Removal:** 
  - Dependence on synthetic Cancelled/Diverted fields (6 questions)
  - Requirement for historical/trend data with only single-day dataset (5 questions)
  - Missing cost data (1 question)
  - Redundancy/overlap (4 questions)
- **Focus Shift:** Questions now focus on analyzable aspects of the single-day dataset (delay patterns, time-of-day analysis, route performance) while avoiding misleading synthetic fields and impossible trend analysis.
