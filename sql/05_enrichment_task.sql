-- =====================================================
-- Project: Snowflake Event-Driven Data Pipeline
-- File: 05_enrichment_task.sql
-- Purpose: Enrich raw events and process CDC records
-- =====================================================

USE DATABASE AGS_GAME_AUDIENCE;
USE SCHEMA RAW;

-- =====================================================
-- 1. Enrichment and CDC MERGE
-- =====================================================

-- Read new records from the CDC stream.
-- Enrich them with IP geolocation and time-of-day data.
-- Insert only records that do not already exist.

MERGE INTO AGS_GAME_AUDIENCE.ENHANCED.LOGS_ENHANCED e
USING (
    SELECT
        cdc.IP_ADDRESS,
        cdc.USER_LOGIN AS GAMER_NAME,
        cdc.USER_EVENT AS GAME_EVENT_NAME,
        cdc.DATETIME_ISO8601 AS GAME_EVENT_UTC,
        loc.CITY,
        loc.REGION,
        loc.COUNTRY,
        loc.TIMEZONE AS GAMER_LTZ_NAME,
        CONVERT_TIMEZONE(
            'UTC',
            loc.TIMEZONE,
            cdc.DATETIME_ISO8601
        ) AS GAME_EVENT_LTZ,
        DAYNAME(GAME_EVENT_LTZ) AS DOW_NAME,
        tod.TOD_NAME
    FROM AGS_GAME_AUDIENCE.RAW.ED_CDC_STREAM cdc
    JOIN IPINFO_GEOLOC.DEMO.LOCATION loc
        ON IPINFO_GEOLOC.PUBLIC.TO_JOIN_KEY(cdc.IP_ADDRESS)
           = loc.JOIN_KEY
       AND IPINFO_GEOLOC.PUBLIC.TO_INT(cdc.IP_ADDRESS)
           BETWEEN loc.START_IP_INT AND loc.END_IP_INT
    JOIN AGS_GAME_AUDIENCE.RAW.TIME_OF_DAY_LU tod
        ON HOUR(GAME_EVENT_LTZ) = tod.HOUR
) r
ON r.GAMER_NAME = e.GAMER_NAME
AND r.GAME_EVENT_UTC = e.GAME_EVENT_UTC
AND r.GAME_EVENT_NAME = e.GAME_EVENT_NAME

WHEN NOT MATCHED THEN
INSERT (
    IP_ADDRESS,
    GAMER_NAME,
    GAME_EVENT_NAME,
    GAME_EVENT_UTC,
    CITY,
    REGION,
    COUNTRY,
    GAMER_LTZ_NAME,
    GAME_EVENT_LTZ,
    DOW_NAME,
    TOD_NAME
)
VALUES (
    r.IP_ADDRESS,
    r.GAMER_NAME,
    r.GAME_EVENT_NAME,
    r.GAME_EVENT_UTC,
    r.CITY,
    r.REGION,
    r.COUNTRY,
    r.GAMER_LTZ_NAME,
    r.GAME_EVENT_LTZ,
    r.DOW_NAME,
    r.TOD_NAME
);

-- =====================================================
-- 2. Create Conditional CDC Task
-- =====================================================

CREATE OR REPLACE TASK CDC_LOAD_LOGS_ENHANCED
    USER_TASK_MANAGED_INITIAL_WAREHOUSE_SIZE = 'XSMALL'
    SCHEDULE = '5 minutes'
    WHEN SYSTEM$STREAM_HAS_DATA(
        'AGS_GAME_AUDIENCE.RAW.ED_CDC_STREAM'
    )
AS
MERGE INTO AGS_GAME_AUDIENCE.ENHANCED.LOGS_ENHANCED e
USING (
    SELECT
        cdc.IP_ADDRESS,
        cdc.USER_LOGIN AS GAMER_NAME,
        cdc.USER_EVENT AS GAME_EVENT_NAME,
        cdc.DATETIME_ISO8601 AS GAME_EVENT_UTC,
        loc.CITY,
        loc.REGION,
        loc.COUNTRY,
        loc.TIMEZONE AS GAMER_LTZ_NAME,
        CONVERT_TIMEZONE(
            'UTC',
            loc.TIMEZONE,
            cdc.DATETIME_ISO8601
        ) AS GAME_EVENT_LTZ,
        DAYNAME(GAME_EVENT_LTZ) AS DOW_NAME,
        tod.TOD_NAME
    FROM AGS_GAME_AUDIENCE.RAW.ED_CDC_STREAM cdc
    JOIN IPINFO_GEOLOC.DEMO.LOCATION loc
        ON IPINFO_GEOLOC.PUBLIC.TO_JOIN_KEY(cdc.IP_ADDRESS)
           = loc.JOIN_KEY
       AND IPINFO_GEOLOC.PUBLIC.TO_INT(cdc.IP_ADDRESS)
           BETWEEN loc.START_IP_INT AND loc.END_IP_INT
    JOIN AGS_GAME_AUDIENCE.RAW.TIME_OF_DAY_LU tod
        ON HOUR(GAME_EVENT_LTZ) = tod.HOUR
) r
ON r.GAMER_NAME = e.GAMER_NAME
AND r.GAME_EVENT_UTC = e.GAME_EVENT_UTC
AND r.GAME_EVENT_NAME = e.GAME_EVENT_NAME

WHEN NOT MATCHED THEN
INSERT (
    IP_ADDRESS,
    GAMER_NAME,
    GAME_EVENT_NAME,
    GAME_EVENT_UTC,
    CITY,
    REGION,
    COUNTRY,
    GAMER_LTZ_NAME,
    GAME_EVENT_LTZ,
    DOW_NAME,
    TOD_NAME
)
VALUES (
    r.IP_ADDRESS,
    r.GAMER_NAME,
    r.GAME_EVENT_NAME,
    r.GAME_EVENT_UTC,
    r.CITY,
    r.REGION,
    r.COUNTRY,
    r.GAMER_LTZ_NAME,
    r.GAME_EVENT_LTZ,
    r.DOW_NAME,
    r.TOD_NAME
);

-- =====================================================
-- 3. Task Management
-- =====================================================

-- Resume the task when configuration is ready.
-- ALTER TASK AGS_GAME_AUDIENCE.RAW.CDC_LOAD_LOGS_ENHANCED RESUME;

-- Suspend the task when required.
-- ALTER TASK AGS_GAME_AUDIENCE.RAW.CDC_LOAD_LOGS_ENHANCED SUSPEND;

-- Check task execution history.
-- SELECT *
-- FROM TABLE(
--     AGS_GAME_AUDIENCE.INFORMATION_SCHEMA.TASK_HISTORY(
--         TASK_NAME => 'CDC_LOAD_LOGS_ENHANCED'
--     )
-- );