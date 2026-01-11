-- QUERY 1: Executive Summary (The "Big Picture")
SELECT 
  weight_class,
  COUNT(*) AS total_fights,
  ROUND(AVG(favorite_profit)::numeric, 2) AS avg_favorite_profit_per_100,
  ROUND(AVG(underdog_profit)::numeric, 2) AS avg_underdog_profit_per_100
FROM fact_market_pricing
GROUP BY weight_class
HAVING COUNT(*) > 50
ORDER BY avg_underdog_profit_per_100 DESC;

-- ---------------------------------------------------------

-- QUERY 2: Finish Method Analysis (Do KOs return distribution?)
SELECT 
  method_simplified,
  COUNT(*) AS total_fights,
  ROUND(AVG(favorite_profit)::numeric, 2) AS avg_favorite_profit_per_100
FROM fact_market_pricing
GROUP BY method_simplified
ORDER BY total_fights DESC;

-- ---------------------------------------------------------

-- QUERY 3: Underdog ROI by Finish Method (Where do upsets happen?)
SELECT 
  method_simplified,
  COUNT(*) AS total_fights,
  ROUND(AVG(underdog_profit)::numeric, 2) AS avg_underdog_profit_per_100
FROM fact_market_pricing
GROUP BY method_simplified
ORDER BY total_fights DESC;

-- ---------------------------------------------------------

-- QUERY 4: Finish-method subset Analysis - Favorite Winning by KO/TKO
SELECT 
  weight_class,
  COUNT(*) AS total_fights,
  ROUND(AVG(
    CASE
      WHEN red_odds < blue_odds AND winner = 'Red' AND method_simplified = 'KO/TKO' AND rko_odds IS NOT NULL THEN
        CASE WHEN rko_odds > 0 THEN 100.0 * (rko_odds / 100.0)
             ELSE 100.0 * (100.0 / ABS(rko_odds)) END

      WHEN blue_odds < red_odds AND winner = 'Blue' AND method_simplified = 'KO/TKO' AND bko_odds IS NOT NULL THEN
        CASE WHEN bko_odds > 0 THEN 100.0 * (bko_odds / 100.0)
             ELSE 100.0 * (100.0 / ABS(bko_odds)) END

      ELSE -100.0
    END
  )::numeric, 2) AS avg_profit_per_100
FROM fact_market_pricing
GROUP BY weight_class
HAVING COUNT(*) > 50
ORDER BY avg_profit_per_100 DESC;


-- ---------------------------------------------------------

-- QUERY 5: Title Bouts vs. Non-Title Bouts (Are Champions title vs non-title risk?)
SELECT 
  title_bout,
  COUNT(*) AS total_fights,
  ROUND(AVG(favorite_profit)::numeric, 2) AS avg_favorite_profit_per_100,
  ROUND(AVG(underdog_profit)::numeric, 2) AS avg_underdog_profit_per_100
FROM fact_market_pricing
GROUP BY title_bout
ORDER BY total_fights DESC;

-- ---------------------------------------------------------

-- QUERY 6: Grand Finale - Do Underdogs win in specific Title Fights?
SELECT 
  weight_class,
  COUNT(*) AS total_title_fights,
  ROUND(AVG(favorite_profit)::numeric, 2) AS avg_favorite_profit_per_100,
  ROUND(AVG(underdog_profit)::numeric, 2) AS avg_underdog_profit_per_100
FROM fact_market_pricing
WHERE title_bout IS TRUE
GROUP BY weight_class
HAVING COUNT(*) >= 10
ORDER BY avg_underdog_profit_per_100 DESC;

----------------------------------------------------------- 
QA: Null rates (odds + outcomes)
SELECT
  COUNT(*) AS rows,
  SUM(CASE WHEN weight_class IS NULL THEN 1 ELSE 0 END) AS null_weight_class,
  SUM(CASE WHEN method_simplified IS NULL THEN 1 ELSE 0 END) AS null_method,
  SUM(CASE WHEN title_bout IS NULL THEN 1 ELSE 0 END) AS null_title_bout,
  SUM(CASE WHEN favorite_profit IS NULL THEN 1 ELSE 0 END) AS null_fav_profit,
  SUM(CASE WHEN underdog_profit IS NULL THEN 1 ELSE 0 END) AS null_ud_profit
FROM fact_market_pricing;

