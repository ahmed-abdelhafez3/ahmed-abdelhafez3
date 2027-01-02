# Bike Buyers | System analysis & design

[Case study](README.md)

## Objective

Help a marketing analyst compare customer group sizes with bicycle purchase rates. The workbook is an exploratory dashboard; it does not score individual leads or estimate campaign lift.

## Excel workflow

1. Inspect the source customer worksheet.
2. Prepare the working customer data and remove exact duplicate rows.
3. Build PivotTables for purchase status, commute distance, age and customer demographics.
4. Build PivotCharts and KPI cards from the PivotTables.
5. Add slicers so viewers can filter the dashboard by the available customer attributes.
6. Compare the number of customers and buyers alongside each purchase rate.

```mermaid
flowchart TD
 A[Source customer worksheet] --> B[Clean and prepare data in Excel]
 B --> C[PivotTables]
 C --> D[PivotCharts and KPI cards]
 D --> E[Interactive slicers]
 E --> F[Compare customer segments]
```

## Measures and validation

- **Customers:** distinct customers in the selected segment.
- **Buyers:** customers with a Yes purchase decision.
- **Non-buyers:** customers with a No purchase decision.
- **Purchase rate:** buyers divided by customers in the selected segment.

| Check | Expected result |
| --- | ---: |
| Unique customers | 1,000 |
| Buyers | 481 |
| Non-buyers | 519 |
| Overall purchase rate | 48.1% |
| 2–5 mile commute group | 95 buyers out of 162 customers |

The source dataset records purchase decisions and customer attributes. It does not contain transaction prices or sales revenue. Refresh the PivotTables after changing the source data, then verify that slicers still control the intended charts.
