{{ config(
    severity='warn'
)}}

SELECT
    1
FROM 
    {{ source('staging', 'listings') }}
WHERE
    ACCOMMODATES < 1 OR BEDROOMS < 1 OR BATHROOMS < 1 OR PRICE_PER_NIGHT <= 0

