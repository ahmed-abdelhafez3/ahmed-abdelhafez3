-- 01 | Executive totals. A customer counts once across all years.
SELECT count(*) AS orders, count(DISTINCT customer_id) AS buyers,
       round(sum(amount),2) AS total_value, round(avg(amount),2) AS avg_order,
       round(avg(rating),2) AS avg_rating FROM service;

-- 02 | Compare calendar years, then match the same month one year earlier.
WITH annual AS (
  SELECT year(ordered) AS yr, count(*) AS orders, sum(amount) AS sales, avg(amount) AS aov
  FROM orders GROUP BY yr
)
SELECT yr, orders, round(sales,2) AS order_value, round(aov,2) AS avg_order,
       round(100*(sales/nullif(lag(sales) OVER (ORDER BY yr),0)-1),2) AS yoy_pct
FROM annual ORDER BY yr;

WITH monthly AS (
  SELECT date_trunc('month',ordered) AS period, sum(amount) AS sales, count(*) AS orders
  FROM orders GROUP BY period
)
SELECT m.period, m.orders, round(m.sales,2) AS order_value,
       round(100*(m.sales/nullif(p.sales,0)-1),2) AS yoy_pct
FROM monthly m LEFT JOIN monthly p ON m.period=p.period + INTERVAL '1 year'
ORDER BY m.period;

-- 03 | Which categories drive basket value? Rank SKUs inside each category.
CREATE VIEW category_mix AS
WITH totals AS (
  SELECT category, sum(line_value) AS sales, sum(qty) AS units
  FROM items JOIN products USING(product_id) GROUP BY category
)
SELECT *, row_number() OVER (ORDER BY sales DESC, category) AS position,
       100*sales/nullif(sum(sales) OVER (),0) AS pct FROM totals;
SELECT position, category, units, round(sales,2) AS item_value,
       round(pct,2) AS share_pct, round(sum(pct) OVER (ORDER BY position),2) AS running_pct
FROM category_mix ORDER BY position;

SELECT category, product_id, product, round(sum(line_value),2) AS item_value
FROM items JOIN products USING(product_id) GROUP BY category, product_id, product
QUALIFY row_number() OVER (PARTITION BY category ORDER BY sum(line_value) DESC, product_id)=1
ORDER BY item_value DESC;

-- 04 | Count repeat buyers from actual orders, regardless of segment labels.
CREATE VIEW buyers AS
SELECT customer_id, segment, count(*) AS purchases, sum(amount) AS sales
FROM service GROUP BY customer_id, segment;
SELECT segment, count(*) AS customers, countif(purchases>1) AS repeat_buyers,
       round(sum(sales),2) AS order_value, round(100*sum(sales)/sum(sum(sales)) OVER (),2) AS share_pct
FROM buyers GROUP BY segment ORDER BY order_value DESC;
SELECT area, count(*) AS orders, count(DISTINCT customer_id) AS buyers,
       round(sum(amount),2) AS order_value FROM service GROUP BY area ORDER BY order_value DESC LIMIT 5;

-- 05 | Compare ratings at the order grain. Negative deviations mean early arrivals.
SELECT status, count(*) AS orders, round(100*count(*)/sum(count(*)) OVER (),2) AS share_pct,
       round(avg(rating),2) AS rating_mean, round(avg(deviation),1) AS minutes_vs_promise,
       round(avg(km),2) AS mean_km FROM service GROUP BY status ORDER BY orders DESC;

-- 06 | Campaign attribution has its own date range and denominator.
SELECT coalesce(channel,'All channels') AS source, sum(clicks) AS clicks, sum(conversions) AS conversions,
       round(sum(spend),2) AS cost, round(sum(attributed),2) AS revenue,
       round(100*sum(clicks)/nullif(sum(impressions),0),2) AS ctr_pct,
       round(sum(attributed)/nullif(sum(spend),0),2) AS roas,
       round(avg(stored_roas),2) AS mean_recorded_roas
FROM campaigns GROUP BY ROLLUP(channel) ORDER BY revenue DESC;

-- 07 | A flag belongs to a product-day. Received units use a different denominator.
SELECT coalesce(category,'All categories') AS product_group, count(*) AS observations,
       sum(received) AS received_units, countif(flagged) AS flagged_days,
       round(100*avg(flagged::INT),2) AS flagged_pct
FROM inventory JOIN products USING(product_id) GROUP BY ROLLUP(category) ORDER BY observations DESC;

-- 08 | Most recent transactions, with deterministic ordering inside each day.
SELECT ordered, order_id, payment, status, round(amount,2) AS order_value, rating, deviation
FROM service ORDER BY ordered DESC, order_id LIMIT 5;

-- 09 | Quantify the service gap and category concentration independently.
SELECT countif(status <> 'On Time') AS delayed,
       round(100*countif(status <> 'On Time')/count(*),2) AS delayed_pct,
       round(avg(rating) FILTER (status='On Time') -
             avg(rating) FILTER (status='Significantly Delayed'),2) AS rating_gap,
       (SELECT round(sum(pct),2) FROM category_mix WHERE position<=3) AS top_three_pct
FROM service;

-- 10 and 11 | Select another order with --order ID.
SELECT order_id, ordered, status, payment, round(amount,2) AS order_value, rating, deviation
FROM service WHERE order_id=getvariable('selected_order');
SELECT product_id, product, category, sum(qty) AS units, round(sum(line_value),2) AS item_value
FROM items JOIN products USING(product_id) WHERE order_id=getvariable('selected_order')
GROUP BY product_id, product, category ORDER BY item_value DESC;
