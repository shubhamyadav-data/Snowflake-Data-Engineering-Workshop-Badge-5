-- =====================================================
-- Project: Snowflake Event-Driven Data Pipeline
-- File: 03_snowpipe_setup.sql
-- Purpose: Automated ingestion using Snowpipe
-- =====================================================

USE DATABASE AGS_GAME_AUDIENCE;
USE SCHEMA RAW;

-- =====================================================
-- 1. Create Snowpipe
-- =====================================================

-- Replace the SNS topic placeholder with your own
-- AWS SNS topic ARN before executing.
-- Do not publish real AWS account details in GitHub.

CREATE PIPE PIPE_GET_NEW_FILES
    AUTO_INGEST = TRUE
    AWS_SNS_TOPIC = 'arn:aws:sns:<region>:<account-id>:<topic-name>'
AS
COPY INTO ED_PIPELINE_LOGS
FROM
(
    SELECT
        METADATA$FILENAME AS LOG_FILE_NAME,
        METADATA$FILE_ROW_NUMBER AS LOG_FILE_ROW_ID,
        CURRENT_TIMESTAMP(0) AS LOAD_LTZ,
        GET($1, 'datetime_iso8601')::TIMESTAMP_NTZ AS DATETIME_ISO8601,
        GET($1, 'user_event')::TEXT AS USER_EVENT,
        GET($1, 'user_login')::TEXT AS USER_LOGIN,
        GET($1, 'ip_address')::TEXT AS IP_ADDRESS
    FROM @AGS_GAME_AUDIENCE.RAW.UNI_KISHORE_PIPELINE
)
FILE_FORMAT = (
    FORMAT_NAME = AGS_GAME_AUDIENCE.RAW.FF_JSON_LOGS
);

-- =====================================================
-- 2. Check Snowpipe Status
-- =====================================================

-- SELECT PARSE_JSON(
--     SYSTEM$PIPE_STATUS('AGS_GAME_AUDIENCE.RAW.PIPE_GET_NEW_FILES')
-- );

-- =====================================================
-- 3. Refresh Snowpipe Metadata
-- =====================================================

-- ALTER PIPE AGS_GAME_AUDIENCE.RAW.PIPE_GET_NEW_FILES REFRESH;