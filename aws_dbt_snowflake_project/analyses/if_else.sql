{% set night_booked = 2%}
SELECT * FROM {{ref('bronze_bookings')}}
{%if night_booked == 1%}
    WHERE NIGHTS_BOOKED > {{night_booked}}
{%else%}
    WHERE NIGHTS_BOOKED = 1
{%endif%}