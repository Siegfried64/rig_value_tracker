{{ config(materialized='view') }}

WITH latest_price AS (
SELECT
  dp.product_id,
  dp.product_name,
  dp.category,
  dp.tier,
  fpo.source_name,
  fpo.price,
  fpo.observed_at,
  ROW_NUMBER() OVER (
    PARTITION BY dp.product_id, fpo.source_name
    ORDER BY fpo.observed_at DESC
  ) AS rn
FROM {{ ref('dim_products') }} dp 
  JOIN {{ ref('fct_price_observations') }} fpo 
    USING(product_id)
WHERE fpo.price IS NOT NULL
)
SELECT
  product_id,
  product_name,
  category,
  tier,
  source_name,
  price AS latest_price,
  observed_at
FROM latest_price
WHERE rn = 1