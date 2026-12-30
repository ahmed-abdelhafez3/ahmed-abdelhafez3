# Bike Buyers | Who buys a bicycle?

**Which commuters should a bike retailer reach first?** Customers traveling 0–1 miles account for **200 of 481 buyers**. The 2–5 mile group has the highest purchase rate at **58.6%**, but the pattern varies by region. A campaign test should track both audience size and purchase rate.

[Excel workbook](Bike_Buyers.xlsx) · [Full-size dashboard](dashboard.webp) · [SQL walkthrough](sql/README.md) · [30 validation checks](sql/validation.md) · [System design](SYSTEM_DESIGN.md)

| Customers | Buyers | Non-buyers | Purchase rate |
|---:|---:|---:|---:|
| 1,000 | 481 | 519 | 48.1% |

[![Bike Buyers Excel dashboard with filters on the left, four customer charts in the center and three KPI cards on the right](dashboard.webp)](dashboard.webp)

## Explore the dashboard

Open **dishboard** in desktop Excel. This is the original worksheet name. Filter by gender, region or education on the left. Read the customer count alongside the buyer count before comparing purchase rates. Clear the slicers to return to the full sample shown above.

The cards count unique customers and buyers. Purchase rate equals buyers divided by customers in the selected group. The dataset records a purchase decision and contains no transaction prices or sales revenue.

### 1. Average income by gender and home ownership

In the upper-left chart, **Yes** means the customer owns a home. In the other three charts, **Yes** means the customer bought a bicycle.

| Gender | Non-owner income | Homeowner income |
|---|---:|---:|
| Female | $51,465 | $56,054 |
| Male | $59,375 | $57,464 |

Average income is higher among female homeowners and lower among male homeowners relative to non-owners of the same gender. The direction changes between groups. This chart alone cannot establish whether income predicts a bike purchase.

### 2. Purchase status by commute distance

The upper-right chart compares counts. The SQL analysis divides buyers by all customers in each distance band to make groups of different sizes comparable.

| Commute | Customers | Buyers | Non-buyers | Purchase rate |
|---|---:|---:|---:|---:|
| 0–1 miles | 366 | **200** | 166 | 54.6% |
| 1–2 miles | 169 | 77 | 92 | 45.6% |
| 2–5 miles | 162 | 95 | 67 | **58.6%** |
| 5–10 miles | 192 | 76 | 116 | 39.6% |
| 10+ miles | 111 | 33 | 78 | 29.7% |

The shortest commute group contributes **41.6% of all buyers**. The 2–5 mile group leads the overall rate by 10.5 percentage points. The 10+ mile group has the lowest rate, at 29.7%.

### 3. Purchase status by age band

The lower-left chart uses three age bands. Customers aged 31–55 account for 71.9% of the sample and **80.7% of buyers**. Their higher buyer count reflects both a larger group and a higher purchase rate.

| Age | Customers | Buyers | Purchase rate |
|---|---:|---:|---:|
| Under 31 | 110 | 39 | 35.5% |
| 31–55 | 719 | 388 | 54.0% |
| 56+ | 171 | 54 | 31.6% |

### 4. Customers and buyers by individual age

The lower-right line chart compares buyer and non-buyer counts at each observed age. The highest buyer count occurs at **age 36**, with 30 buyers among 37 customers. Ages 37 and 38 also stand out with 28 and 29 buyers. These small groups make single-year comparisons sensitive to a few observations. Use the wider bands for planning.

## Does the commute pattern hold across regions?

The [regional SQL query](sql/03_segments.sql) compares the 2–5 mile segment with all customers in the same region. Reproduce the comparison in Excel by selecting each region in turn.

| Region | Buyers / customers at 2–5 miles | Segment rate | Regional rate |
|---|---:|---:|---:|
| North America | 70 / 103 | 68.0% | 43.3% |
| Europe | 14 / 40 | 35.0% | 49.3% |
| Pacific | 11 / 19 | 57.9% | 58.9% |

North America contributes 70 of the 95 buyers in this distance band. In Europe the segment trails its regional average, and the Pacific sample includes only 19 customers.

**Recommended test** — Start in North America. Within the 0–1 and 2–5 mile groups, randomly assign eligible customers to a commuter offer or a holdout. Compare incremental purchases per 100 customers over the same period. The observed rates provide a starting point for a test and cannot establish campaign lift.

## Reproduce the analysis

1. Inspect **bike_buyers** for the 1,026 original rows. Removing 26 exact repeats leaves 1,000 unique customers.
2. Compare **worked sheet** with **pivot table** to trace the chart totals. The SQL workflow independently reconstructs the dashboard fields from the raw rows.
3. Follow the [local SQL instructions](sql/README.md). The reconstructed fields matched the working sheet for all customers. [All 30 checks passed](sql/validation.md).

[Return to the dashboard](#explore-the-dashboard)
