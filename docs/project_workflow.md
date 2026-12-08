# Project Workflow

## 1. Database Setup
- Use the AGS_GAME_AUDIENCE database.
- Prepare RAW and ENHANCED schemas.
- Create the required tables and lookup structures.

## 2. JSON Data Ingestion
- Configure a JSON file format.
- Access source files through a Snowflake external stage.
- Load and parse gaming event data.

## 3. Automated Ingestion with Snowpipe
- Configure a Snowpipe for incoming files.
- Use AWS SNS notifications for automated ingestion.
- Capture file metadata and event information in the pipeline log table.

## 4. Change Data Capture (CDC)
- Create a Snowflake Stream on ED_PIPELINE_LOGS.
- Track newly appended records.
- Make changes available for downstream processing.

## 5. Data Enrichment
- Create a conditional Snowflake Task.
- Use SYSTEM$STREAM_HAS_DATA() to check for new stream data.
- Enrich records using IP geolocation and timezone information.
- Use MERGE to load records into LOGS_ENHANCED.

## 6. Session Analysis
- Analyze gaming activity by time of day.
- Use LISTAGG() to build gamer activity timelines.
- Use LEAD() to identify subsequent events.
- Use DATEDIFF() to calculate time intervals.
- Categorize session durations using CASE expressions.

## 7. Validation and Project Status
- Complete the workshop SQL exercises.
- Verify the configured Snowflake objects and SQL operations.
- Pass the workshop's final grader check.
- Independently validate fresh-file end-to-end Snowpipe and CDC processing before claiming full live-pipeline verification.

## Technologies Used
- Snowflake SQL
- AWS S3
- Snowflake External Stages
- Snowpipe
- Streams
- Tasks
- Change Data Capture
- JSON
- SQL Analytics