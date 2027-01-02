# Bike Buyers | Customer purchase analysis in Excel

**Question:** Which customer groups are more likely to buy a bicycle?

I built this project in **Microsoft Excel**. The workbook contains the customer data, PivotTables, charts, dashboard KPIs and slicers. No SQL or Python was used in this project.

## Results at a glance

| Customers | Buyers | Non-buyers | Purchase rate |
|---:|---:|---:|---:|
| 1,000 | 481 | 519 | 48.1% |

![Bike Buyers Excel dashboard](dashboard.webp)

## Explore the dashboard

Open the workbook in desktop Excel and use the slicers to filter by gender, region and education. Clear the slicers to return to the full customer sample.

The dashboard compares customer counts and purchase decisions. Purchase rate is calculated as buyers divided by customers in the selected group. The dataset records a purchase decision; it does not contain transaction prices or sales revenue.

## Key observations

### Commute distance

| Commute distance | Customers | Buyers | Non-buyers | Purchase rate |
|---|---:|---:|---:|---:|
| 0–1 miles | 366 | 200 | 166 | 54.6% |
| 1–2 miles | 169 | 77 | 92 | 45.6% |
| 2–5 miles | 162 | 95 | 67 | **58.6%** |
| 5–10 miles | 192 | 76 | 116 | 39.6% |
| 10+ miles | 111 | 33 | 78 | 29.7% |

The 0–1 mile group contributes the largest number of buyers (200). The 2–5 mile group has the highest purchase rate (58.6%). The 10+ mile group has the lowest rate (29.7%).

### Age bands

| Age band | Customers | Buyers | Purchase rate |
|---|---:|---:|---:|
| Under 31 | 110 | 39 | 35.5% |
| 31–55 | 719 | 388 | 54.0% |
| 56+ | 171 | 54 | 31.6% |

The 31–55 group represents the largest share of the sample and buyers. Compare both group size and purchase rate when interpreting the chart.

## Tools and techniques

- Microsoft Excel
- Data cleaning and preparation
- PivotTables and PivotCharts
- Dashboard KPIs
- Interactive slicers and filters

## Files

- [Excel workbook](Bike_Buyers.xlsx)
- [Full-size dashboard image](dashboard.webp)
- [System analysis and design](SYSTEM_DESIGN.md)

