{{ config(
    severity='warn'
)}}

SELECT
    1
FROM 
    {{ source('staging', 'hosts') }}
WHERE
    RESPONSE_RATE < 0 OR RESPONSE_RATE > 100

