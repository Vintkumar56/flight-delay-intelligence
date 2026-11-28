/*
=========================================================
Flight Delay Intelligence System

Module:
Time Analysis

Purpose:
Provides time-based performance metrics and patterns.

Author:
Vinit Kumar

Dataset:
flight_delays_cleaned

=========================================================
*/

-- ---------------------------------------------------------
-- QUESTION TM-001
-- ---------------------------------------------------------

-- Business Question:
-- Which departure hours experience the highest average delay?
--
-- Analyzes only delayed flights (DelayMinutes > 0) to identify
-- departure hours with the worst delay performance.
--
-- Returns departure hour, number of delayed flights, average delay minutes,
-- minimum delay, and maximum delay. Ordered by average delay ascending.

SELECT 
    CAST(strftime('%H', ScheduledDeparture) AS INTEGER) AS departure_hour,
    COUNT(*) AS number_of_delayed_flights,
    ROUND(AVG(DelayMinutes), 2) AS average_delay_minutes,
    MIN(DelayMinutes) AS minimum_delay,
    MAX(DelayMinutes) AS maximum_delay
FROM 
    flight_delays_cleaned
WHERE 
    DelayMinutes > 0
GROUP BY 
    CAST(strftime('%H', ScheduledDeparture) AS INTEGER)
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
-- QUESTION TM-002
-- ---------------------------------------------------------

-- Business Question:
-- Which arrival hours experience the highest average delay?
--
-- Analyzes only delayed flights (DelayMinutes > 0) to identify
-- arrival hours with the worst delay performance.
--
-- Returns arrival hour, number of delayed flights, average delay minutes,
-- minimum delay, and maximum delay. Ordered by average delay ascending.

SELECT 
    CAST(strftime('%H', ScheduledArrival) AS INTEGER) AS arrival_hour,
    COUNT(*) AS number_of_delayed_flights,
    ROUND(AVG(DelayMinutes), 2) AS average_delay_minutes,
    MIN(DelayMinutes) AS minimum_delay,
    MAX(DelayMinutes) AS maximum_delay
FROM 
    flight_delays_cleaned
WHERE 
    DelayMinutes > 0
GROUP BY 
    CAST(strftime('%H', ScheduledArrival) AS INTEGER)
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
-- QUESTION TM-003
-- ---------------------------------------------------------

-- Business Question:
-- Which departure hours have the highest flight volume?
--
-- Returns the total flight count for each departure hour
-- and their percentage of total flights in the dataset.
-- Ordered by total flight count descending.

WITH hour_counts AS (
    SELECT 
        CAST(strftime('%H', ScheduledDeparture) AS INTEGER) AS departure_hour,
        COUNT(*) AS total_flight_count
    FROM 
        flight_delays_cleaned
    GROUP BY 
        CAST(strftime('%H', ScheduledDeparture) AS INTEGER)
),
grand_total AS (
    SELECT COUNT(*) AS total_flights FROM flight_delays_cleaned
)
SELECT 
    hc.departure_hour AS departure_hour,
    hc.total_flight_count AS total_flight_count,
    ROUND((hc.total_flight_count * 100.0 / gt.total_flights), 2) AS percentage_of_total_flights
FROM 
    hour_counts hc
CROSS JOIN 
    grand_total gt
ORDER BY 
    hc.total_flight_count DESC;

/*
Business Insight
(To be completed after execution)

Business Recommendation
(To be completed after interpretation)

Expected Dashboard Visual
(To be completed after interpretation)
*/

-- ---------------------------------------------------------
-- QUESTION TM-004
-- ---------------------------------------------------------

-- Business Question:
-- Which departure hours have the best on-time performance?
--
-- On-time flights are defined as flights with DelayMinutes = 0.
--
-- Returns departure hour, total flights, on-time flights,
-- and on-time percentage. Ordered by on-time percentage descending.

SELECT 
    CAST(strftime('%H', ScheduledDeparture) AS INTEGER) AS departure_hour,
    COUNT(*) AS total_flights,
    SUM(CASE WHEN DelayMinutes = 0 THEN 1 ELSE 0 END) AS on_time_flights,
    ROUND(
        (SUM(CASE WHEN DelayMinutes = 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 
        2
    ) AS on_time_percentage
FROM 
    flight_delays_cleaned
GROUP BY 
    CAST(strftime('%H', ScheduledDeparture) AS INTEGER)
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
-- QUESTION TM-005
-- ---------------------------------------------------------

-- Business Question:
-- Which departure hours have the highest early-arrival percentage?
--
-- Early arrivals are defined as flights with DelayMinutes < 0.
--
-- Returns departure hour, total flights, early arrival count,
-- and early arrival percentage. Ordered by early arrival percentage descending.

SELECT 
    CAST(strftime('%H', ScheduledDeparture) AS INTEGER) AS departure_hour,
    COUNT(*) AS total_flights,
    SUM(CASE WHEN DelayMinutes < 0 THEN 1 ELSE 0 END) AS early_arrival_count,
    ROUND(
        (SUM(CASE WHEN DelayMinutes < 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 
        2
    ) AS early_arrival_percentage
FROM 
    flight_delays_cleaned
GROUP BY 
    CAST(strftime('%H', ScheduledDeparture) AS INTEGER)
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
