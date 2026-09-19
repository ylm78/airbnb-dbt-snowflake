{{
    config(
        materialized='incremental',
        keys='booking_id'
    )
}}

SELECT booking_id,listing_id,booking_date,{{multiply('nights_booked', 'booking_amount',2) }} as total_amount,service_fee, cleaning_fee, booking_status, created_at
from {{ ref('bronze_bookings')}}