/*
=========================================================
Flight Delay Intelligence System

Module:
Delay Cause Analysis

Purpose:
Analyzes the primary causes and patterns of flight delays.

Author:
Vinit Kumar

=========================================================
*/

-- ---------------------------------------------------------
-- QUESTION DC-001
-- ---------------------------------------------------------

-- Business Question:
-- What are the primary causes of flight delays?
--
-- Analyzes delayed flights (DelayMinutes > 0) to identify
-- the main reasons for delays, their frequency, and severity.
--
-- Returns delay reason, count of delayed flights, percentage
-- of total delayed flights, and average delay duration.
-- Ordered by number of delayed flights to identify most common causes.

WITH delayed_flights AS (
    SELECT 
        DelayReason,
        DelayMinutes
    FROM 
        flight_delays_cleaned
    WHERE 
        DelayMinutes > 0
),
delay_counts AS (
    SELECT 
        DelayReason,
        COUNT(*) AS number_of_delayed_flights,
        AVG(DelayMinutes) AS avg_delay_minutes
    FROM 
        delayed_flights
    GROUP BY 
        DelayReason
),
total_delayed AS (
    SELECT COUNT(*) AS total FROM delayed_flights
)
SELECT 
    dc.DelayReason AS delay_reason,
    dc.number_of_delayed_flights AS number_of_delayed_flights,
    ROUND((dc.number_of_delayed_flights * 100.0 / td.total), 2) AS percentage_of_delayed_flights,
    ROUND(dc.avg_delay_minutes, 2) AS average_delay_minutes
FROM 
    delay_counts dc
CROSS JOIN 
    total_delayed td
ORDER BY 
    dc.number_of_delayed_flights DESC;

-- Business Insight
-- (To be completed after execution)
--
-- Business Recommendation
-- (To be completed after interpretation)
--
-- Expected Dashboard Visual
-- (To be completed after interpretation)
