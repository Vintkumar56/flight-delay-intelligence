/*
=========================================================
Flight Delay Intelligence System

Module:
Database Schema

Purpose:
Defines the table structure for the flight delays database.

Author:
Vinit Kumar

Database:
SQLite (flight_delays.db)

Dataset:
flight_delays_cleaned

=========================================================
*/

-- Table: flight_delays_cleaned
-- Contains cleaned flight delay data with operational metrics

CREATE TABLE flight_delays_cleaned (
    FlightID INTEGER,
    Airline TEXT,
    FlightNumber INTEGER,
    Origin TEXT,
    Destination TEXT,
    ScheduledDeparture TEXT,
    ActualDeparture TEXT,
    ScheduledArrival TEXT,
    ActualArrival TEXT,
    DelayMinutes INTEGER,
    DelayReason TEXT,
    Cancelled INTEGER,
    Diverted INTEGER,
    AircraftType TEXT,
    TailNumber TEXT,
    Distance INTEGER
);

-- Indexes for performance optimization
CREATE INDEX idx_airline ON flight_delays_cleaned(Airline);
CREATE INDEX idx_delay_minutes ON flight_delays_cleaned(DelayMinutes);
CREATE INDEX idx_delay_reason ON flight_delays_cleaned(DelayReason);
CREATE INDEX idx_origin ON flight_delays_cleaned(Origin);
CREATE INDEX idx_destination ON flight_delays_cleaned(Destination);
