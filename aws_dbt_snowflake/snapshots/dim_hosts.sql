{% snapshot dim_hosts %}
    {{
        config(
            target_schema='gold',
            target_database='AIRBNB',
            unique_key='HOST_ID',
            strategy='timestamp',
            updated_at='HOST_CREATED_AT'
        )
    }}

    SELECT
        HOST_ID,
        HOST_NAME,
        HOST_SINCE,
        IS_SUPERHOST,
        RESPONSE_RATE_QUALITY,
        HOST_CREATED_AT
    FROM {{ ref('hosts') }}

{% endsnapshot %}