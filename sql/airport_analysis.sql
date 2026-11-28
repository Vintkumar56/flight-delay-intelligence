/*
=========================================================
Flight Delay Intelligence System

Module:
Airport Analysis

Purpose:
Provides airport-level performance metrics and comparisons.

Author:
Vinit Kumar

Dataset:
flight_delays_cleaned

=========================================================
*/

-- ---------------------------------------------------------
-- QUESTION AR-001
-- ---------------------------------------------------------

-- Business Question:
-- Which origin airport has the highest average delay?
--
-- Analyzes only delayed flights (DelayMinutes > 0) to identify
-- origin airports with the worst delay performance.
--
-- Returns origin airport, number of delayed flights, average delay minutes,
-- minimum delay, and maximum delay. Ordered by average delay ascending.

SELECT 
    Origin AS origin_airport,
    COUNT(*) AS number_of_delayed_flights,
    ROUND(AVG(DelayMinutes), 2) AS average_delay_minutes,
    MIN(DelayMinutes) AS minimum_delay,
    MAX(DelayMinutes) AS maximum_delay
FROM 
    flight_delays_cleaned
WHERE 
    DelayMinutes > 0
GROUP BY 
    Origin
ORDER BY 
    average_delay_minutes ASC;

/*
Business Insight
(To be completed after execution)

Business Recommendation
(To be completed after interpretation)

Expected Dashboard Visual
(To be completed after interpretation)
*/

-- ---------------------------------------------------------
-- QUESTION AR-002
-- ---------------------------------------------------------

-- Business Question:
-- Which destination airport has the highest average delay?
--
-- Analyzes only delayed flights (DelayMinutes > 0) to identify
-- destination airports with the worst delay performance.
--
-- Returns destination airport, number of delayed flights, average delay minutes,
-- minimum delay, and maximum delay. Ordered by average delay ascending.

SELECT 
    Destination AS destination_airport,
    COUNT(*) AS number_of_delayed_flights,
    ROUND(AVG(DelayMinutes), 2) AS average_delay_minutes,
    MIN(DelayMinutes) AS minimum_delay,
    MAX(DelayMinutes) AS maximum_delay
FROM 
    flight_delays_cleaned
WHERE 
    DelayMinutes > 0
GROUP BY 
    Destination
ORDER BY 
    average_delay_minutes ASC;

/*
Business Insight
(To be completed after execution)

Business Recommendation
(To be completed after interpretation)

Expected Dashboard Visual
(To be completed after interpretation)
*/

-- ---------------------------------------------------------
-- QUESTION AR-003
-- ---------------------------------------------------------

-- Business Question:
-- Which origin airport handles the most flights?
--
-- Returns the total flight count for each origin airport and
-- their percentage of total flights in the dataset.
-- Ordered by total flight count descending.

WITH origin_counts AS (
    SELECT 
        Origin,
        COUNT(*) AS total_flight_count
    FROM 
        flight_delays_cleaned
    GROUP BY 
        Origin
),
grand_total AS (
    SELECT COUNT(*) AS total_flights FROM flight_delays_cleaned
)
SELECT 
    oc.Origin AS origin_airport,
    oc.total_flight_count AS total_flight_count,
    ROUND((oc.total_flight_count * 100.0 / gt.total_flights), 2) AS percentage_of_total_flights
FROM 
    origin_counts oc
CROSS JOIN 
    grand_total gt
ORDER BY 
    oc.total_flight_count DESC;

/*
Business Insight
(To be completed after execution)

Business Recommendation
(To be completed after interpretation)

Expected Dashboard Visual
(To be completed after interpretation)
*/

-- ---------------------------------------------------------
-- QUESTION AR-004
-- ---------------------------------------------------------

-- Business Question:
-- Which origin airport has the best on-time performance?
--
-- On-time flights are defined as flights with DelayMinutes = 0.
--
-- Returns origin airport, total flights, on-time flights,
-- and on-time percentage. Ordered by on-time percentage descending.

SELECT 
    Origin AS origin_airport,
    COUNT(*) AS total_flights,
    SUM(CASE WHEN DelayMinutes = 0 THEN 1 ELSE 0 END) AS on_time_flights,
    ROUND(
        (SUM(CASE WHEN DelayMinutes = 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 
        2
    ) AS on_time_percentage
FROM 
    flight_delays_cleaned
GROUP BY 
    Origin
ORDER BY 
    on_time_percentage DESC;

/*
Business Insight
(To be completed after execution)

Business Recommendation
(To be completed after interpretation)

Expected Dashboard Visual
(To be completed after interpretation)
*/

-- ---------------------------------------------------------
-- QUESTION AR-005
-- ---------------------------------------------------------

-- Business Question:
-- Which origin airport has the highest percentage of early arrivals?
--
-- Early arrivals are defined as flights with DelayMinutes < 0.
--
-- Returns origin airport, total flights, early arrival count,
-- and early arrival percentage. Ordered by early arrival percentage descending.

SELECT 
    Origin AS origin_airport,
    COUNT(*) AS total_flights,
    SUM(CASE WHEN DelayMinutes < 0 THEN 1 ELSE 0 END) AS early_arrival_count,
    ROUND(
        (SUM(CASE WHEN DelayMinutes < 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 
        2
    ) AS early_arrival_percentage
FROM 
    flight_delays_cleaned
GROUP BY 
    Origin
ORDER BY 
    early_arrival_percentage DESC;

/*
Business Insight
(To be completed after execution)

Business Recommendation
(To be completed after interpretation)

Expected Dashboard Visual
(To be completed after interpretation)
*/
