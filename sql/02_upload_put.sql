-- Upload the local CSV to the internal stage with Snowflake CLI (run in Command Prompt, not Snowsight).
-- PUT compresses the file to gzip on the way up (2.8 GB CSV -> ~474 MB .csv.gz).
--
-- snow sql -c <connection> -q "PUT 'file://C:/path/to/Companies House.csv' @companies_house.raw.ch_stage AUTO_COMPRESS=TRUE"

-- Then confirm it arrived (run in Snowsight):
LIST @companies_house.raw.ch_stage;
