{% set cols = ['Nights_Booked', 'Booking_ID', 'booking_amount']%}

SELECT
    {% for col in cols %}
        {{ col }}{% if not loop.last %},{% endif %}
    {% endfor %}
    from {{ ref('bronze_bookings') }}