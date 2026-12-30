-- Check one row per order before reporting. Surface mismatches instead of deleting them.
CREATE VIEW exceptions AS
WITH basket AS (
  SELECT order_id, sum(line_value) AS basket_value FROM items GROUP BY order_id
)
SELECT o.order_id, o.amount, b.basket_value
FROM orders o LEFT JOIN basket b USING(order_id)
LEFT JOIN delivery d USING(order_id) LEFT JOIN feedback f USING(order_id)
WHERE b.order_id IS NULL OR abs(o.amount - b.basket_value) >= 0.005
   OR d.status IS DISTINCT FROM o.status OR f.order_id IS NULL;

SELECT count(*) AS orders_to_review FROM exceptions;
SELECT count(*) AS lines, count(*) - count(DISTINCT (order_id, product_id)) AS repeated_product_lines,
       count(*) FILTER (WHERE abs(price * qty - line_value) >= 0.005) AS price_exceptions
FROM items;
SELECT count(*) AS sku_count, count(DISTINCT product) AS unique_names FROM products;
SELECT min(ordered) AS first_order, max(ordered) AS last_order,
       count(DISTINCT ordered) AS days_with_orders FROM orders;
