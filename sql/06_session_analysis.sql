-- =====================================================
-- Project: Snowflake Event-Driven Data Pipeline
-- File: 06_session_analysis.sql
-- Purpose: Analyze gaming activity and session duration
-- =====================================================

USE DATABASE AGS_GAME_AUDIENCE;
USE SCHEMA ENHANCED;

-- =====================================================
-- 1. Gaming Activity by Time of Day
-- =====================================================

SELECT
    TOD_NAME AS TIME_OF_DAY,
    COUNT(*) AS TALLY
FROM AGS_GAME_AUDIENCE.ENHANCED.LOGS_ENHANCED
GROUP BY TOD_NAME
ORDER BY TALLY DESC;

-- =====================================================
-- 2. Combine Login and Logout Events
-- =====================================================

SELECT
    GAMER_NAME,
    LISTAGG(GAME_EVENT_LTZ, ' / ')
        AS LOGIN_AND_LOGOUT
FROM AGS_GAME_AUDIENCE.ENHANCED.LOGS_ENHANCED
GROUP BY GAMER_NAME;

-- =====================================================
-- 3. Calculate Gaming Session Duration
-- =====================================================

SELECT
    GAMER_NAME,
    GAME_EVENT_LTZ AS LOGIN,
    LEAD(GAME_EVENT_LTZ) OVER (
        PARTITION BY GAMER_NAME
        ORDER BY GAME_EVENT_LTZ
    ) AS LOGOUT,
    COALESCE(
        DATEDIFF('MINUTE', LOGIN, LOGOUT),
        0
    ) AS GAME_SESSION_LENGTH
FROM AGS_GAME_AUDIENCE.ENHANCED.LOGS_ENHANCED
ORDER BY GAME_SESSION_LENGTH DESC;

-- =====================================================
-- 4. Categorize Gaming Session Durations
-- =====================================================

SELECT
    CASE
        WHEN GAME_SESSION_LENGTH < 10 THEN '< 10 mins'
        WHEN GAME_SESSION_LENGTH < 20 THEN '10 to 19 mins'
        WHEN GAME_SESSION_LENGTH < 30 THEN '20 to 29 mins'
        WHEN GAME_SESSION_LENGTH < 40 THEN '30 to 39 mins'
        ELSE '> 40 mins'
    END AS SESSION_LENGTH,
    TOD_NAME
FROM (
    SELECT
        GAMER_NAME,
        TOD_NAME,
        GAME_EVENT_LTZ AS LOGIN,
        LEAD(GAME_EVENT_LTZ) OVER (
            PARTITION BY GAMER_NAME
            ORDER BY GAME_EVENT_LTZ
        ) AS LOGOUT,
        COALESCE(
            DATEDIFF('MINUTE', LOGIN, LOGOUT),
            0
        ) AS GAME_SESSION_LENGTH
    FROM AGS_GAME_AUDIENCE.ENHANCED.LOGS_ENHANCED
)
WHERE LOGOUT IS NOT NULL;