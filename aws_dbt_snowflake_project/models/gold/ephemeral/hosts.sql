{{
  config(
    materialized = 'ephemeral',
    )
}}

WITH bookings AS 
(
    SELECT 
        host_ID,
        host_name,
        host_since,
        response_rate_quality,
        host_created_at
    FROM 
        {{ ref('obt') }}
)
SELECT * FROM bookings