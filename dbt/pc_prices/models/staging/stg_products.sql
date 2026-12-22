{{ config(materialized='view') }}

SELECT
    product_id,
    source_name,
    product_url AS source_url,
    raw_product_id AS source_product_id,
    product_name_raw AS source_product_name,
    TRY_CAST(regexp_replace(price_text_raw, '[^0-9.]', '', 'g') AS DECIMAL(12,2)) AS price,
    try_strptime(observed_at, '%Y-%m-%dT%H-%M-%S') AS observed_at
FROM {{ source('raw', 'raw_products') }}