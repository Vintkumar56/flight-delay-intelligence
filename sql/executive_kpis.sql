/*
=========================================================
Flight Delay Intelligence System

Module:
Executive KPI Analysis

Purpose:
Provides executive-level operational KPIs.

Author:
Vinit Kumar

=========================================================
*/

-- ---------------------------------------------------------
-- QUERY 1
-- ---------------------------------------------------------

-- Business Question:
-- How many flights are included in the dataset?
--
-- Returns the total number of flights in the dataset.

SELECT 
    COUNT(*) AS total_flights
FROM 
    flight_delays_cleaned;

-- ---------------------------------------------------------
-- QUERY 2
-- ---------------------------------------------------------

-- Business Question:
-- What is the average flight delay?
--
-- Returns the average delay minutes across all flights.
-- Rounded to 2 decimal places for readability.

SELECT 
    ROUND(AVG(DelayMinutes), 2) AS average_delay_minutes
FROM 
    flight_delays_cleaned;

-- ---------------------------------------------------------
-- QUERY 3
-- ---------------------------------------------------------

-- Business Question:
-- What is the operational status distribution?
--
-- Classifies flights into three operational categories:
-- - Early: DelayMinutes < 0
-- - On Time: DelayMinutes = 0
-- - Delayed: DelayMinutes > 0
--
-- Returns the status, flight count, and percentage of total flights.
-- Sorted in the order: Early, On Time, Delayed.

WITH flight_status AS (
    SELECT 
        CASE 
            WHEN DelayMinutes < 0 THEN 'Early'
            WHEN DelayMinutes = 0 THEN 'On Time'
            WHEN DelayMinutes > 0 THEN 'Delayed'
        END AS status
    FROM 
        flight_delays_cleaned
),
status_counts AS (
    SELECT 
        status,
        COUNT(*) AS flight_count
    FROM 
        flight_status
    GROUP BY 
        status
),
total_flights AS (
    SELECT COUNT(*) AS total FROM flight_delays_cleaned
)
SELECT 
    sc.status AS operational_status,
    sc.flight_count AS flight_count,
    ROUND((sc.flight_count * 100.0 / tf.total), 2) AS percentage_of_flights
FROM 
    status_counts sc
CROSS JOIN 
    total_flights tf
ORDER BY 
    CASE sc.status
        WHEN 'Early' THEN 1
        WHEN 'On Time' THEN 2
        WHEN 'Delayed' THEN 3
    END;

-- ---------------------------------------------------------
-- QUERY 4
-- ---------------------------------------------------------

-- Business Question:
-- What are the overall distance statistics?
--
-- Returns the average, minimum, and maximum flight distance.
-- Average distance is rounded to 2 decimal places.

SELECT 
    ROUND(AVG(Distance), 2) AS average_distance,
    MIN(Distance) AS minimum_distance,
    MAX(Distance) AS maximum_distance
FROM 
    flight_delays_cleaned;
