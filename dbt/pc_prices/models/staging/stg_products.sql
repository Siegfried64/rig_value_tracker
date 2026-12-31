{{ config(materialized='view') }}

SELECT
    product_id,
    source_name,
    product_url AS source_url,
    raw_product_id AS source_product_id,
    product_name_raw AS source_product_name,
    TRY_CAST(REGEXP_REPLACE(price_text_raw, '[^0-9.]', '') AS DECIMAL(12,2)) AS price,
    TRY_TO_TIMESTAMP(observed_at, 'YYYY-MM-DD"T"HH24-MI-SS') AS observed_at
FROM {{ source('raw', 'raw_products') }}