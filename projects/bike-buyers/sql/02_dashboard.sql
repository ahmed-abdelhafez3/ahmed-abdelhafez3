-- KPI cards. Use a ratio of counts, never the unweighted average of subgroup rates.
SELECT count(*) AS customers, sum(buyer) AS buyers, count(*)-sum(buyer) AS non_buyers,
       round(100*avg(buyer),1) AS purchase_pct FROM segments;

-- Chart 1. Yes and No refer to home ownership only in this chart.
CREATE VIEW income_groups AS
SELECT gender, home_owner, count(*) AS customers, round(avg(income),0) AS mean_income
FROM segments GROUP BY gender, home_owner;
SELECT * FROM income_groups ORDER BY gender, home_owner;

-- Chart 2. Compare reach and purchase rate separately.
CREATE VIEW commutes AS
WITH totals AS (
 SELECT commute, count(*) AS customers, sum(buyer) AS buyers, 100*avg(buyer) AS rate
 FROM segments GROUP BY commute
)
SELECT *, customers-buyers AS non_buyers,
       dense_rank() OVER (ORDER BY buyers DESC) AS volume_rank,
       dense_rank() OVER (ORDER BY rate DESC) AS rate_rank,
       100*buyers/nullif(sum(buyers) OVER (),0) AS buyer_share,
       rate-100*sum(buyers) OVER ()/sum(customers) OVER () AS gap_pp
FROM totals;
SELECT commute, customers, buyers, non_buyers, round(rate,2) AS purchase_pct,
       round(buyer_share,2) AS buyer_share_pct, round(gap_pp,2) AS gap_points,
       volume_rank, rate_rank FROM commutes ORDER BY rate_rank;

-- Charts 3 and 4. Counts and denominator by age band and individual age.
CREATE VIEW age_groups AS
SELECT age_band, count(*) AS customers, sum(buyer) AS buyers, count(*)-sum(buyer) AS non_buyers,
       round(100*avg(buyer),2) AS purchase_pct,
       round(100*sum(buyer)/sum(sum(buyer)) OVER (),2) AS buyer_share_pct
FROM segments GROUP BY age_band;
SELECT * FROM age_groups ORDER BY customers DESC;
CREATE VIEW age_detail AS
SELECT age, count(*) AS customers, sum(buyer) AS buyers, count(*)-sum(buyer) AS non_buyers
FROM segments GROUP BY age;
SELECT * FROM age_detail ORDER BY age;
