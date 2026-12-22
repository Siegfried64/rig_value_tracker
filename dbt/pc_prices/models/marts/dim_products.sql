{{ config(materialized='table') }}

SELECT
    product_id,
    category,
    brand_name,
    name AS product_name,
    tier,
    capacity_tb
FROM {{ ref('canonical_products') }}