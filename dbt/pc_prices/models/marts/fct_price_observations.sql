{{ config(materialized='table') }}

SELECT
    product_id,
    source_name,
    source_url,
    source_product_id,
    source_product_name,
    price,
    observed_at
FROM {{ ref('stg_products') }}