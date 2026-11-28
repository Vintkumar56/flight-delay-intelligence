/*
=========================================================
Flight Delay Intelligence System

Module:
Airline Performance Analysis

Purpose:
Provides airline-level performance metrics and comparisons.

Author:
Vinit Kumar

Dataset:
flight_delays_cleaned

=========================================================
*/

-- ---------------------------------------------------------
-- QUESTION AP-001
-- ---------------------------------------------------------

-- Business Question:
-- Which airline has the best on-time performance?
--
-- Returns airline performance metrics including total flights,
-- on-time flights (DelayMinutes = 0), and on-time percentage.
-- Ordered by highest on-time percentage to identify best performers.

SELECT 
    Airline,
    COUNT(*) AS total_flight_count,
    SUM(CASE WHEN DelayMinutes = 0 THEN 1 ELSE 0 END) AS on_time_flight_count,
    ROUND(
        (SUM(CASE WHEN DelayMinutes = 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 
        2
    ) AS on_time_percentage
FROM 
    flight_delays_cleaned
GROUP BY 
    Airline
ORDER BY 
    on_time_percentage DESC;

-- ---------------------------------------------------------
--
-- Business Insight
-- (To be completed after execution)
--
-- Business Recommendation
-- (To be completed after interpretation)
--
-- Expected Dashboard Visual
-- (To be completed after interpretation)
--
-- ---------------------------------------------------------

-- ---------------------------------------------------------
-- QUESTION AP-002
-- ---------------------------------------------------------

-- Business Question:
-- Which airline has the lowest average delay?
--
-- Analyzes only delayed flights (DelayMinutes > 0) to identify
-- airlines with the best delay performance.
--
-- Returns airline, number of delayed flights, average delay minutes,
-- minimum delay, and maximum delay. Ordered by average delay ascending.

SELECT 
    Airline,
    COUNT(*) AS number_of_delayed_flights,
    ROUND(AVG(DelayMinutes), 2) AS average_delay_minutes,
    MIN(DelayMinutes) AS minimum_delay,
    MAX(DelayMinutes) AS maximum_delay
FROM 
    flight_delays_cleaned
WHERE 
    DelayMinutes > 0
GROUP BY 
    Airline
ORDER BY 
    average_delay_minutes ASC;

/*
Business Insight:
(To be completed after execution)

Business Recommendation:
(To be completed after interpretation)

Expected Dashboard Visual:
(To be completed after interpretation)
*/

-- ---------------------------------------------------------
-- QUESTION AP-003
-- ---------------------------------------------------------

-- Business Question:
-- What are the primary delay reasons for each airline?
--
-- Analyzes delayed flights (DelayMinutes > 0) to identify
-- the main reasons for delays by airline.
--
-- Returns airline, delay reason, number of delayed flights,
-- and percentage within each airline's delayed flights.
-- Ordered by airline, then by highest number of delayed flights.

WITH airline_delay_counts AS (
    SELECT 
        Airline,
        DelayReason,
        COUNT(*) AS number_of_delayed_flights
    FROM 
        flight_delays_cleaned
    WHERE 
        DelayMinutes > 0
    GROUP BY 
        Airline, DelayReason
),
airline_totals AS (
    SELECT 
        Airline,
        COUNT(*) AS total_delayed_flights
    FROM 
        flight_delays_cleaned
    WHERE 
        DelayMinutes > 0
    GROUP BY 
        Airline
)
SELECT 
    adc.Airline AS airline,
    adc.DelayReason AS delay_reason,
    adc.number_of_delayed_flights AS number_of_delayed_flights,
    ROUND((adc.number_of_delayed_flights * 100.0 / at.total_delayed_flights), 2) AS percentage_within_airline
FROM 
    airline_delay_counts adc
JOIN 
    airline_totals at ON adc.Airline = at.Airline
ORDER BY 
    adc.Airline ASC,
    adc.number_of_delayed_flights DESC;

/*
Business Insight
(To be completed after execution)

Business Recommendation
(To be completed after interpretation)

Expected Dashboard Visual
(To be completed after interpretation)
*/

-- ---------------------------------------------------------
-- QUESTION AP-004
-- ---------------------------------------------------------

-- Business Question:
-- Which airline has the highest percentage of early arrivals?
--
-- Early arrivals are defined as flights with DelayMinutes < 0.
--
-- Returns airline, total flights, early arrival count,
-- and early arrival percentage.
-- Ordered by early arrival percentage descending.

SELECT 
    Airline,
    COUNT(*) AS total_flights,
    SUM(CASE WHEN DelayMinutes < 0 THEN 1 ELSE 0 END) AS early_arrival_count,
    ROUND(
        (SUM(CASE WHEN DelayMinutes < 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 
        2
    ) AS early_arrival_percentage
FROM 
    flight_delays_cleaned
GROUP BY 
    Airline
ORDER BY 
    early_arrival_percentage DESC;

-- ---------------------------------------------------------
--
-- Business Insight
-- (To be completed after execution)
--
-- Business Recommendation
-- (To be completed after interpretation)
--
-- Expected Dashboard Visual
-- (To be completed after interpretation)
--
-- ---------------------------------------------------------

-- ---------------------------------------------------------
-- QUESTION AP-005
-- ---------------------------------------------------------

-- Business Question:
-- How many flights does each airline operate?
--
-- Returns the total flight count for each airline and
-- their percentage of total flights in the dataset.
-- Ordered by total flight count descending.

WITH airline_counts AS (
    SELECT 
        Airline,
        COUNT(*) AS total_flight_count
    FROM 
        flight_delays_cleaned
    GROUP BY 
        Airline
),
grand_total AS (
    SELECT COUNT(*) AS total_flights FROM flight_delays_cleaned
)
SELECT 
    ac.Airline AS airline,
    ac.total_flight_count AS total_flight_count,
    ROUND((ac.total_flight_count * 100.0 / gt.total_flights), 2) AS percentage_of_total_flights
FROM 
    airline_counts ac
CROSS JOIN 
    grand_total gt
ORDER BY 
    ac.total_flight_count DESC;

-- ---------------------------------------------------------
--
-- Business Insight
-- (To be completed after execution)
--
-- Business Recommendation
-- (To be completed after interpretation)
--
-- Expected Dashboard Visual
-- (To be completed after interpretation)
--
-- ---------------------------------------------------------
