CREATE DATABASE Marketing_Analysis;
USE Marketing_Analysis;
DROP TABLE IF EXISTS marketing_campaigns;

CREATE TABLE marketing_campaigns (
    id INT PRIMARY KEY,
    c_date DATE,
    campaign_name VARCHAR(100),
    category VARCHAR(50),
    campaign_id INT,
    impressions INT,
    mark_spent DECIMAL(12,2),
    clicks INT,
    leads INT,
    orders INT,
    revenue DECIMAL(12,2)
);

SELECT COUNT(id) FROM marketing_campaigns;
SELECT * FROM marketing_campaigns LIMIT 10 ;

SELECT
    SUM(impressions IS NULL) AS Missing_DATA_A,
    SUM(mark_spent IS NULL) AS Missing_DATA_B,
    SUM(clicks IS NULL) AS Missing_DATA_C,
    SUM(leads IS NULL) AS Missing_DATA_D,
    SUM(orders IS NULL) AS Missing_DATA_E,
    SUM(revenue IS NULL) AS Missing_DATA_F
FROM marketing_campaigns;

SELECT COUNT(*) AS IMPROPER_FUNNEL
FROM marketing_campaigns
WHERE clicks > impressions
OR leads > clicks
OR orders > leads;

SELECT COUNT(*) AS INCORRECT_DATA
FROM marketing_campaigns
WHERE mark_spent < 0 OR revenue < 0 OR impressions < 0 OR 
clicks < 0 OR leads < 0 OR orders < 0;


SELECT campaign_name ,
SUM(clicks) / NULLIF(SUM(impressions), 0) AS CTR
FROM marketing_campaigns
GROUP BY campaign_name;

SELECT campaign_name ,
SUM(mark_spent) / NULLIF(SUM(clicks),0) AS CPC
FROM marketing_campaigns
GROUP BY campaign_name ;

SELECT campaign_name,
SUM(leads) / NULLIF(SUM(clicks), 0) AS CONVERSION_RATE_C2L
FROM marketing_campaigns 
GROUP BY campaign_name;

SELECT campaign_name ,
SUM(mark_spent) / NULLIF(SUM(clicks),0) AS CPL 
FROM marketing_campaigns 
GROUP BY campaign_name ;

SELECT campaign_name,
SUM(orders) / NULLIF(SUM(leads), 0) AS CONVERSION_RATE_L2O
FROM marketing_campaigns
GROUP BY campaign_name;

SELECT campaign_name,
SUM(mark_spent) / NULLIF(SUM(orders), 0) AS CAC
FROM marketing_campaigns
GROUP BY campaign_name;

SELECT campaign_name,
SUM(revenue) / NULLIF(SUM(orders), 0) AS AOV
FROM marketing_campaigns
GROUP BY campaign_name;

SELECT campaign_name,
SUM(revenue) - SUM(mark_spent) AS GROSS_PROFIT
FROM marketing_campaigns
GROUP BY campaign_name;

SELECT campaign_name,
(SUM(revenue) - SUM(mark_spent)) / NULLIF(SUM(mark_spent), 0) AS ROMI
FROM marketing_campaigns
GROUP BY campaign_name;

SELECT Mc.c_date,
SUM(mark_spent) AS SPEND,
SUM(revenue) AS REVENUE ,
SUM(revenue)-SUM(mark_spent) AS GROSS
FROM marketing_campaigns AS Mc
GROUP BY Mc.c_date
ORDER BY Mc.c_date;

SELECT Mc.c_date,
SUM(revenue) AS DAILY_REVENUE
FROM marketing_campaigns AS Mc
GROUP BY Mc.c_date
ORDER BY SUM(revenue) DESC
LIMIT 10 ;

SELECT Mc.c_date,
SUM(revenue) AS DAILY_REVENUE
FROM marketing_campaigns AS Mc
GROUP BY Mc.c_date
ORDER BY SUM(revenue) ASC
LIMIT 10 ;

SELECT Mc.c_date,
SUM(mark_spent) AS SPEND,
SUM(revenue) AS REVENUE,
(SUM(revenue) - SUM(mark_spent)) / NULLIF(SUM(mark_spent), 0) AS ROMI
FROM marketing_campaigns as Mc
GROUP BY MC.c_date
ORDER BY MC.c_date;

SELECT Mc.c_date,
SUM(orders) / NULLIF(SUM(leads), 0) AS COVERSION_L2O
FROM marketing_campaigns as Mc
GROUP BY Mc.c_date
ORDER BY Mc.c_date;

SELECT c_date,
SUM(revenue) AS DAILY_REVENUE,
LAG(SUM(revenue)) OVER(ORDER BY c_date) AS LASTDAY_REVENUE,
SUM(revenue) - LAG(SUM(revenue)) OVER (ORDER BY c_date) AS REVENUE_CHANGE
FROM marketing_campaigns
GROUP BY c_date
ORDER BY c_date;

SELECT c_date,
SUM(revenue) AS DAILY_REVENUE,
LAG(SUM(revenue)) OVER(ORDER BY c_date) AS LASTDAY_REVENUE,
SUM(revenue) - LAG(SUM(revenue)) OVER (ORDER BY c_date) AS REVENUE_CHANGE
FROM marketing_campaigns
GROUP BY c_date
ORDER BY c_date;

CREATE VIEW FULL_CAMPAIGN_SUMMARY AS
SELECT campaign_name,
SUM(impressions) AS IMPRESSIONS,
SUM(clicks) AS CLICKS,
SUM(leads) AS LEADS,
SUM(orders) AS ORDERS,
SUM(mark_spent) AS SPEND,
SUM(revenue) AS REVENUE,
(SUM(revenue) - SUM(mark_spent)) / NULLIF(SUM(mark_spent), 0) AS ROMI
FROM marketing_campaigns
GROUP BY campaign_name;

SELECT * FROM FULL_CAMPAIGN_SUMMARY ;

CREATE VIEW CAMPAIGN_FUNNEL_METRICS AS
SELECT campaign_name,
SUM(clicks) / NULLIF(SUM(impressions), 0) AS CTR,
SUM(leads) / NULLIF(SUM(clicks), 0) AS Click_To_Lead_Rate,
SUM(orders) / NULLIF(SUM(leads), 0) AS Lead_To_Order_Rate,
SUM(mark_spent) / NULLIF(SUM(clicks), 0) AS CPC,
SUM(mark_spent) / NULLIF(SUM(leads), 0) AS CPL,
SUM(mark_spent) / NULLIF(SUM(orders), 0) AS CAC,
SUM(revenue) / NULLIF(SUM(orders), 0) AS AOV
FROM marketing_campaigns
GROUP BY campaign_name;

SELECT * FROM CAMPAIGN_FUNNEL_METRICS ;

CREATE VIEW CAMPAIGN_DAILY_PERFORMANCE AS
SELECT c_date,
SUM(mark_spent) AS DAILY_SPEND,
SUM(revenue) AS DAILY_REVENUE,
(SUM(revenue) - SUM(mark_spent)) / NULLIF(SUM(mark_spent), 0) AS ROMI
FROM marketing_campaigns
GROUP BY c_date;

SELECT * FROM CAMPAIGN_DAILY_PERFORMANCE ;