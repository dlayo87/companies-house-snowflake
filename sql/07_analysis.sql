-- Exploratory analysis
USE SCHEMA companies_house.staging;

-- New companies per year since 2000
SELECT incorporated_year, COUNT(*) AS companies
FROM companies
WHERE incorporated_year >= 2000
GROUP BY 1 ORDER BY 1;

-- Top 20 towns
SELECT post_town, COUNT(*) AS companies
FROM companies
GROUP BY 1 ORDER BY companies DESC LIMIT 20;

-- Share with overdue accounts, by accounts category
SELECT accounts_category,
       COUNT(*) AS companies,
       ROUND(AVG(IFF(accounts_overdue, 1, 0)) * 100, 1) AS pct_overdue
FROM companies
GROUP BY 1 ORDER BY pct_overdue DESC;

-- Most common industries (SIC codes)
SELECT sic_description, COUNT(*) AS companies
FROM companies
GROUP BY 1 ORDER BY companies DESC LIMIT 20;
