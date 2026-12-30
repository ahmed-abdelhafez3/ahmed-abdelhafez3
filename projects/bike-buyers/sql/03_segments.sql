-- Recreate each slicer separately and show the size of every group.
SELECT coalesce(region,gender,education) AS segment,
       CASE WHEN grouping(region)=0 THEN 'Region' WHEN grouping(gender)=0 THEN 'Gender'
            ELSE 'Education' END AS slicer,
       count(*) AS customers, sum(buyer) AS buyers, round(100*avg(buyer),2) AS purchase_pct
FROM segments GROUP BY GROUPING SETS ((region),(gender),(education))
ORDER BY slicer, purchase_pct DESC;

-- Does the overall commute pattern hold within regions?
WITH regional AS (
 SELECT region, count(*) AS n, 100*avg(buyer) AS baseline FROM segments GROUP BY region
)
SELECT s.region, s.commute, count(*) AS customers, sum(s.buyer) AS buyers,
       round(100*avg(s.buyer),2) AS purchase_pct, round(r.baseline,2) AS regional_pct,
       round(100*avg(s.buyer)-r.baseline,2) AS gap_points
FROM segments s JOIN regional r USING(region)
GROUP BY s.region,s.commute,r.baseline ORDER BY s.region,purchase_pct DESC;
