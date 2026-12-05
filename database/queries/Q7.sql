--Display the three most frequently booked car models in each month.
SELECT
    DATE_TRUNC('month', booking_date) AS MONTH,
    COUNT(*) AS total_booking
FROM
    bookings -- inside car extraction
    NATURAL JOIN car
GROUP BY
    MONTH