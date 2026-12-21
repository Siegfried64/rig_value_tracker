{{ config(materialized='view') }}

SELECT
    product_id,
    product_name_raw,
    TRY_CAST(regexp_replace(price_text_raw, '[^0-9.]', '', 'g') AS DOUBLE) AS price,
    try_strptime(observed_at, '%Y-%m-%dT%H-%M-%S') AS ingestion_time
FROM {{ source('raw', 'raw_products') }}