-- Reporting marts for BI tools
USE SCHEMA companies_house.marts;

CREATE OR REPLACE TABLE incorporations_by_year AS
SELECT incorporated_year, COUNT(*) AS companies
FROM companies_house.staging.companies
WHERE incorporated_year IS NOT NULL
GROUP BY 1;

CREATE OR REPLACE TABLE companies_by_town AS
SELECT post_town, COUNT(*) AS companies
FROM companies_house.staging.companies
GROUP BY 1;

CREATE OR REPLACE TABLE overdue_by_category AS
SELECT accounts_category,
       COUNT(*) AS companies,
       SUM(IFF(accounts_overdue, 1, 0)) AS overdue
FROM companies_house.staging.companies
GROUP BY 1;

SHOW TABLES IN SCHEMA companies_house.marts;
