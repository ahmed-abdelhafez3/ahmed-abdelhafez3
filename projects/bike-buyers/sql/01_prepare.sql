-- Deduplicate complete source rows. A conflicting record for an ID fails the primary key.
CREATE VIEW unique_source AS SELECT DISTINCT * FROM raw_sheet;
CREATE TABLE customers (
  id BIGINT PRIMARY KEY,
  gender VARCHAR NOT NULL CHECK (gender IN ('Female','Male')),
  income DECIMAL(14,2) NOT NULL CHECK (income >= 0),
  home_owner VARCHAR NOT NULL CHECK (home_owner IN ('Yes','No')),
  commute VARCHAR NOT NULL,
  age INTEGER NOT NULL CHECK (age >= 0),
  region VARCHAR NOT NULL,
  education VARCHAR NOT NULL,
  purchase VARCHAR NOT NULL CHECK (purchase IN ('Yes','No'))
);
INSERT INTO customers
SELECT ID, CASE trim(Gender) WHEN 'F' THEN 'Female' WHEN 'M' THEN 'Male' END,
       Income, trim("Home Owner"),
       CASE trim("Commute Distance") WHEN '10+ Miles' THEN '10 Miles +'
            ELSE trim("Commute Distance") END,
       Age, nullif(trim(Region),''), nullif(trim(Education),''), trim("Purchased Bike")
FROM unique_source;

CREATE VIEW segments AS
SELECT *, CASE WHEN age<31 THEN 'young' WHEN age<=55 THEN 'middle' ELSE 'old' END AS age_band,
       (purchase='Yes')::INTEGER AS buyer
FROM customers;

-- Use the dashboard's original labels. Compare all nine dashboard fields and the age band.
CREATE VIEW worked AS
SELECT ID, Gender, Income, "Home Owner", "Commute Distance", Age, Region, Education,
       "Purchased Bike", lower(trim("Age baked")) AS age_band
FROM worked_sheet;
CREATE VIEW differences AS
WITH source_rows AS (SELECT * EXCLUDE(buyer) FROM segments)
(SELECT * FROM source_rows EXCEPT ALL SELECT * FROM worked)
UNION ALL
(SELECT * FROM worked EXCEPT ALL SELECT * FROM source_rows);

SELECT (SELECT count(*) FROM raw_sheet) AS source_rows,
       (SELECT count(*) FROM raw_sheet)-(SELECT count(*) FROM unique_source) AS duplicate_rows,
       (SELECT count(*) FROM customers) AS customers,
       (SELECT count(*) FROM differences) AS unmatched_rows;
