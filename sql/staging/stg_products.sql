CREATE OR REPLACE VIEW stg_products AS
SELECT
    product_id,
    product_name_raw,
    TRY_CAST(regexp_replace(price_text_raw, '[^0-9.]', '', 'g') AS DOUBLE) AS price,
    CAST(observed_at AS TIMESTAMP) AS ingestion_time,
FROM raw_products;
