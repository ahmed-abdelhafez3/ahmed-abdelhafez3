# Blinkit · Delivery reliability and order value

[View the full PDF](Blinkit.pdf) · [System analysis & design](SYSTEM_DESIGN.md) · [Download the portfolio ZIP](https://github.com/ahmed-abdelhafez3/ahmed-abdelhafez3/archive/refs/heads/main.zip)

**Where should operations investigate first?** I compared delivery performance and ratings across 50,000 orders from 2023–2025. The largest rating gap appears among significantly delayed deliveries.

![Blinkit executive overview](overview.png)

## What the report shows

| Signal | Evidence | Decision |
| --- | --- | --- |
| Delivery | 14,884 delayed orders, including 4,991 significantly delayed | Investigate the most severe delays by period and service area first |
| Customer ratings | 4.50 on time, 3.50 slightly delayed, 1.99 significantly delayed | Compare similar orders before attributing rating changes to timing |
| Product mix | Three categories account for 91.43M of 232.27M in item value | Monitor availability in these categories |
| Marketing | Aggregate attributed revenue divided by spend is 4.01×, while mean stored ROAS is 2.74× | Check weighting and attribution before reallocating spend |

The source does not specify currency. Ratings show an association. A controlled operational test would help estimate the effect of changing delivery times.

## Explore the report

Start with Overview, select a period and inspect Delivery. Use Order profile for individual orders. Reset slicers before comparing with Insights, which summarizes the full snapshot.

For Power BI Desktop, extract the portfolio ZIP, open `projects/blinkit` and run [Restore.cmd](Restore.cmd) on Windows. It combines [part 1](Blinkit.pbix.001) and [part 2](Blinkit.pbix.002) and checks the original file hash. Open **Blinkit_Complete.pbix**. Both parts are required.

Manual alternative in Command Prompt, from the same directory

```bat
copy /b Blinkit.pbix.001+Blinkit.pbix.002 Blinkit_Complete.pbix
```
