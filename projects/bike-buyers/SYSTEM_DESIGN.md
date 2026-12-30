# Bike Buyers | System analysis & design

[Case study](README.md)

A marketing analyst needs to compare audience size with purchase likelihood. The dashboard supports exploration of the customer sample. It does not score individual leads or estimate campaign lift.

```mermaid
flowchart TD
 A[Source worksheet] --> B[Working data by customer ID]
 B --> C[PivotTables]
 C --> D[Dashboard charts and slicers]
 B --> E[Independent commute counts]
 D --> F[Compare segments]
 E --> F
```

## Measurement and validation

Keep one record per customer ID. Within each commute group, divide the count of Yes responses by the count of valid Yes and No responses. Recalculate the total from counts to avoid giving small groups equal weight.

| Test | Expected result |
| --- | --- |
| Customer identifiers | 1,000 distinct IDs in 1,000 working rows |
| Purchase field | 481 Yes and 519 No |
| Segment totals | 366 + 169 + 162 + 192 + 111 = 1,000 |
| 2–5 mile group | 95 buyers out of 162 customers |
| Clear all filters | Restore the full customer population |

When adding customers, check the PivotTable source range, refresh the pivots and confirm that each slicer still controls its intended charts. The original workbook uses an irregular marital-status header. Verify the field mapping before automating imports.
