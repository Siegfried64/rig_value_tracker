{{ config(materialized='view') }}

WITH latest_prices AS (
  SELECT DISTINCT ON(dp.product_id)
    dp.product_id,
    dp.category,
    fpo.price
  FROM {{ ref('dim_products')}} dp 
    JOIN {{ ref('fct_price_observations')}} fpo 
      USING(product_id)
  WHERE
    fpo.price IS NOT NULL AND
    fpo.price > 0
  ORDER BY dp.product_id, fpo.observed_at DESC
  )
  SELECT
    category,
    ROUND(AVG(price), 2) AS average_price,
    COUNT(product_id) AS product_count
  FROM latest_prices
  GROUP BY category