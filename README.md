# Companies House data in Snowflake

An end-to-end data engineering project that loads the full UK Companies House register (5M+ live companies) into Snowflake, cleans it into a typed model and builds reporting tables on company formation and filing compliance.

## What this project shows

- Bulk loading a large file (2.8 GB CSV) into Snowflake using the **Snowflake CLI** `PUT` command and an **internal stage**
- Loading with `COPY INTO`, a named **file format** and error handling (`ON_ERROR = 'CONTINUE'`)
- A layered model: **raw** (land as text) → **staging** (typed, cleaned view) → **marts** (aggregated reporting tables)
- Data quality checks (row counts, duplicate keys)
- Cost control on a trial account (X-Small warehouse with 60-second auto-suspend)
- Authenticating a command-line tool with a **programmatic access token** and an authentication policy

## Data source

[Companies House Free Company Data Product](https://download.companieshouse.gov.uk/en_output.html): a free monthly snapshot of basic company data for live companies on the UK register, published as CSV. Contains public sector information licensed under the Open Government Licence.

## Architecture

```
Companies House CSV (2.8 GB, local)
        │  snow sql ... PUT (auto-gzip to ~474 MB)
        ▼
@companies_house.raw.ch_stage        (internal stage)
        │  COPY INTO
        ▼
companies_house.raw.companies        (55 text columns, as delivered)
        │  TRY_TO_DATE, INITCAP, SPLIT_PART, flags
        ▼
companies_house.staging.companies    (typed, cleaned view)
        │  GROUP BY
        ▼
companies_house.marts.*              (incorporations_by_year, companies_by_town, overdue_by_category)
```

## How to run it

Run the scripts in `sql/` in order. Everything runs in a Snowsight worksheet except `02_upload_put.sql`, which runs the `PUT` from a terminal with the Snowflake CLI.

| Script | What it does |
|---|---|
| `01_setup.sql` | Warehouse, database, schemas, file format, stage |
| `02_upload_put.sql` | Uploads the CSV to the stage with the Snowflake CLI |
| `03_raw_table.sql` | Creates the raw landing table |
| `04_load.sql` | Loads the staged file with `COPY INTO` |
| `05_checks.sql` | Row count, sample rows, duplicate check |
| `06_staging.sql` | Typed and cleaned staging view |
| `07_analysis.sql` | Exploratory questions |
| `08_marts.sql` | Reporting tables for BI tools such as Power BI |
| `09_suspend.sql` | Suspends the warehouse to stop credit use |

## Design choices

- **Land raw data as text.** The raw table stores every column as `VARCHAR`, so a single bad date or number never stops the load. Typing happens in staging with `TRY_TO_DATE`, which returns NULL instead of failing.
- **Staging as a view.** Cleaning rules live in one place and always reflect the latest load, with no extra storage.
- **Marts as tables.** Small, pre-aggregated tables keep dashboards fast and cheap.
- **Fully qualified names everywhere** (`database.schema.object`), so scripts work regardless of the session's current context.

## Key findings

<!-- Fill these in from the results of 07_analysis.sql -->
- Rows loaded: _add your COPY INTO result_
- Peak year for new incorporations: _add result_
- Town with the most registered companies (after London): _add result_
- Accounts category with the highest share of overdue accounts: _add result_

## Screenshots

Add images to a `screenshots/` folder, for example the `COPY INTO` result, the incorporations-by-year chart and the top towns chart.

## Next steps

- Load a second monthly snapshot and build a "what changed" table (new, dissolved and renamed companies)
- Connect Power BI to the `marts` schema
- Rebuild the staging and marts layers in dbt

## Author

Ayodele Onifade
