# Business Question Mapping Document

**Project:** Flight Delay Intelligence System  
**Document Version:** 1.0  
**Date:** July 14, 2026  
**Purpose:** This document serves as the blueprint for the entire analytics project, mapping business questions to analytical requirements and deliverables.

---

## Executive Overview

| Question ID | Business Question | Business Objective | Stakeholder | SQL Operations Required | Expected Output | Recommended Visualization | Dashboard Page | Priority |
|-------------|-------------------|-------------------|-------------|------------------------|----------------|--------------------------|----------------|----------|
| EQ-001 | What is the overall on-time performance rate across all flights? | Establish baseline performance metric for executive reporting | Executive Leadership | COUNT, CASE WHEN, aggregation | Single percentage metric | KPI Card with trend line | Executive Summary | High |
| EQ-002 | What are the total operational costs associated with delays? | Quantify financial impact of delays for budget planning | Finance Department | SUM, aggregation by delay categories | Total cost by delay category | Bar chart with cost breakdown | Executive Summary | High |
| EQ-003 | How has overall flight performance trended over the analysis period? | Identify performance trends for strategic planning | Executive Leadership | GROUP BY date, aggregation | Daily/weekly performance metrics | Line chart with trend analysis | Executive Summary | High |
| EQ-004 | What are the top 5 most critical performance issues requiring immediate attention? | Prioritize improvement initiatives | Operations Management | ORDER BY, TOP N, aggregation | Ranked list of issues | Priority matrix with impact scores | Executive Summary | High |

---

## Airline Performance

| Question ID | Business Question | Business Objective | Stakeholder | SQL Operations Required | Expected Output | Recommended Visualization | Dashboard Page | Priority |
|-------------|-------------------|-------------------|-------------|------------------------|----------------|--------------------------|----------------|----------|
| AP-001 | Which airline has the best on-time performance rate? | Identify top-performing carrier for benchmarking | Airline Management | GROUP BY airline, COUNT, CASE WHEN | Performance rate by airline | Bar chart with benchmark line | Airline Performance | High |
| AP-002 | What is the average delay duration by airline? | Compare delay severity across carriers | Airline Management | GROUP BY airline, AVG | Average delay minutes by airline | Horizontal bar chart | Airline Performance | High |
| AP-003 | Which airline has the highest cancellation rate? | Identify reliability issues by carrier | Airline Management | GROUP BY airline, COUNT, percentage | Cancellation rate by airline | Bar chart with industry benchmark | Airline Performance | High |
| AP-004 | How do delay reasons vary by airline? | Understand carrier-specific delay patterns | Airline Management | GROUP BY airline, delay reason, COUNT | Delay reason distribution by airline | Stacked bar chart | Airline Performance | Medium |
| AP-005 | What is the diversion rate by airline? | Compare operational reliability across carriers | Airline Management | GROUP BY airline, COUNT, percentage | Diversion rate by airline | Bar chart | Airline Performance | Medium |
| AP-006 | Which airline shows the most consistent performance over time? | Identify reliability leaders for partnerships | Airline Management | GROUP BY airline, time period, STD/AVG | Performance variance by airline | Box plot or control chart | Airline Performance | Medium |

---

## Airport Performance

| Question ID | Business Question | Business Objective | Stakeholder | SQL Operations Required | Expected Output | Recommended Visualization | Dashboard Page | Priority |
|-------------|-------------------|-------------------|-------------|------------------------|----------------|--------------------------|----------------|----------|
| AR-001 | Which origin airports have the highest delay rates? | Identify problematic hubs for operational improvements | Airport Operations | GROUP BY origin, COUNT, percentage | Delay rate by origin airport | Bar chart with threshold highlighting | Airport Performance | High |
| AR-002 | Which destination airports have the highest delay rates? | Identify arrival bottlenecks for scheduling | Airport Operations | GROUP BY destination, COUNT, percentage | Delay rate by destination airport | Bar chart | Airport Performance | High |
| AR-003 | What are the busiest airports by flight volume? | Understand traffic distribution for resource allocation | Airport Operations | GROUP BY airport, COUNT | Flight volume by airport | Horizontal bar chart | Airport Performance | Medium |
| AR-004 | Which airports have the highest cancellation rates? | Identify reliability issues at specific airports | Airport Operations | GROUP BY airport, COUNT, percentage | Cancellation rate by airport | Bar chart with industry benchmark | Airport Performance | Medium |
| AR-005 | How do delay patterns differ between origin and destination airports? | Understand directional delay patterns | Airport Operations | GROUP BY origin, destination, aggregation | Comparative delay metrics | Heat map or paired bar chart | Airport Performance | Medium |
| AR-006 | Which airports have the most consistent performance? | Identify reliable hubs for network planning | Airport Operations | GROUP BY airport, time period, STD | Performance variance by airport | Box plot | Airport Performance | Low |

---

## Route Analysis

| Question ID | Business Question | Business Objective | Stakeholder | SQL Operations Required | Expected Output | Recommended Visualization | Dashboard Page | Priority |
|-------------|-------------------|-------------------|-------------|------------------------|----------------|--------------------------|----------------|----------|
| RT-001 | Which routes have the highest delay rates? | Identify problematic routes for schedule optimization | Network Planning | GROUP BY origin, destination, COUNT, percentage | Delay rate by route | Heat map or ranked list | Route Analysis | High |
| RT-002 | What is the average delay duration by route? | Compare delay severity across routes | Network Planning | GROUP BY origin, destination, AVG | Average delay by route | Color-coded map or bar chart | Route Analysis | High |
| RT-003 | Which routes have the highest cancellation rates? | Identify unreliable routes for capacity planning | Network Planning | GROUP BY origin, destination, COUNT, percentage | Cancellation rate by route | Bar chart | Route Analysis | Medium |
| RT-004 | How does distance affect delay rates? | Understand relationship between route length and delays | Network Planning | GROUP BY distance ranges, COUNT, percentage | Delay rate by distance category | Scatter plot with trend line | Route Analysis | Medium |
| RT-005 | Which routes are most frequently diverted? | Identify problematic routes for operational planning | Network Planning | GROUP BY origin, destination, COUNT | Diversion count by route | Bar chart | Route Analysis | Low |
| RT-006 | What are the top 10 most reliable routes? | Identify best-performing routes for marketing | Marketing Department | ORDER BY, TOP N, aggregation | Ranked list of routes | Leaderboard or highlighted map | Route Analysis | Low |

---

## Delay Analysis

| Question ID | Business Question | Business Objective | Stakeholder | SQL Operations Required | Expected Output | Recommended Visualization | Dashboard Page | Priority |
|-------------|-------------------|-------------------|-------------|------------------------|----------------|--------------------------|----------------|----------|
| DL-001 | What are the primary causes of flight delays? | Understand root causes for targeted improvements | Operations Management | GROUP BY delay reason, COUNT | Delay frequency by reason | Pie chart or donut chart | Delay Analysis | High |
| DL-002 | Which delay reasons cause the longest average delays? | Prioritize delay reduction efforts by impact | Operations Management | GROUP BY delay reason, AVG | Average delay duration by reason | Bar chart with impact scoring | Delay Analysis | High |
| DL-003 | How are delay minutes distributed across all flights? | Understand delay severity distribution | Operations Management | Histogram buckets, COUNT | Distribution of delay minutes | Histogram with percentiles | Delay Analysis | Medium |
| DL-004 | What percentage of flights arrive early vs on time vs delayed? | Establish overall performance baseline | Executive Leadership | CASE WHEN, COUNT, percentage | Flight status distribution | Stacked bar chart | Delay Analysis | Medium |
| DL-005 | How do delay reasons correlate with delay duration? | Understand which causes create the longest delays | Operations Management | GROUP BY delay reason, aggregation | Delay duration by reason | Box plot by delay reason | Delay Analysis | Medium |
| DL-006 | What is the distribution of early arrival times? | Understand schedule buffer utilization | Schedule Planning | GROUP BY early arrival ranges, COUNT | Early arrival distribution | Histogram | Delay Analysis | Low |

---

## Time Analysis

| Question ID | Business Question | Business Objective | Stakeholder | SQL Operations Required | Expected Output | Recommended Visualization | Dashboard Page | Priority |
|-------------|-------------------|-------------------|-------------|------------------------|----------------|--------------------------|----------------|----------|
| TM-001 | What are the peak delay hours during the day? | Identify high-risk time periods for staffing | Operations Management | EXTRACT hour, GROUP BY, COUNT | Delay rate by hour | Line chart or heat map | Time Analysis | High |
| TM-002 | How do delay rates vary by day of week? | Understand weekly patterns for scheduling | Schedule Planning | EXTRACT day, GROUP BY, COUNT | Delay rate by day | Bar chart with weekday highlighting | Time Analysis | High |
| TM-003 | What are the seasonal patterns in flight delays? | Identify long-term trends for strategic planning | Executive Leadership | GROUP BY date/season, aggregation | Delay trends over time | Time series line chart | Time Analysis | Medium |
| TM-004 | Which time periods have the highest cancellation rates? | Identify high-risk periods for operations | Operations Management | EXTRACT time period, GROUP BY, COUNT | Cancellation rate by time period | Heat map | Time Analysis | Medium |
| TM-005 | How do early arrival patterns vary by time of day? | Understand schedule buffer effectiveness | Schedule Planning | EXTRACT hour, GROUP BY, aggregation | Early arrival rate by hour | Line chart | Time Analysis | Low |
| TM-006 | What is the relationship between departure time and delay duration? | Optimize departure scheduling | Schedule Planning | GROUP BY departure hour, AVG | Average delay by departure hour | Scatter plot with trend line | Time Analysis | Low |

---

## Aircraft & Distance Analysis

| Question ID | Business Question | Business Objective | Stakeholder | SQL Operations Required | Expected Output | Recommended Visualization | Dashboard Page | Priority |
|-------------|-------------------|-------------------|-------------|------------------------|----------------|--------------------------|----------------|----------|
| AC-001 | Which aircraft types have the best on-time performance? | Inform fleet procurement decisions | Fleet Management | GROUP BY aircraft type, COUNT, percentage | Performance rate by aircraft type | Bar chart with benchmark | Aircraft Analysis | Medium |
| AC-002 | How does aircraft type affect delay duration? | Understand performance characteristics by aircraft | Fleet Management | GROUP BY aircraft type, AVG | Average delay by aircraft type | Box plot or bar chart | Aircraft Analysis | Medium |
| AC-003 | What is the relationship between flight distance and delay rates? | Optimize route planning based on distance | Network Planning | GROUP BY distance ranges, COUNT, percentage | Delay rate by distance category | Scatter plot with trend line | Distance Analysis | Medium |
| AC-004 | Which aircraft types are most frequently used on long-distance routes? | Understand fleet utilization patterns | Fleet Management | GROUP BY aircraft type, distance, COUNT | Aircraft usage by distance | Stacked bar chart | Aircraft Analysis | Low |
| AC-005 | How does delay performance vary by distance category? | Identify distance-related delay patterns | Network Planning | GROUP BY distance ranges, aggregation | Performance metrics by distance | Multi-metric bar chart | Distance Analysis | Low |
| AC-006 | Are there specific aircraft with consistently poor performance? | Identify maintenance or operational issues | Maintenance Department | GROUP BY tail number, aggregation | Performance by individual aircraft | Ranked list or heat map | Aircraft Analysis | Low |

---

## Summary Statistics

**Total Business Questions:** 30  
**High Priority:** 12  
**Medium Priority:** 14  
**Low Priority:** 4  

**Questions by Category:**
- Executive Overview: 4 questions
- Airline Performance: 6 questions  
- Airport Performance: 6 questions
- Route Analysis: 6 questions
- Delay Analysis: 6 questions
- Time Analysis: 6 questions
- Aircraft & Distance Analysis: 6 questions

## Implementation Notes

1. **SQL Development:** Each question will be translated into optimized SQL queries for the business_queries.sql and advanced_queries.sql files.

2. **Dashboard Structure:** The recommended dashboard pages will guide the development of interactive visualizations in the dashboard module.

3. **Priority Implementation:** High-priority questions will be addressed first in the analysis phase, followed by medium and low priority questions.

4. **Stakeholder Communication:** Results will be tailored to each stakeholder group's specific information needs and decision-making requirements.

5. **Data Limitations:** All analysis will acknowledge the dataset limitations documented in the Data Cleaning Plan, particularly regarding the synthetic nature of Cancelled and Diverted flags.

6. **Iterative Refinement:** Additional business questions may be added as analysis reveals new insights or stakeholder requirements evolve.
