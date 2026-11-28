/*
=========================================================
Flight Delay Intelligence System

Module:
Delay Intelligence

Purpose:
Provides comprehensive delay analysis and executive insights.

Author:
Vinit Kumar

Dataset:
flight_delays_cleaned

=========================================================
*/

-- ---------------------------------------------------------
-- QUESTION DI-001
-- ---------------------------------------------------------

-- Business Question:
-- Which delay reason contributes the highest total delay minutes?
--
-- Analyzes only delayed flights (DelayMinutes > 0) to identify
-- delay reasons with the highest cumulative delay impact.
--
-- Returns delay reason, number of delayed flights, total delay minutes,
-- and average delay minutes. Ordered by total delay minutes descending.

SELECT 
    DelayReason AS delay_reason,
    COUNT(*) AS number_of_delayed_flights,
    SUM(DelayMinutes) AS total_delay_minutes,
    ROUND(AVG(DelayMinutes), 2) AS average_delay_minutes
FROM 
    flight_delays_cleaned
WHERE 
    DelayMinutes > 0
GROUP BY 
    DelayReason
ORDER BY 
    total_delay_minutes DESC;

/*
Business Insight
(To be completed after execution)

Business Recommendation
(To be completed after interpretation)

Expected Dashboard Visual
(To be completed after interpretation)
*/

-- ---------------------------------------------------------
-- QUESTION DI-002
-- ---------------------------------------------------------

-- Business Question:
-- What percentage of delayed flights is attributed to each delay reason?
--
-- Analyzes only delayed flights (DelayMinutes > 0) to determine
-- the distribution of delay reasons across all delayed flights.
--
-- Returns delay reason, number of delayed flights, and percentage
-- of total delayed flights. Ordered by number of delayed flights descending.

WITH delay_reason_counts AS (
    SELECT 
        DelayReason,
        COUNT(*) AS number_of_delayed_flights
    FROM 
        flight_delays_cleaned
    WHERE 
        DelayMinutes > 0
    GROUP BY 
        DelayReason
),
total_delayed AS (
    SELECT COUNT(*) AS total FROM flight_delays_cleaned WHERE DelayMinutes > 0
)
SELECT 
    drc.DelayReason AS delay_reason,
    drc.number_of_delayed_flights AS number_of_delayed_flights,
    ROUND((drc.number_of_delayed_flights * 100.0 / td.total), 2) AS percentage_of_delayed_flights
FROM 
    delay_reason_counts drc
CROSS JOIN 
    total_delayed td
ORDER BY 
    drc.number_of_delayed_flights DESC;

/*
Business Insight
(To be completed after execution)

Business Recommendation
(To be completed after interpretation)

Expected Dashboard Visual
(To be completed after interpretation)
*/

-- ---------------------------------------------------------
-- QUESTION DI-003
-- ---------------------------------------------------------

-- Business Question:
-- Which delay reason has the highest average delay?
--
-- Analyzes only delayed flights (DelayMinutes > 0) to identify
-- delay reasons with the longest average delay duration.
--
-- Returns delay reason, average delay minutes, minimum delay,
-- and maximum delay. Ordered by average delay descending.

SELECT 
    DelayReason AS delay_reason,
    ROUND(AVG(DelayMinutes), 2) AS average_delay_minutes,
    MIN(DelayMinutes) AS minimum_delay,
    MAX(DelayMinutes) AS maximum_delay
FROM 
    flight_delays_cleaned
WHERE 
    DelayMinutes > 0
GROUP BY 
    DelayReason
ORDER BY 
    average_delay_minutes DESC;

/*
Business Insight
(To be completed after execution)

Business Recommendation
(To be completed after interpretation)

Expected Dashboard Visual
(To be completed after interpretation)
*/

-- ---------------------------------------------------------
-- QUESTION DI-004
-- ---------------------------------------------------------

-- Business Question:
-- What is the severity distribution of delayed flights?
--
-- Classifies delayed flights into severity categories:
-- - 1-10 minutes = Minor Delay
-- - 11-20 minutes = Moderate Delay
-- - 21-30 minutes = Severe Delay
--
-- Returns severity category, flight count, and percentage
-- of delayed flights. Ordered by severity category.

WITH delayed_flights AS (
    SELECT 
        DelayMinutes,
        CASE 
            WHEN DelayMinutes BETWEEN 1 AND 10 THEN 'Minor Delay'
            WHEN DelayMinutes BETWEEN 11 AND 20 THEN 'Moderate Delay'
            WHEN DelayMinutes BETWEEN 21 AND 30 THEN 'Severe Delay'
        END AS severity_category
    FROM 
        flight_delays_cleaned
    WHERE 
        DelayMinutes > 0
),
severity_counts AS (
    SELECT 
        severity_category,
        COUNT(*) AS flight_count
    FROM 
        delayed_flights
    GROUP BY 
        severity_category
),
total_delayed AS (
    SELECT COUNT(*) AS total FROM delayed_flights
)
SELECT 
    sc.severity_category AS severity_category,
    sc.flight_count AS flight_count,
    ROUND((sc.flight_count * 100.0 / td.total), 2) AS percentage_of_delayed_flights
FROM 
    severity_counts sc
CROSS JOIN 
    total_delayed td
ORDER BY 
    sc.severity_category;

/*
Business Insight
(To be completed after execution)

Business Recommendation
(To be completed after interpretation)

Expected Dashboard Visual
(To be completed after interpretation)
*/

-- ---------------------------------------------------------
-- QUESTION DI-005
-- ---------------------------------------------------------

-- Business Question:
-- Provide an executive summary of delays.
--
-- Returns high-level metrics for all delayed flights including
-- total delayed flights, total delay minutes, average delay,
-- and maximum delay.

SELECT 
    COUNT(*) AS total_delayed_flights,
    SUM(DelayMinutes) AS total_delay_minutes,
    ROUND(AVG(DelayMinutes), 2) AS average_delay_minutes,
    MAX(DelayMinutes) AS maximum_delay_minutes
FROM 
    flight_delays_cleaned
WHERE 
    DelayMinutes > 0;

/*
Business Insight
(To be completed after execution)

Business Recommendation
(To be completed after interpretation)

Expected Dashboard Visual
(To be completed after interpretation)
*/
