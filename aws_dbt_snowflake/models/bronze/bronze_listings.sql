

{{ config(materialized='incremental') }}

SELECT * FROM {{ source("staging", "listings") }}
{% if is_incremental() %}
  WHERE CREATED_AT > (
    SELECT COALESCE(MAX(CREATED_AT), CAST('1900-01-01' AS TIMESTAMP)) FROM {{ this }}
  )
{% endif %}
