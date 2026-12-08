# Project Architecture

## Project Title
Data Engineering Workshop (Badge 5)

## Overview
This project demonstrates an event-driven data engineering pipeline using Snowflake and AWS S3. It processes gaming event data stored in JSON format and transforms raw records into enriched, analytics-ready data.

## Architecture Flow

AWS S3
   |
   v
Snowflake External Stage
   |
   v
Snowpipe (Automated Ingestion)
   |
   v
Raw Data Tables
   |
   v
Snowflake Stream (CDC)
   |
   v
Scheduled / Conditional Task
   |
   v
Data Enrichment using MERGE
   |
   v
Enhanced Data Table
   |
   v
Session Analysis

## Main Components

| Component | Purpose |
|---|---|
| AWS S3 | Stores source JSON files |
| External Stage | Provides access to files in S3 |
| File Format | Defines JSON parsing settings |
| Snowpipe | Supports automated data ingestion |
| Streams | Tracks changes in source data |
| Tasks | Automates SQL processing |
| MERGE | Inserts new records into the target table |
| Enhanced Table | Stores enriched gaming event data |
| SQL Analytics | Analyzes gamer activity and sessions |

## Data Enrichment

The pipeline enriches gaming event records using:
- IP geolocation information
- Timezone conversion
- Day-of-week identification
- Time-of-day classification

## Analytics

SQL analysis includes:
- Gaming events by time of day
- Gamer activity timelines
- Session duration calculations
- Session duration categorization