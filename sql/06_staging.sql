-- Typed, cleaned staging view
CREATE OR REPLACE VIEW companies_house.staging.companies AS
SELECT
  company_number,
  company_name,
  company_category,
  company_status,
  INITCAP(reg_post_town)                               AS post_town,
  reg_postcode                                         AS postcode,
  SPLIT_PART(reg_postcode, ' ', 1)                     AS postcode_district,
  TRY_TO_DATE(incorporation_date, 'DD/MM/YYYY')        AS incorporated_on,
  YEAR(TRY_TO_DATE(incorporation_date, 'DD/MM/YYYY'))  AS incorporated_year,
  LEFT(sic_text_1, 5)                                  AS sic_code,
  sic_text_1                                           AS sic_description,
  accounts_category,
  TRY_TO_DATE(accounts_next_due_date, 'DD/MM/YYYY')    AS accounts_due_on,
  TRY_TO_DATE(accounts_next_due_date, 'DD/MM/YYYY') < CURRENT_DATE AS accounts_overdue
FROM companies_house.raw.companies;

SELECT * FROM companies_house.staging.companies LIMIT 10;
