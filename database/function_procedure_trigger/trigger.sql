-- Q3 (Trigger). The daily rate agreed at the time of booking must not change if the model's rate is revised later.

-- • Add a column daily_rate to the booking table.
-- • Write a BEFORE INSERT trigger on the booking table that copies the current daily rate of the booked car's model into this column.

-- Insert a booking, then change that model's daily rate, and show that the booking still carries the old rate. 
-- Explain which rate rental_charge should now use, and why.


ALTER TABLE bookings ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(5,2);

-- the function that will be called by the trigger to set the hourly_rate
CREATE OR REPLACE FUNCTION set_booking_hourly_rate()
RETURNS trigger
LANGUAGE plpgsql AS $$
BEGIN
    SELECT car_model.hourly_base_price
    INTO NEW.hourly_rate
    FROM car NATURAL JOIN car_model
    WHERE car.car_id = NEW.car_id;

    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS booking_set_hourly_rate ON bookings;

CREATE TRIGGER booking_set_hourly_rate
BEFORE INSERT ON bookings
FOR EACH ROW
EXECUTE FUNCTION set_booking_hourly_rate();

--check for new insersions..into bookings
INSERT INTO bookings
(booking_id,customer_id,driver_id,car_id,booking_date,pickup_date,return_date,hourly_rate) VALUES
(100,1,1,1,'2026-12-31 10:00:00','2026-12-31 08:00:00','2026-12-31 14:00:00',NULL),
(101,2,3,2,'2026-12-31 11:00:00','2026-12-31 12:00:00','2026-12-31 13:00:00',NULL),
(102,3,2,3,'2026-12-31 12:00:00','2026-12-31 13:00:00','2026-12-31 15:00:00',NULL);