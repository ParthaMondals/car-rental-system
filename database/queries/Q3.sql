-- Query 3: List every customer with the number of bookings they have made, including customers who have never made a booking.
SELECT
    c.customer_id,
    c.name,
    count(b.booking_id)
FROM
    customer c
    LEFT JOIN bookings b ON c.customer_id = b.customer_id
GROUP BY
    c.customer_id,
    b.customer_id
ORDER BY
    c.customer_id
