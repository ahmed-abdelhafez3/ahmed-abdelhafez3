-- Fixed baseline from the workbook and unfiltered dashboard. Do not replace it automatically.
CREATE VIEW checks AS
SELECT metric, actual, expected, actual IS NOT DISTINCT FROM expected AS passed
FROM (VALUES
 ('Source rows',(SELECT count(*) FROM raw_sheet),1026),
 ('Exact duplicates',(SELECT count(*) FROM raw_sheet)-(SELECT count(*) FROM unique_source),26),
 ('Differences from worked sheet',(SELECT count(*) FROM differences),0),
 ('Customers',(SELECT count(DISTINCT id) FROM customers),1000),
 ('Buyers',(SELECT sum(buyer) FROM segments),481),
 ('Non-buyers',(SELECT countif(buyer=0) FROM segments),519),
 ('Purchase rate pct',(SELECT round(100*avg(buyer),1) FROM segments),48.1),
 ('Female non-owner income',(SELECT mean_income FROM income_groups WHERE gender='Female' AND home_owner='No'),51465),
 ('Female owner income',(SELECT mean_income FROM income_groups WHERE gender='Female' AND home_owner='Yes'),56054),
 ('Male non-owner income',(SELECT mean_income FROM income_groups WHERE gender='Male' AND home_owner='No'),59375),
 ('Male owner income',(SELECT mean_income FROM income_groups WHERE gender='Male' AND home_owner='Yes'),57464),
 ('0-1 buyers',(SELECT buyers FROM commutes WHERE commute='0-1 Miles'),200),
 ('1-2 buyers',(SELECT buyers FROM commutes WHERE commute='1-2 Miles'),77),
 ('2-5 buyers',(SELECT buyers FROM commutes WHERE commute='2-5 Miles'),95),
 ('5-10 buyers',(SELECT buyers FROM commutes WHERE commute='5-10 Miles'),76),
 ('10+ buyers',(SELECT buyers FROM commutes WHERE commute='10 Miles +'),33),
 ('0-1 non-buyers',(SELECT non_buyers FROM commutes WHERE commute='0-1 Miles'),166),
 ('1-2 non-buyers',(SELECT non_buyers FROM commutes WHERE commute='1-2 Miles'),92),
 ('2-5 non-buyers',(SELECT non_buyers FROM commutes WHERE commute='2-5 Miles'),67),
 ('5-10 non-buyers',(SELECT non_buyers FROM commutes WHERE commute='5-10 Miles'),116),
 ('10+ non-buyers',(SELECT non_buyers FROM commutes WHERE commute='10 Miles +'),78),
 ('Under 31 buyers',(SELECT buyers FROM age_groups WHERE age_band='young'),39),
 ('31-55 buyers',(SELECT buyers FROM age_groups WHERE age_band='middle'),388),
 ('56+ buyers',(SELECT buyers FROM age_groups WHERE age_band='old'),54),
 ('Under 31 non-buyers',(SELECT non_buyers FROM age_groups WHERE age_band='young'),71),
 ('31-55 non-buyers',(SELECT non_buyers FROM age_groups WHERE age_band='middle'),331),
 ('56+ non-buyers',(SELECT non_buyers FROM age_groups WHERE age_band='old'),117),
 ('Age 36 buyers',(SELECT buyers FROM age_detail WHERE age=36),30),
 ('Age chart population',(SELECT sum(customers) FROM age_detail),1000),
 ('Age chart buyers',(SELECT sum(buyers) FROM age_detail),481)
) AS v(metric,actual,expected);
SELECT * FROM checks ORDER BY metric;
SELECT CASE WHEN bool_and(passed) THEN 'PASS' ELSE error('Workbook mismatch. Inspect checks above.') END AS validation FROM checks;
