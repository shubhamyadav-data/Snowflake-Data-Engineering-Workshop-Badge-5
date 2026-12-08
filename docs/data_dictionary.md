# Data Dictionary

This document describes the key tables used in the Snowflake Data Engineering Workshop (Badge 5).

## 1. RAW.GAME_LOGS

Stores raw gaming event data in JSON format.

| Column | Description |
|---|---|
| RAW_LOG | Raw JSON event record |

## 2. RAW.ED_PIPELINE_LOGS

Stores ingested event records along with file metadata.

| Column | Description |
|---|---|
| LOG_FILE_NAME | Name of the source file |
| LOG_FILE_ROW_ID | Row number within the source file |
| LOAD_LTZ | Timestamp when the record was loaded |
| DATETIME_ISO8601 | Event timestamp |
| USER_EVENT | Gaming event name |
| USER_LOGIN | Gamer login |
| IP_ADDRESS | Gamer IP address |

## 3. RAW.ED_CDC_STREAM

Tracks appended changes from ED_PIPELINE_LOGS for downstream processing.

## 4. ENHANCED.LOGS_ENHANCED

Stores enriched gaming event records.

| Column | Description |
|---|---|
| IP_ADDRESS | Gamer IP address |
| GAMER_NAME | Gamer login name |
| GAME_EVENT_NAME | Name of the gaming event |
| GAME_EVENT_UTC | Event timestamp in UTC |
| CITY | City derived from IP information |
| REGION | Region derived from IP information |
| COUNTRY | Country derived from IP information |
| GAMER_LTZ_NAME | Gamer's local timezone |
| GAME_EVENT_LTZ | Event timestamp in local timezone |
| DOW_NAME | Day of the week |
| TOD_NAME | Time-of-day category |

## 5. RAW.TIME_OF_DAY_LU

Lookup table used to classify events by time of day.

| Column | Description |
|---|---|
| HOUR | Hour of the day |
| TOD_NAME | Time-of-day category |

## Notes

- RAW tables contain source and ingestion data.
- The CDC stream tracks changes for downstream processing.
- The enhanced table contains enriched records used for analysis.
- Column descriptions are based on the workshop's SQL objects.