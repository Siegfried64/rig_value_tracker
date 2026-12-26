{{ config(materialized='view') }}

WITH baseline_price AS (
SELECT
    dp.product_id,
    dp.product_name,
    dp.category,
    dp.tier,
    fpo.source_name,
    fpo.price,
    fpo.observed_at,
    FIRST_VALUE(price) OVER (PARTITION BY dp.product_id,
    fpo.source_name
ORDER BY
    fpo.observed_at ASC) AS baseline_price
FROM
    {{ ref('dim_products') }} AS dp
INNER JOIN {{ ref('fct_price_observations') }} AS fpo
        USING (product_id)
WHERE
    (fpo.price IS NOT NULL))
SELECT
    product_id,
    product_name,
    category,
    tier,
    source_name,
    observed_at,
    price,
    baseline_price,
    price - baseline_price AS price_change_absolute,
    ROUND(100 * (price - baseline_price) / NULLIF(baseline_price, 0), 2) AS price_change_percent
FROM
    baseline_price