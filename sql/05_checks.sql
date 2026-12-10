-- Data quality checks after load
-- 1. How many rows? Expect roughly 5 million.
SELECT COUNT(*) AS total_rows FROM companies_house.raw.companies;

-- 2. Look at a few rows
SELECT * FROM companies_house.raw.companies LIMIT 10;

-- 3. Any duplicates? Expect 0.
SELECT COUNT(*) - COUNT(DISTINCT company_number) AS duplicates
FROM companies_house.raw.companies;
