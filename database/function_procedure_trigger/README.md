# The Output and Report of Advance Queries

## Car Rental Service

### Q1 (Function). Write a function rental_charge(booking_id) that returns the rental charge of a booking

The charge is the number of rental days (return date − pickup date)
multiplied by the daily rate of the car's model, plus ₹500 per day if a driver is assigned to
the booking.

Use the function in a query that lists every completed booking with:
• the customer's name,
• the rental charge,
• the amount actually paid.

#### Query

```sql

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

```

#### Output

```txt

CREATE FUNCTION
 booking_id |   customer_name   |       rental_charge        | amount_paid
------------+-------------------+----------------------------+-------------
          1 | Arijit Sen        | 230.0000000000000000000000 |     3600.00
          2 | Sohini Chatterjee |    3300.000000000000000000 |    79200.00
          3 | Ritwick Ghosh     |    2240.000000000000000000 |    40320.00
          4 | Priyanka Dutta    |    4600.000000000000000000 |    69600.00
          6 | Arijit Sen        | 249.9999999999999999960000 |     4750.00
          7 | Madhurima Roy     |    1200.000000000000000000 |    28800.00
          8 | Rahul Mehta       |    3360.000000000000000000 |    51840.00
         10 | Karan Desai       |    5880.000000000000000000 |    94320.00
         11 | Aditi Verma       | 122.5000000000000000014000 |     2940.00
         13 | Sneha Malhotra    |    1240.000000000000000000 |    29760.00
         18 | Sohini Chatterjee | 140.0000000000000000028000 |     2200.00
         21 | Arijit Sen        |  70.0000000000000000014000 |     1680.00
         22 | Sohini Chatterjee |    2100.000000000000000000 |    36960.00
         23 | Ritwick Ghosh     | 200.0000000000000000016000 |     4800.00
         25 | Anirban Mukherjee |  34.9999999999999999986000 |      940.00
         27 | Rahul Mehta       |  70.0000000000000000014000 |     1680.00
         28 | Neha Sharma       |    1840.000000000000000000 |    28560.00
         30 | Aditi Verma       |    2100.000000000000000000 |    37440.00
         31 | Vikram Kapoor     | 125.0000000000000000000000 |     3000.00
         33 | Arjun Nair        |  70.0000000000000000014000 |     1680.00
         35 | Sourav Banerjee   | 275.0000000000000000000000 |     6700.00
         37 | Arijit Sen        |    1260.000000000000000000 |    30240.00
         38 | Sohini Chatterjee |    1840.000000000000000000 |    30720.00
         40 | Priyanka Dutta    |    3920.000000000000000000 |    61440.00
(24 rows)

```

### Q2 (Procedure). Write a procedure return_car(booking_id, payment_method) that records the return of a car in one step

1. set the booking's return date to today;  
2. record a payment of the rental charge, computed with rental_charge, dated today, made by the given payment method and marked as paid;  
3. mark the booking COMPLETED.  

Call it for one booking and show the booking and payment rows before and after the call.  
Take care over the order of the steps. Explain why the amount is stored in the payment table instead of being computed again later.

#### Query

```sql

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

```

#### Output

```txt

CREATE PROCEDURE
 booking_id | customer_id | driver_id | car_id |    booking_date     |     pickup_date     |     return_date
------------+-------------+-----------+--------+---------------------+---------------------+---------------------
          5 |           5 |           |      5 | 2026-10-15 09:00:00 | 2026-10-18 08:00:00 | 2026-10-18 18:00:00
(1 row)

 payment_id | booking_id |    payment_date     | amount  | payment_method | payment_status
------------+------------+---------------------+---------+----------------+----------------
          5 |          5 | 2026-10-18 18:00:00 | 5600.00 | Cash           | Pending
(1 row)

BEGIN
CALL
 booking_id | customer_id | driver_id | car_id |    booking_date     |     pickup_date     |        return_date
------------+-------------+-----------+--------+---------------------+---------------------+---------------------------
          5 |           5 |           |      5 | 2026-10-15 09:00:00 | 2026-10-18 08:00:00 | 2027-01-02 11:39:08.46769
(1 row)

 payment_id | booking_id |       payment_date        |  amount  | payment_method | payment_status
------------+------------+---------------------------+----------+----------------+----------------
          5 |          5 | 2027-01-02 11:39:08.46769 | 41883.70 | Cash           | Successful
(1 row)

ROLLBACK

```

### Q3 (Trigger). The daily rate agreed at the time of booking must not change if the model's rate is revised later

- • Add a column daily_rate to the booking table.
- • Write a BEFORE INSERT trigger on the booking table that copies the current daily rate of the booked car's model into this column.

Insert a booking, then change that model's daily rate, and show that the booking still carries the old rate.  
Explain which rate rental_charge should now use, and why.

#### Query

```sql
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
```

Insert new values to table. the trigger will called each time a new value insert .. so the calculation will only be done for this new booking id's {100,101,102}

```sql
--check for new insersions..into bookings
INSERT INTO bookings
(booking_id,customer_id,driver_id,car_id,booking_date,pickup_date,return_date,hourly_rate) VALUES
(100,1,1,1,'2026-12-31 10:00:00','2026-12-31 08:00:00','2026-12-31 14:00:00',NULL),
(101,2,3,2,'2026-12-31 11:00:00','2026-12-31 12:00:00','2026-12-31 13:00:00',NULL),
(102,3,2,3,'2026-12-31 12:00:00','2026-12-31 13:00:00','2026-12-31 15:00:00',NULL);
```

#### Output

`"SELECT * FROM bookings;"`

```txt
 booking_id | customer_id | driver_id | car_id |    booking_date     |     pickup_date     |     return_date     | hourly_rate 
------------+-------------+-----------+--------+---------------------+---------------------+---------------------+-------------
          1 |           1 |         1 |      1 | 2026-09-05 10:00:00 | 2026-09-10 08:00:00 | 2026-09-10 14:00:00 |            
          2 |           2 |           |      2 | 2026-09-12 11:00:00 | 2026-09-18 09:00:00 | 2026-09-24 09:00:00 |            
          3 |           3 |         2 |      3 | 2026-10-01 09:00:00 | 2026-10-05 08:00:00 | 2026-10-07 08:00:00 |            
          4 |           4 |         3 |      4 | 2026-10-06 12:00:00 | 2026-10-10 08:00:00 | 2026-10-15 08:00:00 |            
          5 |           5 |           |      5 | 2026-10-15 09:00:00 | 2026-10-18 08:00:00 | 2026-10-18 18:00:00 |            
          6 |           1 |         4 |      6 | 2026-10-22 10:00:00 | 2026-10-25 10:00:00 | 2026-10-25 15:00:00 |            
          7 |           6 |           |      7 | 2026-11-01 09:00:00 | 2026-11-04 08:00:00 | 2026-11-08 08:00:00 |            
          8 |           7 |         5 |      8 | 2026-11-08 11:00:00 | 2026-11-10 08:00:00 | 2026-11-14 08:00:00 |            
          9 |           8 |           |      9 | 2026-11-13 09:00:00 | 2026-11-16 08:00:00 | 2026-11-20 08:00:00 |            
         10 |           9 |         6 |     10 | 2026-11-20 10:00:00 | 2026-11-23 08:00:00 | 2026-11-29 08:00:00 |            
         11 |          10 |           |      1 | 2026-12-01 08:00:00 | 2026-12-01 12:00:00 | 2026-12-01 19:00:00 |            
         12 |          11 |         7 |      2 | 2026-12-01 09:00:00 | 2026-12-02 08:00:00 | 2026-12-05 08:00:00 |            
         13 |          12 |           |      3 | 2026-12-02 08:30:00 | 2026-12-02 12:00:00 | 2026-12-04 12:00:00 |            
         14 |          13 |         8 |      4 | 2026-12-02 09:30:00 | 2026-12-03 08:00:00 | 2026-12-07 08:00:00 |            
         15 |          14 |           |      5 | 2026-12-03 08:00:00 | 2026-12-03 10:00:00 | 2026-12-08 10:00:00 |            
         16 |          15 |         9 |      6 | 2026-12-05 11:00:00 | 2026-12-10 08:00:00 | 2026-12-15 08:00:00 |            
         17 |          16 |           |      7 | 2026-12-06 09:00:00 | 2026-12-12 08:00:00 | 2026-12-18 08:00:00 |            
         18 |           2 |        10 |      8 | 2026-12-07 10:00:00 | 2026-12-20 08:00:00 | 2026-12-20 12:00:00 |            
         19 |           3 |           |      9 | 2026-12-08 09:00:00 | 2026-12-25 08:00:00 | 2026-12-25 13:00:00 |            
         20 |           1 |         1 |     10 | 2026-12-09 12:00:00 | 2027-01-04 08:00:00 | 2027-01-09 08:00:00 |            
         21 |           1 |           |      1 | 2026-09-03 10:00:00 | 2026-09-05 08:00:00 | 2026-09-05 12:00:00 |            
         22 |           2 |         2 |      2 | 2026-09-07 11:00:00 | 2026-09-12 09:00:00 | 2026-09-14 09:00:00 |            
         23 |           3 |           |     10 | 2026-09-11 09:00:00 | 2026-09-15 08:00:00 | 2026-09-15 18:00:00 |            
         24 |           4 |         3 |     11 | 2026-09-15 12:00:00 | 2026-09-20 08:00:00 | 2026-09-22 08:00:00 |            
         25 |           5 |           |      1 | 2026-09-20 09:00:00 | 2026-09-24 08:00:00 | 2026-09-24 10:00:00 |            
         26 |           6 |         5 |      4 | 2026-09-25 10:00:00 | 2026-09-28 08:00:00 | 2026-09-30 08:00:00 |            
         27 |           7 |           |      1 | 2026-10-02 10:00:00 | 2026-10-04 08:00:00 | 2026-10-04 12:00:00 |            
         28 |           8 |         6 |      4 | 2026-10-04 11:00:00 | 2026-10-08 08:00:00 | 2026-10-10 08:00:00 |            
         29 |           9 |           |      2 | 2026-10-09 09:00:00 | 2026-10-12 08:00:00 | 2026-10-12 20:00:00 |            
         30 |          10 |         7 |      5 | 2026-10-12 12:00:00 | 2026-10-16 08:00:00 | 2026-10-18 08:00:00 |            
         31 |          11 |           |     11 | 2026-10-18 09:00:00 | 2026-10-21 08:00:00 | 2026-10-21 14:00:00 |            
         32 |          12 |         8 |     12 | 2026-10-22 10:00:00 | 2026-10-26 08:00:00 | 2026-10-28 08:00:00 |            
         33 |          13 |           |      1 | 2026-11-02 10:00:00 | 2026-11-05 08:00:00 | 2026-11-05 12:00:00 |            
         34 |          14 |         9 |      4 | 2026-11-04 11:00:00 | 2026-11-08 08:00:00 | 2026-11-10 08:00:00 |            
         35 |          15 |           |      2 | 2026-11-09 09:00:00 | 2026-11-12 08:00:00 | 2026-11-12 20:00:00 |            
         36 |          16 |        10 |      5 | 2026-11-12 12:00:00 | 2026-11-16 08:00:00 | 2026-11-18 08:00:00 |            
         37 |           1 |           |      1 | 2026-12-01 09:00:00 | 2026-12-09 08:00:00 | 2026-12-12 08:00:00 |            
         38 |           2 |         2 |      4 | 2026-12-02 10:00:00 | 2026-12-15 08:00:00 | 2026-12-17 08:00:00 |            
         39 |           3 |           |      2 | 2026-12-03 11:00:00 | 2026-12-08 08:00:00 | 2026-12-11 08:00:00 |            
         40 |           4 |         3 |     10 | 2026-12-04 12:00:00 | 2026-12-22 08:00:00 | 2026-12-26 08:00:00 |            
        100 |           1 |         1 |      1 | 2026-12-31 10:00:00 | 2026-12-31 08:00:00 | 2026-12-31 14:00:00 |      420.00
        101 |           2 |         3 |      2 | 2026-12-31 11:00:00 | 2026-12-31 12:00:00 | 2026-12-31 13:00:00 |      550.00
        102 |           3 |         2 |      3 | 2026-12-31 12:00:00 | 2026-12-31 13:00:00 | 2026-12-31 15:00:00 |      620.00
(52 rows)
```
