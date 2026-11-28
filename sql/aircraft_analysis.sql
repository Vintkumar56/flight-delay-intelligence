/*
=========================================================
Flight Delay Intelligence System

Module:
Aircraft Analysis

Purpose:
Provides aircraft-level performance metrics and comparisons.

Author:
Vinit Kumar

Dataset:
flight_delays_cleaned

=========================================================
*/

-- ---------------------------------------------------------
-- QUESTION AC-001
-- ---------------------------------------------------------

-- Business Question:
-- Which aircraft type has the lowest average delay?
--
-- Analyzes only delayed flights (DelayMinutes > 0) to identify
-- aircraft types with the best delay performance.
--
-- Returns aircraft type, number of delayed flights, average delay minutes,
-- minimum delay, and maximum delay. Ordered by average delay ascending.

SELECT 
    AircraftType AS aircraft_type,
    COUNT(*) AS number_of_delayed_flights,
    ROUND(AVG(DelayMinutes), 2) AS average_delay_minutes,
    MIN(DelayMinutes) AS minimum_delay,
    MAX(DelayMinutes) AS maximum_delay
FROM 
    flight_delays_cleaned
WHERE 
    DelayMinutes > 0
GROUP BY 
    AircraftType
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
-- QUESTION AC-002
-- ---------------------------------------------------------

-- Business Question:
-- Which aircraft type operates the most flights?
--
-- Returns the total flight count for each aircraft type
-- and their percentage of total flights in the dataset.
-- Ordered by total flight count descending.

WITH aircraft_counts AS (
    SELECT 
        AircraftType,
        COUNT(*) AS total_flight_count
    FROM 
        flight_delays_cleaned
    GROUP BY 
        AircraftType
),
grand_total AS (
    SELECT COUNT(*) AS total_flights FROM flight_delays_cleaned
)
SELECT 
    ac.AircraftType AS aircraft_type,
    ac.total_flight_count AS total_flight_count,
    ROUND((ac.total_flight_count * 100.0 / gt.total_flights), 2) AS percentage_of_total_flights
FROM 
    aircraft_counts ac
CROSS JOIN 
    grand_total gt
ORDER BY 
    ac.total_flight_count DESC;

/*
Business Insight
(To be completed after execution)

Business Recommendation
(To be completed after interpretation)

Expected Dashboard Visual
(To be completed after interpretation)
*/

-- ---------------------------------------------------------
-- QUESTION AC-003
-- ---------------------------------------------------------

-- Business Question:
-- Which aircraft type has the best on-time performance?
--
-- On-time flights are defined as flights with DelayMinutes = 0.
--
-- Returns aircraft type, total flights, on-time flights,
-- and on-time percentage. Ordered by on-time percentage descending.

SELECT 
    AircraftType AS aircraft_type,
    COUNT(*) AS total_flights,
    SUM(CASE WHEN DelayMinutes = 0 THEN 1 ELSE 0 END) AS on_time_flights,
    ROUND(
        (SUM(CASE WHEN DelayMinutes = 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 
        2
    ) AS on_time_percentage
FROM 
    flight_delays_cleaned
GROUP BY 
    AircraftType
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
-- QUESTION AC-004
-- ---------------------------------------------------------

-- Business Question:
-- Which aircraft type has the highest early-arrival percentage?
--
-- Early arrivals are defined as flights with DelayMinutes < 0.
--
-- Returns aircraft type, total flights, early arrival count,
-- and early arrival percentage. Ordered by early arrival percentage descending.

SELECT 
    AircraftType AS aircraft_type,
    COUNT(*) AS total_flights,
    SUM(CASE WHEN DelayMinutes < 0 THEN 1 ELSE 0 END) AS early_arrival_count,
    ROUND(
        (SUM(CASE WHEN DelayMinutes < 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 
        2
    ) AS early_arrival_percentage
FROM 
    flight_delays_cleaned
GROUP BY 
    AircraftType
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
-- QUESTION AC-005
-- ---------------------------------------------------------

-- Business Question:
-- What is the average flight distance for each aircraft type?
--
-- Returns aircraft type, average flight distance, minimum distance,
-- and maximum distance. Ordered by average distance descending.

SELECT 
    AircraftType AS aircraft_type,
    ROUND(AVG(Distance), 2) AS average_distance,
    MIN(Distance) AS minimum_distance,
    MAX(Distance) AS maximum_distance
FROM 
    flight_delays_cleaned
GROUP BY 
    AircraftType
ORDER BY 
    average_distance DESC;

/*
Business Insight
(To be completed after execution)

Business Recommendation
(To be completed after interpretation)

Expected Dashboard Visual
(To be completed after interpretation)
*/
