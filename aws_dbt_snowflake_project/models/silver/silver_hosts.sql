{{
    config(
        materialized='incremental',
        unique_key='host_id'
    )
}}
select host_id,
    REPLACE(host_name, ' ', '_') as host_name,
    host_since as host_since,
    is_superhost as is_superhost,
    response_rate as response_rate,
    CASE 
    WHEN response_rate > 95 THEN 'VERY GOOD'
    WHEN response_rate > 80 THEN 'GOOD'
    WHEN response_rate > 60 THEN 'FAIR'
    ELSE 'POOR'
    END as response_rate_quality,
    created_at
    
     from {{ref('bronze_hosts')}}