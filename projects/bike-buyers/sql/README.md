# Bike Buyers SQL analysis

[View the dashboard](../README.md) · [Check results](validation.md) · [Workbook](../Bike_Buyers.xlsx)

## Run on Windows

Extract the [repository ZIP](https://github.com/ahmed-abdelhafez3/ahmed-abdelhafez3/archive/refs/heads/main.zip). From the extracted repository root, open Command Prompt with Python 3.12 installed.

```bat
cd projects\bike-buyers
py -3.12 -m venv .venv
.venv\Scripts\python -m pip install -r sql\requirements.txt
.venv\Scripts\python sql\run.py
```

[run.py](run.py) reads both worksheets and executes the numbered scripts in an in-memory DuckDB database. It prints aggregates and ends with **PASS** for the published workbook. It never saves the workbook or changes the Excel slicers. The checks cover the unfiltered data and calculations. Interactive slicer behavior requires Excel.

## Query map

| Script | Method |
|---|---|
| [01 · Prepare](01_prepare.sql) | Remove exact row repeats, normalize gender and commute labels, enforce unique IDs and derive age bands. Compare the two sources with EXCEPT ALL in both directions. |
| [02 · Dashboard](02_dashboard.sql) | Calculate KPIs, average income, age counts, buyer share and purchase rates. Rank commute groups separately by volume and rate. |
| [03 · Segments](03_segments.sql) | Use grouping sets for slicer summaries and join each commute group to its regional baseline. |
| [04 · Validate](04_validate.sql) | Compare 30 fixed expectations with results. Investigate any mismatches before revising a baseline. |

## Data model

The workbook has one customer table. Each customer contributes one purchase decision. There is no order or product key. SQL preserves this structure and derives analytical views from it.

```mermaid
flowchart TD
  Source["bike_buyers · 1,026 rows"] --> Clean["Remove exact repeats"]
  Clean --> Customers["customers · ID primary key"]
  Customers --> Segments["segments · age band and buyer flag"]
  Segments --> Compare["Compare dashboard fields"]
  Working["worked sheet"] --> Compare
  Segments --> Charts["Income, commute and age"]
  Segments --> Regions["Regional comparisons"]
  Charts --> Checks["Snapshot checks"]
  Compare --> Checks
```

| Field | Meaning |
|---|---|
| id | One unique customer. A conflicting duplicate ID stops the load. |
| gender, region, education | Dashboard slicers. Source F and M map to Female and Male. |
| home_owner, income | Grouping and average for the income chart. |
| commute | Five distance groups. The raw 10+ Miles label maps to 10 Miles + in Excel. |
| age, age_band | Under 31, 31 through 55 inclusive, and 56+. Compare with the original Age baked column. |
| purchase, buyer | Yes maps to 1 and No to 0. The mean of this indicator gives purchase rate. |

The comparison covers the nine retained customer fields and the derived age band. The irregular marital-status header is outside the dashboard calculations. Rates use the group population as denominator. Buyer share uses all 481 buyers. A percentage-point gap subtracts the reference rate from the segment rate.
