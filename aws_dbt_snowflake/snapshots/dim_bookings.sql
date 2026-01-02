{% snapshot dim_bookings %}
    {{
        config(
            target_schema='gold',
            target_database='AIRBNB',
            unique_key='BOOKING_ID',
            strategy='timestamp',
            updated_at='CREATED_AT'
        )
    }}

    SELECT
        BOOKING_ID,
        BOOKING_DATE,
        BOOKING_STATUS,
        CREATED_AT
    FROM {{ ref('bookings') }}

{% endsnapshot %}