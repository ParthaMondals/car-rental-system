-- Active: 1797341020078@@1localhost@5432
CREATE OR REPLACE FUNCTION rental_charge(p_booking_id INTEGER)
RETURNS NUMERIC(10, 2)
LANGUAGE SQL
AS $$
    SELECT (
        EXTRACT(EPOCH FROM (b.return_date - b.pickup_date)) / 86400
    ) * (
        m.hourly_base_price
        + CASE
            WHEN b.driver_id IS NOT NULL THEN 500
            ELSE 0
        END
    )
    FROM bookings b
    JOIN car c ON c.car_id = b.car_id
    JOIN car_model m ON m.model = c.model
    WHERE b.booking_id = p_booking_id;
$$;

SELECT
    b.booking_id,
    c.name AS customer_name,
    rental_charge(b.booking_id) AS rental_charge,
    CASE
        WHEN p.payment_status = 'Successful' THEN p.amount
        ELSE 0.00
    END AS amount_paid
FROM bookings b
JOIN customer c ON c.customer_id = b.customer_id
LEFT JOIN payment p ON p.booking_id = b.booking_id
WHERE p.payment_status = 'Successful'
ORDER BY b.booking_id;