-- Fixed acceptance values for the published snapshot. Rebaseline only after review.
CREATE VIEW checks AS
SELECT metric, actual, expected, actual IS NOT DISTINCT FROM expected AS passed
FROM (VALUES
 ('Orders', (SELECT count(*) FROM service), 50000),
 ('Buyers', (SELECT count(*) FROM buyers), 21671),
 ('Repeat buyers', (SELECT count(*) FROM buyers WHERE purchases>1), 14819),
 ('Order value', (SELECT round(sum(amount),2) FROM orders), 232268094.14),
 ('Average order', (SELECT round(avg(amount),2) FROM orders), 4645.36),
 ('Lines', (SELECT count(*) FROM items), 225238),
 ('Units', (SELECT sum(qty) FROM items), 449854),
 ('Item value', (SELECT round(sum(line_value),2) FROM items), 232268094.14),
 ('Basket or service exceptions', (SELECT count(*) FROM exceptions), 0),
 ('Price exceptions', (SELECT count(*) FROM items WHERE abs(price*qty-line_value)>=0.005), 0),
 ('Top three share %', (SELECT round(sum(pct),2) FROM category_mix WHERE position<=3), 39.36),
 ('Delayed', (SELECT count(*) FROM orders WHERE status<>'On Time'), 14884),
 ('Significantly delayed', (SELECT count(*) FROM orders WHERE status='Significantly Delayed'), 4991),
 ('Average rating', (SELECT round(avg(rating),2) FROM service), 4.05),
 ('Campaign spend', (SELECT round(sum(spend),2) FROM campaigns), 741076.74),
 ('Attributed revenue', (SELECT round(sum(attributed),2) FROM campaigns), 2973538.02),
 ('ROAS', (SELECT round(sum(attributed)/nullif(sum(spend),0),2) FROM campaigns), 4.01),
 ('Product days', (SELECT count(*) FROM inventory), 259752),
 ('Received', (SELECT sum(received) FROM inventory), 259530),
 ('Flagged', (SELECT countif(flagged) FROM inventory), 129772),
 ('Example order', (SELECT round(sum(line_value),2) FROM items WHERE order_id=194880010), 6868.37)
) AS v(metric,actual,expected);
SELECT * FROM checks ORDER BY metric;
SELECT CASE WHEN bool_and(passed) THEN 'PASS' ELSE error('Snapshot mismatch. Inspect checks above.') END AS validation FROM checks;
