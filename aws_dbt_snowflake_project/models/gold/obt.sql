{% set configs = [
    {
        "table" : 'AIRBNB.BRONZE.BRONZE_BOOKINGS',
        "columns" : "*",
        "alias" : "bronze_bookings"
    },
    { 
        "table" : 'AIRBNB.BRONZE.BRONZE_LISTINGS',
        "columns" : "bronze_listings.HOST_ID, bronze_listings.PROPERTY_TYPE, bronze_listings.ROOM_TYPE, bronze_listings.CITY, bronze_listings.COUNTRY, bronze_listings.ACCOMMODATES, bronze_listings.BEDROOMS, bronze_listings.BATHROOMS, bronze_listings.PRICE_PER_NIGHT",        "alias" : "bronze_listings",
        "join_condition" : "bronze_bookings.listing_id = bronze_listings.listing_id"
    },
    {
        "table" : 'AIRBNB.BRONZE.BRONZE_HOSTS',
        "columns" : "bronze_hosts.HOST_NAME, bronze_hosts.HOST_SINCE, bronze_hosts.IS_SUPERHOST, bronze_hosts.RESPONSE_RATE, bronze_hosts.created_at AS HOST_CREATED_AT",
        "alias" : "bronze_hosts",
        "join_condition" : "bronze_listings.host_id = bronze_hosts.host_id"
    }
] %}

-- 1. On génère le SELECT
SELECT 
    {{ configs[0].columns }}
    {% for table in configs[1:] %}
    , {{ table.columns }}
    {% endfor %}

-- 2. On génère le FROM
FROM {{ configs[0].table }} AS {{ configs[0].alias }}

-- 3. On génère les LEFT JOIN
{% for table in configs[1:] %}
LEFT JOIN {{ table.table }} AS {{ table.alias }}
    ON {{ table.join_condition }}
{% endfor %}
