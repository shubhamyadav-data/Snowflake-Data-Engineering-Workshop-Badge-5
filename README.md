
# Snowflake-Based Event-Driven Data Pipeline

## Project Overview

This is a hands-on Data Engineering project built using Snowflake and SQL.

The project demonstrates how gaming event data can be ingested from AWS S3, processed using Snowflake, and enriched with additional information such as IP geolocation and timezone details.

## Architecture

AWS S3
   |
   v
Snowflake External Stage
   |
   v
Snowpipe (Automated Ingestion)
   |
   v
Raw Data
   |
   v
Snowflake Stream (CDC)
   |
   v
Snowflake Tasks and MERGE
   |
   v
Enhanced Data
   |
   v
Session Analysis

## Technologies Used

- Snowflake
- SQL
- AWS S3
- Snowpipe
- Snowflake Streams
- Snowflake Tasks
- Change Data Capture (CDC)
- JSON

## Key Features

1. JSON data ingestion using COPY INTO.
2. Automated ingestion configuration using Snowpipe.
3. Change tracking using Snowflake Streams.
4. Data transformation using MERGE statements.
5. Conditional task execution using SYSTEM$STREAM_HAS_DATA().
6. IP geolocation and timezone enrichment.
7. Gamer session-duration analysis using LEAD() and DATEDIFF().

## Repository Structure

```text
Snowflake-Event-Driven-Data-Pipeline/
├── sql/
├── docs/
├── screenshots/
├── README.md
└── .gitignore
```

## Project Status

Hands-on workshop implementation.

Snowflake objects and SQL operations were created, and the curated lesson grading check passed. Fresh-file end-to-end processing through Snowpipe and CDC remains to be independently validated.

## Learning Outcomes

- Understanding Snowflake data ingestion.
- Working with semi-structured JSON data.
- Understanding event-driven pipelines.
- Implementing CDC using Streams.
- Automating transformations using Tasks.
- Performing analytical SQL operations.

## Snowflake Training

- Training Provider: Snowflake
- Training: Data Engineering Workshop (DNGW)
- Enrollment Link: [Snowflake Training](https://training.snowflake.com/lmt/!clmsLink.dt?site=sf&p_region=in&lang=en-us&type=O&id=114656160)