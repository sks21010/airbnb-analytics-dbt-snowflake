{% set configs = [
    {
        "table": "AIRBNB.GOLD.OBT",
        "columns": "gold_obt.BOOKING_ID, gold_obt.LISTING_ID, gold_obt.HOST_ID, gold_obt.TOTAL_AMOUNT, gold_obt.CLEANING_FEE, gold_obt.SERVICE_FEE, gold_obt.ACCOMMODATES, gold_obt.BEDROOMS, gold_obt.BATHROOMS, gold_obt.PRICE_PER_NIGHT_TAG, gold_obt.RESPONSE_RATE",
        "alias": "gold_obt"
    }
] %}

SELECT 
    {{ configs[0]['columns'] }}
FROM   
    {% for config in configs %}
    {% if loop.first %}
        {{ config['table'] }} AS {{ config['alias'] }}
    {% else %}
        LEFT JOIN {{ config['table'] }} AS {{ config['alias'] }}
        ON {{ config['join_condition'] }}
        {% endif %}
        {% endfor %}
