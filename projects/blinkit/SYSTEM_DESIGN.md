# Blinkit | System analysis & design

[Case study](README.md)

Operations managers need to isolate delayed orders. Merchandising teams need category contribution. Analysts need to trace summary figures to orders without multiplying totals by the number of items.

## Logical reporting flow

```mermaid
flowchart TD
 A[Order records] --> B[Order totals and delivery outcomes]
 C[Order lines] --> D[Product and category totals]
 E[Campaign records] --> F[Spend and attribution]
 B --> G[Executive overview]
 D --> G
 F --> H[Marketing review]
 B --> I[Order profile]
 C --> I
```

## Metric and interaction checks

| Check | Baseline or expected behavior |
| --- | --- |
| Order grain | Count 50,000 orders separately from 225,238 item lines |
| Average order value | 232.27M divided by 50,000 is approximately 4,645 |
| Delay rate | 14,884 divided by 50,000 rounds to 29.77% |
| Severity | Significant delays are a subset of all delayed orders |
| Drill into an order | Show only its lines and count the order value once |
| Reset filters | Restore the overview baseline |

These are acceptance criteria derived from the report snapshot. On refresh, reconcile order and item totals and check date coverage. Validate the damage indicator before using inventory flags as financial losses.
