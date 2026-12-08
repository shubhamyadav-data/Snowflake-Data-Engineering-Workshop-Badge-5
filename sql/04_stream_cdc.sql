-- =====================================================
-- Project: Snowflake Event-Driven Data Pipeline
-- File: 04_stream_cdc.sql
-- Purpose: Change Data Capture using Snowflake Streams
-- =====================================================

USE DATABASE AGS_GAME_AUDIENCE;
USE SCHEMA RAW;

-- =====================================================
-- 1. Create Stream
-- =====================================================

CREATE STREAM IF NOT EXISTS ED_CDC_STREAM
ON TABLE ED_PIPELINE_LOGS
APPEND_ONLY = TRUE;

-- =====================================================
-- 2. Check Stream Data
-- =====================================================

-- SELECT * FROM ED_CDC_STREAM;

-- =====================================================
-- 3. Check Whether Stream Contains New Data
-- =====================================================

-- SELECT SYSTEM$STREAM_HAS_DATA(
--     'AGS_GAME_AUDIENCE.RAW.ED_CDC_STREAM'
-- );

-- =====================================================
-- 4. CDC Processing
-- =====================================================

-- The stream captures newly ingested records.
-- The CDC task processes available stream records
-- and merges them into the enhanced table.
-- See 05_enrichment_task.sql for the task definition.