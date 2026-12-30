# Reproduce the Blinkit analysis with DuckDB

The SQL runs independently against the embedded Power BI snapshot. Python loads the columns and prints query results. DuckDB handles cleaning, constraints, calculations and tests. No database server or live credentials are needed.

## Run locally

Download and extract the [repository ZIP](https://github.com/ahmed-abdelhafez3/ahmed-abdelhafez3/archive/refs/heads/main.zip). From `projects/blinkit` in Windows Command Prompt, run the following with Python 3.12 installed.

```bat
Restore.cmd
py -3.12 -m venv .venv
.venv\Scripts\python -m pip install -r sql\requirements.txt
.venv\Scripts\python sql\run.py
.venv\Scripts\python sql\run.py --order 303550059
```

If you already have the restored file, skip Restore.cmd. Supply another path as the first argument if needed. The default example is order 194880010. The last line should read **PASS**. Invalid IDs stop the run. The database exists only in memory. Keep the source report and transaction output local.

## Query map

| Step | What to inspect |
|---|---|
| [Extract](run.py) | Eight source tables, selected fields only. Customer contact details are excluded from SQL. |
| [Schema and cleaning](01_schema.sql) | Trim labels, reject empty dimensions, type dates and IDs, enforce keys and rating bounds. |
| [Data quality](02_quality.sql) | Missing service records, inconsistent statuses, line arithmetic, basket differences, repeated products and date coverage. |
| [Business analysis](03_analysis.sql) | Calendar comparisons, cumulative category shares, SKU ranking, repeat buyers, service, attribution, stock and order drill-through. |
| [Reconciliation](04_validate.sql) | Compare 21 metrics against fixed dashboard values. A failed comparison raises an error. |
| [Test results](validation.md) | Actual and expected values from the published snapshot. |

## Relationships

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--|{ ITEMS : contains
    PRODUCTS ||--o{ ITEMS : identifies
    ORDERS ||--|| DELIVERY : tracks
    ORDERS ||--|| FEEDBACK : receives
    PRODUCTS ||--o{ INVENTORY : records
    CAMPAIGNS {
        bigint campaign_id PK
        date day_recorded
        string channel
    }
```

Orders, delivery and feedback share a unique order ID. An item inherits its date through the order. Joining items before summing order totals would multiply the value of multi-line baskets. Inventory uses product ID and date together. Campaign records have no order key, so their attributed revenue stays separate.

### How to interpret the numbers

- Numeric values retain the model's precision until the final calculation. Rounding each order first yields 232,268,094.26. Rounding the sum yields **232,268,094.14**, matching Power BI.
- Each basket must agree within 0.005 source units. Price and quantity checks use the same tolerance.
- The annual query compares consecutive years in this complete three-year series. The monthly query matches calendar months. Power BI can also compare selected visible years.
- The full-period checks stay fixed when you change the example order. Review exceptions before updating any baseline for a newer snapshot.
