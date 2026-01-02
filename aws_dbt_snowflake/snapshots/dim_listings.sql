{% snapshot dim_listings %}
    {{
        config(
            target_schema='gold',
            target_database='AIRBNB',
            unique_key='LISTING_ID',
            strategy='timestamp',
            updated_at='LISTING_CREATED_AT'
        )
    }}

    SELECT
        LISTING_ID,
        PROPERTY_TYPE,
        ROOM_TYPE,
        CITY,
        COUNTRY,
        ACCOMMODATES,
        BEDROOMS,
        BATHROOMS,
        PRICE_PER_NIGHT_TAG,
        LISTING_CREATED_AT
    FROM {{ ref('listings') }}

{% endsnapshot %}