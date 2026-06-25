-- 00_create_tables.sql
-- Raw source tables for the Product Analytics SQL Lab.
--
-- Important:
-- These are RAW tables. They intentionally do not enforce strict primary keys
-- because we want to detect bad data such as duplicate event_id, null user_id,
-- events before signup, and other source-system problems later.

DROP TABLE IF EXISTS raw_subscriptions;
DROP TABLE IF EXISTS raw_sessions;
DROP TABLE IF EXISTS raw_events;
DROP TABLE IF EXISTS raw_users;

CREATE TABLE raw_users (
    user_id TEXT,
    signup_timestamp TIMESTAMP,
    country TEXT,
    device_type TEXT,
    acquisition_channel TEXT,
    birth_year INTEGER
);

CREATE TABLE raw_events (
    event_id TEXT,
    user_id TEXT,
    event_timestamp TIMESTAMP,
    event_name TEXT,
    session_id TEXT,
    device_type TEXT,
    page TEXT
);

CREATE TABLE raw_sessions (
    session_id TEXT,
    user_id TEXT,
    session_start_timestamp TIMESTAMP,
    session_end_timestamp TIMESTAMP,
    device_type TEXT
);

CREATE TABLE raw_subscriptions (
    subscription_id TEXT,
    user_id TEXT,
    subscription_timestamp TIMESTAMP,
    plan TEXT,
    amount NUMERIC(10, 2),
    status TEXT
);