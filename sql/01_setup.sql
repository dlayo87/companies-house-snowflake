-- Warehouse, database, schemas (raw / staging / marts), file format and internal stage
USE ROLE ACCOUNTADMIN;

CREATE WAREHOUSE IF NOT EXISTS ch_wh
  WAREHOUSE_SIZE = 'XSMALL'
  AUTO_SUSPEND = 60
  AUTO_RESUME = TRUE;
USE WAREHOUSE ch_wh;

CREATE DATABASE IF NOT EXISTS companies_house;
CREATE SCHEMA IF NOT EXISTS companies_house.raw;
CREATE SCHEMA IF NOT EXISTS companies_house.staging;
CREATE SCHEMA IF NOT EXISTS companies_house.marts;
USE SCHEMA companies_house.raw;

CREATE OR REPLACE FILE FORMAT companies_house.raw.ch_csv
  TYPE = CSV
  SKIP_HEADER = 1
  FIELD_OPTIONALLY_ENCLOSED_BY = '"'
  COMPRESSION = GZIP
  EMPTY_FIELD_AS_NULL = TRUE
  TRIM_SPACE = TRUE;

CREATE OR REPLACE STAGE companies_house.raw.ch_stage
  FILE_FORMAT = companies_house.raw.ch_csv;
