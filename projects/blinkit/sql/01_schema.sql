-- Keep the model's numeric precision until the presentation layer.
CREATE TABLE customers (
  customer_id BIGINT PRIMARY KEY, area VARCHAR NOT NULL, segment VARCHAR NOT NULL
);
INSERT INTO customers SELECT customer_id, nullif(trim(area),''), nullif(trim(customer_segment),'') FROM raw_customers;

CREATE TABLE products (
  product_id BIGINT PRIMARY KEY, product VARCHAR NOT NULL, category VARCHAR NOT NULL
);
INSERT INTO products SELECT product_id, nullif(trim(product_name),''), nullif(trim(category),'') FROM raw_products;

CREATE TABLE orders (
  order_id BIGINT PRIMARY KEY, customer_id BIGINT NOT NULL REFERENCES customers,
  ordered DATE NOT NULL, amount DOUBLE NOT NULL CHECK(amount >= 0),
  status VARCHAR NOT NULL, payment VARCHAR NOT NULL
);
INSERT INTO orders SELECT order_id, customer_id, order_date, order_total,
  nullif(trim(delivery_status),''), nullif(trim(payment_method),'') FROM raw_orders;

-- A product can appear on multiple lines of the same order. Preserve every row.
CREATE TABLE items (
  order_id BIGINT NOT NULL REFERENCES orders, product_id BIGINT NOT NULL REFERENCES products,
  qty INTEGER NOT NULL CHECK(qty > 0), price DOUBLE NOT NULL, line_value DOUBLE NOT NULL
);
INSERT INTO items SELECT order_id, product_id, quantity, unit_price, total_price FROM raw_order_items;

CREATE TABLE delivery (
  order_id BIGINT PRIMARY KEY REFERENCES orders, status VARCHAR NOT NULL,
  deviation DOUBLE NOT NULL, km DOUBLE NOT NULL CHECK(km >= 0)
);
INSERT INTO delivery SELECT order_id, trim(delivery_status), delivery_time_minutes, distance_km FROM raw_delivery_performance;

CREATE TABLE feedback (
  order_id BIGINT PRIMARY KEY REFERENCES orders, rating INTEGER NOT NULL CHECK(rating BETWEEN 1 AND 5)
);
INSERT INTO feedback SELECT order_id, rating FROM raw_customer_feedback;

CREATE TABLE campaigns (
  campaign_id BIGINT PRIMARY KEY, campaign VARCHAR NOT NULL, day_recorded DATE NOT NULL,
  channel VARCHAR NOT NULL, impressions BIGINT, clicks BIGINT, conversions BIGINT,
  spend DOUBLE NOT NULL, attributed DOUBLE NOT NULL, stored_roas DOUBLE
);
INSERT INTO campaigns SELECT campaign_id, trim(campaign_name), date, trim(channel),
  impressions, clicks, conversions, spend, revenue_generated, roas FROM raw_marketing_performance;

CREATE TABLE inventory (
  product_id BIGINT REFERENCES products, day_recorded DATE, received INTEGER NOT NULL,
  flagged BOOLEAN NOT NULL, PRIMARY KEY(product_id, day_recorded)
);
INSERT INTO inventory SELECT product_id, date, stock_received, damaged_stock FROM raw_inventory;

CREATE VIEW service AS
SELECT o.*, c.segment, c.area, d.deviation, d.km, f.rating
FROM orders o JOIN customers c USING(customer_id)
JOIN delivery d USING(order_id) JOIN feedback f USING(order_id);
