-- Project: Snowflake-Based Event-Driven Data Pipeline
-- File: 01_database_setup.sql

USE DATABASE AGS_GAME_AUDIENCE;
USE SCHEMA RAW;

-- Parsed gaming event data
CREATE TABLE IF NOT EXISTS ED_PIPELINE_LOGS
(
    LOG_FILE_NAME VARCHAR(100),
    LOG_FILE_ROW_ID NUMBER(18,0),
    LOAD_LTZ TIMESTAMP_LTZ(0),
    DATETIME_ISO8601 TIMESTAMP_NTZ(9),
    USER_EVENT VARCHAR(25),
    USER_LOGIN VARCHAR(100),
    IP_ADDRESS VARCHAR(100)
);

-- Original raw gaming event table
CREATE TABLE IF NOT EXISTS GAME_LOGS
(
    RAW_LOG VARIANT
);

-- Previous pipeline raw gaming event table
CREATE TABLE IF NOT EXISTS PL_GAME_LOGS
(
    RAW_LOG VARIANT
);

-- Time-of-day lookup table
-- Maps each hour to a time-of-day category

CREATE TABLE IF NOT EXISTS TIME_OF_DAY_LU
(
    HOUR NUMBER(38,0),
    TOD_NAME VARCHAR(25)
);

-- =====================================================
-- ENHANCED SCHEMA
-- =====================================================

USE SCHEMA ENHANCED;

-- Stores enriched gaming event data
CREATE TABLE IF NOT EXISTS LOGS_ENHANCED
(
    IP_ADDRESS VARCHAR(16777216),
    GAMER_NAME VARCHAR(16777216),
    GAME_EVENT_NAME VARCHAR(16777216),
    GAME_EVENT_UTC TIMESTAMP_NTZ(9),
    CITY VARCHAR(16777216),
    REGION VARCHAR(16777216),
    COUNTRY VARCHAR(16777216),
    GAMER_LTZ_NAME VARCHAR(16777216),
    GAME_EVENT_LTZ TIMESTAMP_NTZ(9),
    DOW_NAME VARCHAR(3),
    TOD_NAME VARCHAR(25)
);