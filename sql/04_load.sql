-- Bulk load from the internal stage
USE WAREHOUSE ch_wh;

COPY INTO companies_house.raw.companies
  FROM @companies_house.raw.ch_stage
  FILE_FORMAT = (FORMAT_NAME = companies_house.raw.ch_csv)
  ON_ERROR = 'CONTINUE';
