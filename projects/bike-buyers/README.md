# Bike Buyers · Who buys a bicycle?

[Excel dashboard](Bike_Buyers.xlsx) · [System analysis & design](SYSTEM_DESIGN.md)

**The largest buyer group and the highest purchase rate are different.** I compared 1,000 unique customers by commute distance. Of these, 481 purchased a bicycle and 519 did not.

| Commute | Customers | Buyers | Purchase rate |
| --- | ---: | ---: | ---: |
| 0–1 miles | 366 | 200 | 54.6% |
| 1–2 miles | 169 | 77 | 45.6% |
| 2–5 miles | 162 | 95 | 58.6% |
| 5–10 miles | 192 | 76 | 39.6% |
| 10+ miles | 111 | 33 | 29.7% |
| **Overall** | **1,000** | **481** | **48.1%** |

## What I would test

The shortest commute group contributes 200 of 481 buyers. The 2–5 mile segment has the highest observed purchase rate, 10.5 percentage points above the sample average. I would test commuter messaging in both groups with a holdout in each, then compare incremental purchases per 100 customers. The sample does not establish that commute distance causes purchases.

## Explore in Excel

Open the workbook in desktop Excel and choose the **dishboard** tab (original worksheet name). Use the dashboard filters to compare groups. The table above was calculated independently from **worked sheet**. Use the **pivot table** tab to inspect the workbook summaries.
