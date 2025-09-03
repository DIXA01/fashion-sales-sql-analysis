DROP VIEW IF EXISTS sales_items_fixed;

CREATE VIEW sales_items_fixed AS
SELECT
  CAST(field1 AS REAL) AS quantity,
  CAST(field2 AS REAL) AS original_price,
  CAST(field3 AS REAL) AS unit_price,
  CAST(field4 AS REAL) AS item_total,
  field5              AS channel,
  field6              AS channel_campaigns
FROM sales_items;
SELECT * FROM sales_items_fixed LIMIT 5;

SELECT
  channel,
  COUNT(*)                   AS lines,
  ROUND(SUM(item_total), 2)  AS revenue,
  ROUND(AVG(item_total), 2)  AS avg_line_value,
  ROUND(AVG(
    CASE WHEN original_price > 0
         THEN 100.0 * (original_price - unit_price) / original_price
    END
  ), 2) AS avg_discount_pct
FROM sales_items_fixed
GROUP BY channel
ORDER BY revenue DESC;

SELECT
  channel_campaigns AS campaign,
  COUNT(*)                   AS lines,
  ROUND(SUM(item_total), 2)  AS revenue,
  ROUND(AVG(
    CASE WHEN original_price > 0
         THEN 100.0 * (original_price - unit_price) / original_price
    END
  ), 2) AS avg_discount_pct
FROM sales_items_fixed
GROUP BY channel_campaigns
ORDER BY revenue DESC;

WITH bands AS (
  SELECT
    CASE
      WHEN unit_price < 20 THEN '<20'
      WHEN unit_price < 40 THEN '20–39.99'
      WHEN unit_price < 60 THEN '40–59.99'
      WHEN unit_price < 80 THEN '60–79.99'
      ELSE '80+'
    END AS price_band,
    item_total
  FROM sales_items_fixed
)
SELECT
  price_band,
  COUNT(*)                  AS lines,
  ROUND(SUM(item_total),2)  AS revenue,
  ROUND(AVG(item_total),2)  AS avg_line_value
FROM bands
GROUP BY price_band
ORDER BY
  CASE price_band
    WHEN '<20' THEN 1
    WHEN '20–39.99' THEN 2
    WHEN '40–59.99' THEN 3
    WHEN '60–79.99' THEN 4
    ELSE 5
  END;
  
  WITH d AS (
  SELECT
    CASE
      WHEN original_price IS NULL OR original_price = 0 THEN NULL
      WHEN (original_price - unit_price) / original_price = 0 THEN '0%'
      WHEN (original_price - unit_price) / original_price <= 0.10 THEN '0–10%'
      WHEN (original_price - unit_price) / original_price <= 0.20 THEN '10–20%'
      ELSE '>20%'
    END AS discount_band,
    item_total
  FROM sales_items_fixed
)
SELECT
  discount_band,
  COUNT(*)                   AS lines,
  ROUND(SUM(item_total), 2)  AS revenue
FROM d
WHERE discount_band IS NOT NULL
GROUP BY discount_band
ORDER BY
  CASE discount_band
    WHEN '0%' THEN 1
    WHEN '0–10%' THEN 2
    WHEN '10–20%' THEN 3
    ELSE 4
  END;

  WITH d AS (
  SELECT
    channel,
    CASE
      WHEN original_price IS NULL OR original_price = 0 THEN NULL
      WHEN (original_price - unit_price) / original_price = 0 THEN '0%'
      WHEN (original_price - unit_price) / original_price <= 0.10 THEN '0–10%'
      WHEN (original_price - unit_price) / original_price <= 0.20 THEN '10–20%'
      ELSE '>20%'
    END AS discount_band,
    item_total
  FROM sales_items_fixed
)
SELECT
  channel,
  discount_band,
  COUNT(*)                  AS lines,
  ROUND(SUM(item_total),2)  AS revenue
FROM d
WHERE discount_band IS NOT NULL
GROUP BY channel, discount_band
ORDER BY channel, discount_band;
