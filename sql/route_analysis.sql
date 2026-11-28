/*
=========================================================
Flight Delay Intelligence System

Module:
Route Analysis

Purpose:
Provides route-level performance metrics and comparisons.

Author:
Vinit Kumar

Dataset:
flight_delays_cleaned

=========================================================
*/

-- ---------------------------------------------------------
-- QUESTION RT-001
-- ---------------------------------------------------------

-- Business Question:
-- Which origin-destination routes have the highest average delay?
--
-- Analyzes only delayed flights (DelayMinutes > 0) to identify
-- routes with the worst delay performance.
--
-- Returns origin airport, destination airport, total delayed flights,
-- average delay minutes, minimum delay, and maximum delay.
-- Ordered by average delay ascending.

SELECT 
    Origin AS origin_airport,
    Destination AS destination_airport,
    COUNT(*) AS total_delayed_flights,
    ROUND(AVG(DelayMinutes), 2) AS average_delay_minutes,
    MIN(DelayMinutes) AS minimum_delay,
    MAX(DelayMinutes) AS maximum_delay
FROM 
    flight_delays_cleaned
WHERE 
    DelayMinutes > 0
GROUP BY 
    Origin, Destination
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
-- QUESTION RT-002
-- ---------------------------------------------------------

-- Business Question:
-- Which routes carry the highest number of flights?
--
-- Returns the total flight count for each origin-destination route
-- and their percentage of total flights in the dataset.
-- Ordered by total flight count descending.

WITH route_counts AS (
    SELECT 
        Origin,
        Destination,
        COUNT(*) AS total_flight_count
    FROM 
        flight_delays_cleaned
    GROUP BY 
        Origin, Destination
),
grand_total AS (
    SELECT COUNT(*) AS total_flights FROM flight_delays_cleaned
)
SELECT 
    rc.Origin AS origin_airport,
    rc.Destination AS destination_airport,
    rc.total_flight_count AS total_flight_count,
    ROUND((rc.total_flight_count * 100.0 / gt.total_flights), 2) AS percentage_of_total_flights
FROM 
    route_counts rc
CROSS JOIN 
    grand_total gt
ORDER BY 
    rc.total_flight_count DESC;

/*
Business Insight
(To be completed after execution)

Business Recommendation
(To be completed after interpretation)

Expected Dashboard Visual
(To be completed after interpretation)
*/

-- ---------------------------------------------------------
-- QUESTION RT-003
-- ---------------------------------------------------------

-- Business Question:
-- Which routes have the best on-time performance?
--
-- On-time flights are defined as flights with DelayMinutes = 0.
--
-- Returns origin airport, destination airport, total flights,
-- on-time flights, and on-time percentage.
-- Ordered by on-time percentage descending.

SELECT 
    Origin AS origin_airport,
    Destination AS destination_airport,
    COUNT(*) AS total_flights,
    SUM(CASE WHEN DelayMinutes = 0 THEN 1 ELSE 0 END) AS on_time_flights,
    ROUND(
        (SUM(CASE WHEN DelayMinutes = 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 
        2
    ) AS on_time_percentage
FROM 
    flight_delays_cleaned
GROUP BY 
    Origin, Destination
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
-- QUESTION RT-004
-- ---------------------------------------------------------

-- Business Question:
-- Which routes have the highest percentage of early arrivals?
--
-- Early arrivals are defined as flights with DelayMinutes < 0.
--
-- Returns origin airport, destination airport, total flights,
-- early arrival count, and early arrival percentage.
-- Ordered by early arrival percentage descending.

SELECT 
    Origin AS origin_airport,
    Destination AS destination_airport,
    COUNT(*) AS total_flights,
    SUM(CASE WHEN DelayMinutes < 0 THEN 1 ELSE 0 END) AS early_arrival_count,
    ROUND(
        (SUM(CASE WHEN DelayMinutes < 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 
        2
    ) AS early_arrival_percentage
FROM 
    flight_delays_cleaned
GROUP BY 
    Origin, Destination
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

-- ---------------------------------------------------------
-- QUESTION RT-005
-- ---------------------------------------------------------

-- Business Question:
-- Which routes have the highest total delay burden?
--
-- Analyzes only delayed flights (DelayMinutes > 0) to identify
-- routes with the highest cumulative delay impact.
--
-- Returns origin airport, destination airport, number of delayed flights,
-- total delay minutes, and average delay minutes.
-- Ordered by total delay minutes descending.

SELECT 
    Origin AS origin_airport,
    Destination AS destination_airport,
    COUNT(*) AS number_of_delayed_flights,
    SUM(DelayMinutes) AS total_delay_minutes,
    ROUND(AVG(DelayMinutes), 2) AS average_delay_minutes
FROM 
    flight_delays_cleaned
WHERE 
    DelayMinutes > 0
GROUP BY 
    Origin, Destination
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
