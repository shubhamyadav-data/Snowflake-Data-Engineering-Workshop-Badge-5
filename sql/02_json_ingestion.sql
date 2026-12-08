-- =====================================================
-- Project: Snowflake Event-Driven Data Pipeline
-- File: 02_json_ingestion.sql
-- Purpose: JSON data ingestion and transformation
-- =====================================================

USE DATABASE AGS_GAME_AUDIENCE;
USE SCHEMA RAW;

-- =====================================================
-- 1. Create JSON File Format
-- =====================================================

CREATE FILE FORMAT IF NOT EXISTS FF_JSON_LOGS
    TYPE = 'JSON'
    STRIP_OUTER_ARRAY = TRUE;

-- =====================================================
-- 2. Query JSON Data from Stage
-- =====================================================

-- Preview JSON records before loading
-- Stage location will be configured separately
-- SELECT $1
-- FROM @AGS_GAME_AUDIENCE.RAW.YOUR_STAGE_NAME
-- (FILE_FORMAT => AGS_GAME_AUDIENCE.RAW.FF_JSON_LOGS);

-- =====================================================
-- 3. Load JSON Data into Raw Table
-- =====================================================

-- COPY INTO AGS_GAME_AUDIENCE.RAW.GAME_LOGS
-- FROM @AGS_GAME_AUDIENCE.RAW.YOUR_STAGE_NAME
-- FILE_FORMAT = (
--     FORMAT_NAME = AGS_GAME_AUDIENCE.RAW.FF_JSON_LOGS
-- );

-- =====================================================
-- 4. Create Parsed JSON View
-- =====================================================

CREATE OR REPLACE VIEW LOGS AS
SELECT
    RAW_LOG:IP_ADDRESS::TEXT AS IP_ADDRESS,
    RAW_LOG:USER_EVENT::TEXT AS USER_EVENT,
    RAW_LOG:USER_LOGIN::TEXT AS USER_LOGIN,
    RAW_LOG:DATETIME_ISO8601::TIMESTAMP_NTZ AS DATETIME_ISO8601,
    RAW_LOG:AGENT::TEXT AS AGENT,
    RAW_LOG
FROM GAME_LOGS
WHERE RAW_LOG:IP_ADDRESS::TEXT IS NOT NULL;

-- =====================================================
-- 5. Validate Parsed Data
-- =====================================================

-- SELECT * FROM LOGS;

-- Check records with missing IP addresses
-- SELECT *
-- FROM GAME_LOGS
-- WHERE RAW_LOG:IP_ADDRESS::TEXT IS NULL;