CREATE OR REPLACE PROCEDURE return_car(
    p_booking_id INTEGER,
    p_payment_method VARCHAR(30)
)
LANGUAGE plpgsql
AS $$
DECLARE
    charge NUMERIC(10, 2);
BEGIN
    UPDATE bookings
    SET return_date = CURRENT_TIMESTAMP
    WHERE booking_id = p_booking_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Booking % does not exist', p_booking_id;
    END IF;

    charge = rental_charge(p_booking_id);

    -- A booking has at most one payment row, so settle that row if it exists.
    INSERT INTO payment (
        booking_id,
        payment_date,
        amount,
        payment_method,
        payment_status
    )
    VALUES (
        p_booking_id,
        CURRENT_TIMESTAMP,
        charge,
        p_payment_method,
        'Successful'
    )
    ON CONFLICT (booking_id) DO UPDATE
    SET payment_date = EXCLUDED.payment_date,
        amount = EXCLUDED.amount,
        payment_method = EXCLUDED.payment_method,
        payment_status = EXCLUDED.payment_status;
END;
$$;


select * from bookings where booking_id = 5;
select * from payment where booking_id = 5;
BEGIN;
CALL return_car(5, 'Cash');
SELECT * FROM bookings WHERE booking_id = 5;
SELECT * FROM payment WHERE booking_id = 5;
ROLLBACK;