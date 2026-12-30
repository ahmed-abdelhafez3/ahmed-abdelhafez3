# Blinkit | Delivery reliability and order value

**How much does the customer experience differ when a delivery is late?** Across 50,000 orders, on-time deliveries averaged **4.50 out of 5**. Significantly delayed deliveries averaged **1.99**. The 2.51-point gap makes severe delays the first place to investigate.

[Dashboard PDF](Blinkit.pdf) · [SQL analysis and ERD](sql/README.md) · [21 validation results](sql/validation.md) · [System design](SYSTEM_DESIGN.md) · [Download project ZIP](https://github.com/ahmed-abdelhafez3/ahmed-abdelhafez3/archive/refs/heads/main.zip)

| Order value | Ordering customers | Units sold | Delayed orders |
|---:|---:|---:|---:|
| 232.27M | 21,671 | 449,854 | 14,884 |

The order snapshot covers **1 January 2023 through 30 December 2025**. All amounts use the original source units. The dataset does not identify a currency.

## How to explore the project

- **Power BI Desktop** — Extract the ZIP, open `projects/blinkit` and run [Restore.cmd](Restore.cmd) on Windows. It joins [part 1](Blinkit.pbix.001) and [part 2](Blinkit.pbix.002), verifies the file hash and restores `Blinkit_Complete.pbix`.
- **SQL** — [Run the analysis](sql/README.md) against the restored report. DuckDB checks the embedded data independently of DAX. All 50,000 baskets reconciled with their 225,238 lines.
- **Quick tour** — Start with [Overview](#01-overview), inspect [Delivery](#05-delivery) and trace an example in [Order details](#10-order-details). Select any screenshot to enlarge it.

## 01 Overview

The executive view puts order volume, customer reach and service quality alongside monthly trends. Use the year and month filters to narrow the period.

**What stands out** — The average order was **4,645.36** and the average rating was **4.05**. The overall score hides large differences between delivery groups.

![Executive KPIs, monthly order value and delivery status](screenshots/01_Overview.webp)

## 02 Trends

Compare order value and volume across equivalent months and quarters. The annual table shows how much changed from the previous visible year.

**What changed** — Order value fell **0.40%** in 2025. There were 156 fewer orders than in 2024, while average order value rose from 4,629.95 to 4,654.92. June fell 9.64% year over year and August grew 10.31%. Compare campaign timing and availability in those two months.

![Monthly and quarterly comparisons with annual totals](screenshots/02_Trends.webp)

## 03 Products

Use the category filter and sortable SKU table to see which individual products contribute the most item value.

**Where to focus** — Instant & Frozen Food, Baby Care and Cold Drinks & Juices contributed **39.36%** of item value. Prioritize availability checks in those categories. Use product IDs for ranking because 237 IDs share 236 distinct names.

![Category contribution and products ranked by line value](screenshots/03_Products.webp)

## 04 Customers

Compare customer segments, payment methods and areas using distinct buyers from actual orders.

**Who came back** — **14,819 of 21,671** buyers placed more than one order. Customers labelled Inactive contributed 25.20% of value. Verify when the label was assigned before using it for a reactivation campaign.

![Segment value, payment mix and area performance](screenshots/04_Customers.webp)

## 05 Delivery

Read the delivery status, minutes relative to the promise and rating together. Negative deviations indicate early arrival.

**Where to investigate** — **4,991** significantly delayed orders averaged 23 minutes late and a 1.99 rating. The 9,893 slightly delayed orders averaged 10.5 minutes late and a 3.50 rating. Compare similar areas and periods before drawing causal conclusions.

![Delivery status, customer ratings and minutes from promise](screenshots/05_Delivery.webp)

## 06 Marketing

Filter campaigns by channel and campaign date. Compare attributed revenue with spend separately from order sales.

**Which channel leads** — App generated the most attributed revenue at **772,373.01**. SMS had the highest aggregate ROAS at **4.03×**, just above the overall 4.01×. Check attribution rules before changing budgets because the stored ROAS values average 2.74×.

![Channel spend, conversions, click-through rates and ROAS](screenshots/06_Marketing.webp)

## 07 Inventory

Compare stock received across categories and count product-day records carrying a damage flag.

**What needs verification** — **129,772 of 259,752** records were flagged. That 49.96% measures flagged observations. Estimating lost units requires a damaged quantity field. Estimating stockouts also requires on-hand inventory.

![Inventory receipts and damage flags at product-day level](screenshots/07_Inventory.webp)

## 08 Orders

Filter the transaction list by date, delivery status, payment and segment. Right-click an order ID and choose **Drill through → Order details**.

**Why inspect the records** — On 30 December 2025, order **303550059** arrived two minutes after its promise and was classified On Time. A rule that counts every positive deviation as late would change the reported delay rate.

![Latest transactions with status, payment, value and feedback](screenshots/08_Orders.webp)

## 09 Insights

This page summarizes the full snapshot. Its values stay fixed as you change slicers elsewhere. Reset other pages before comparing them with this view.

**Decision priorities** — Investigate the severe-delay group first, then review supply for the three categories contributing **91.43M** in item value. Reconcile ROAS and confirm the inventory flag definition before allocating budget or estimating losses.

![Full-period findings, decision priorities and limitations](screenshots/09_Insights.webp)

## 10 Order details

Drill-through carries the chosen order into this page. Use **Back** to return to the filtered transaction list.

**Example** — Order **194880010** arrived 20 minutes late and received a rating of 3. Its nine units across four products sum to **6,868.37**. Cold Drinks & Juices contributed the largest amount at 2,388.03.

![Drill-through showing the four products in order 194880010](screenshots/10_Order_details.webp)

## 11 Order profile

Use the Order ID selector for a direct lookup. Reset slicers to compare the selected basket with all orders.

**How to read the totals** — The unfiltered view covers **449,854 units** across 50,000 orders, about nine units per order. The example above has a typical unit count but a value about 48% above the overall average.

![Direct Order ID lookup with all orders selected](screenshots/11_Order_profile.webp)

[Back to overview](#01-overview) · [Read the business queries](sql/03_analysis.sql) · [Review the checks](sql/04_validate.sql)
