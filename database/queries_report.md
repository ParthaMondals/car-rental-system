# Car Rental SQL Questions and Solutions

## Question 1

Display the details of every booking made in the current month, showing the customer's name, the car's registration number and model, and the pickup and return dates.

### SQL

```sql
SELECT
  customer.name,
  car.registration_no,
  car.model,
  bookings.pickup_date,
  bookings.return_date
FROM
  customer
  NATURAL JOIN car
  NATURAL JOIN bookings
WHERE
  bookings.booking_date <= NOW()
  AND bookings.booking_date >= TIMESTAMP '2026-12-01'
```

### Output

```text
name | registration_no | model | pickup_date | return_date
Aditi Verma | WB02AP4512 | Maruti Suzuki Swift Dzire | 2026-12-01 12:00:00 | 2026-12-01 19:00:00
Vikram Kapoor | MH01DE7890 | Hyundai Creta | 2026-12-02 08:00:00 | 2026-12-05 08:00:00
Sneha Malhotra | DL01CA3421 | Toyota Innova Crysta | 2026-12-02 12:00:00 | 2026-12-04 12:00:00
Arjun Nair | WB06K9123 | Maruti Suzuki Swift Dzire | 2026-12-03 08:00:00 | 2026-12-07 08:00:00
Pooja Menon | MH02FR6543 | Hyundai Creta | 2026-12-03 10:00:00 | 2026-12-08 10:00:00
```

## Question 2

List the cars that are available for the whole period between two given dates, that is, cars with no booking that overlaps that period.

### SQL

```sql
-- select * from bookings where( pickup_date > '2026-12-10' and return_date < '2026-12-25')
SELECT
  *
FROM
  (
    SELECT
      bookings.car_id
    FROM
      bookings
    WHERE
      (
        pickup_date > '2026-12-10'
        AND return_date < '2026-12-25'
      )
  )
  NATURAL JOIN car
WHERE
  car.availability_status = 'Available'
```

### Output

```text
car_id | registration_no | model | availability_status | owner_id
6 | MH01EE0007 | BMW 3 Series Gran Limousine | Available | 6
7 | WB04H2310 | Maruti 800 | Available | 3
8 | WB08M7741 | Maruti Suzuki Wagon R | Available | 4
```

## Question 3

List every customer with the number of bookings they have made, including customers who have never made a booking.

### SQL

```sql
SELECT
  customer_id,
  customer.name,
  COUNT(*) AS booking_count
FROM
  bookings
  NATURAL JOIN customer
GROUP BY
  (customer_id, name)
ORDER BY
  customer_id
  -- UNION
  -- SELECT
  --   customer_id,
  --   customer.name,
  --   0 AS booking_count
  -- FROM
  --   customer
  -- GROUP BY
  --   (customer_id, name)
```

### Output

```text
customer_id | name | booking_count
1 | Arijit Sen | 3
2 | Sohini Chatterjee | 2
3 | Ritwick Ghosh | 2
4 | Priyanka Dutta | 1
5 | Anirban Mukherjee | 1
6 | Madhurima Roy | 1
7 | Rahul Mehta | 1
8 | Neha Sharma | 1
9 | Karan Desai | 1
10 | Aditi Verma | 1
11 | Vikram Kapoor | 1
12 | Sneha Malhotra | 1
13 | Arjun Nair | 1
14 | Pooja Menon | 1
15 | Sourav Banerjee | 1
16 | Riya Sen | 1
```

## Question 4

For each car model, display the total rental revenue earned, showing only the models whose revenue exceeds ₹10,000.

### SQL

```sql
SELECT
  car_id,
  model,
  SUM(amount) as total_revinue
FROM
  (
    SELECT
      car.car_id,
      car.model,
      bookings.booking_id,
      payment.amount
    FROM
      bookings
      NATURAL JOIN payment
      NATURAL JOIN car
    ORDER BY
      car_id
  )
GROUP BY
  (car_id, model)
```

### Output

```text
car_id | model | total_revinue
4 | Maruti Suzuki Swift Dzire | 26300.00
1 | Maruti Suzuki Swift Dzire | 6540.00
8 | Maruti Suzuki Wagon R | 13000.00
9 | Hyundai Grand i10 Nios | 9500.00
3 | Toyota Innova Crysta | 14600.00
7 | Maruti 800 | 15000.00
6 | BMW 3 Series Gran Limousine | 28250.00
2 | Hyundai Creta | 28200.00
5 | Hyundai Creta | 19250.00
10 | Tata Nexon EV | 36150.00
```

## Question 5

Find the bookings whose rental period is longer than the average rental period of all bookings of the same car model.

### SQL  

```sql
SELECT
  AVG(bookings.return_date - bookings.pickup_date)
FROM
  bookings
```

### Output

```text
avg
3 days 03:03:00
```

### SQL  

```sql
SELECT
  distinct car_id
  -- COUNT(*)
FROM
  bookings
GROUP BY
  car_id
ORDER BY
  car_id
```

### Output

```text
car_id
1
2
3
4
5
6
7
8
9
10
```

### SQL  

```sql
SELECT
  bookings.booking_id,
  bookings.car_id,
  bookings.return_date - bookings.pickup_date AS rental_period
FROM
  bookings
WHERE
  bookings.return_date - bookings.pickup_date >= (
    SELECT
      AVG(bookings.return_date - bookings.pickup_date)
    FROM
      bookings
  )
```

### Output

```text
booking_id | car_id | rental_period
2 | 2 | 6 days
4 | 4 | 5 days
7 | 7 | 4 days
8 | 8 | 4 days
9 | 9 | 4 days
10 | 10 | 6 days
14 | 4 | 4 days
15 | 5 | 5 days
16 | 6 | 5 days
17 | 7 | 6 days
20 | 10 | 5 days
```

## Question 6

Display the three most frequently booked car models in each month.

### SQL  

```sql
SELECT
  DATE_TRUNC('month', booking_date) AS MONTH,
  COUNT(*) AS total_booking
FROM
  bookings
  NATURAL JOIN car
GROUP BY
  MONTH
```

### Output

```text
month | total_booking
2026-11-01 00:00:00 | 4
2026-09-01 00:00:00 | 2
2026-10-01 00:00:00 | 4
2026-12-01 00:00:00 | 10
```

### SQL  

```sql
SELECT DISTINCT
  car_id,
  COUNT(*) AS booking_frequency
FROM
  bookings
GROUP BY
  car_id
```

### Output

```text
car_id | booking_frequency
7 | 2
6 | 2
4 | 2
2 | 2
10 | 2
8 | 2
9 | 2
5 | 2
3 | 2
1 | 2
```

## Question 7

Display the rental revenue for each month together with the cumulative revenue up to that month.

### SQL

```sql
SELECT
  DATE_TRUNC('month', booking_date) AS MONTH,
  SUM(amount) AS revinue
FROM
  (
    SELECT
      car.car_id,
      car.model,
      bookings.booking_id,
      payment.amount,
      bookings.booking_date
    FROM
      bookings
      NATURAL JOIN payment
      NATURAL JOIN car
    ORDER BY
      car_id
  )
  GROUP BY
    (month)
```

### Output

```text
month | revinue
2026-11-01 00:00:00 | 44050.00
2026-09-01 00:00:00 | 20100.00
2026-10-01 00:00:00 | 33150.00
2026-12-01 00:00:00 | 99490.00
```

## Question 8

List the customers who have rented cars of every fuel type available in the fleet.

### SQL  

```sql
SELECT
  bookings.car_id
FROM
  car_model
  NATURAL JOIN car
  NATURAL JOIN bookings
WHERE
  car_model.fuel_type IN ('Electric', 'Petrol', 'Diesel')
```

### Output

```text
car_id
1
2
3
4
5
6
7
8
9
10
1
2
3
4
5
6
7
8
9
10
```

### SQL  

```sql
select customer.name from (select customer.id, customer.name from )
```

### Output

```text
ERROR:  syntax error at or near ")"
LINE 1: ...customer.name from (select customer.id, customer.name from )
                                                                      ^
```

## Question 9

List the customers whose total payments exceed the average total payment per customer.

### SQL  

```sql
-- total payment per customer
SELECT
  customer_id,
  SUM(amount) AS total_payment
FROM
  payment
  NATURAL JOIN bookings
GROUP BY
  customer_id
ORDER BY
  customer_id;
```

### Output

```text
customer_id | total_payment
1 | 24850.00
2 | 18700.00
3 | 10300.00
4 | 14500.00
5 | 5500.00
6 | 6000.00
7 | 10800.00
8 | 7600.00
9 | 19650.00
10 | 2940.00
11 | 11700.00
12 | 6200.00
13 | 11800.00
14 | 13750.00
15 | 23500.00
16 | 9000.00
```

### SQL  

```sql
--avg total payment per customer
SELECT
  customer_id,
  AVG(total_payment) as average_of_total_payment
FROM
  (
    SELECT
      customer_id,
      SUM(amount) AS total_payment
    FROM
      payment
      NATURAL JOIN bookings
    GROUP BY
      customer_id
    ORDER BY
      customer_id
  )
GROUP BY
  customer_id
```

### Output

```text
customer_id | average_of_total_payment
1 | 24850.000000000000
2 | 18700.0000000000000000
3 | 10300.0000000000000000
4 | 14500.0000000000000000
5 | 5500.0000000000000000
6 | 6000.0000000000000000
7 | 10800.0000000000000000
8 | 7600.0000000000000000
9 | 19650.0000000000000000
10 | 2940.0000000000000000
11 | 11700.0000000000000000
12 | 6200.0000000000000000
13 | 11800.0000000000000000
14 | 13750.0000000000000000
15 | 23500.000000000000
16 | 9000.0000000000000000
```

## Question 10

Find the bookings whose recorded payment does not match the charge calculated from the number of rental days and the car's daily rate.

### SQL  

```sql
-- calculated charge from daily rate * number of rental days
SELECT
  booking_id,
  24 * EXTRACT(
    DAY
    FROM
      (return_date - pickup_date)
  ) + EXTRACT(
    HOUR
    FROM
      (return_date - pickup_date)
  ) * car_model.hourly_base_price
FROM
  bookings
  NATURAL JOIN car
  NATURAL JOIN car_model
```

### Output

```text
booking_id | ?column?
1 | 2520.00
2 | 144.00
3 | 48.00
4 | 120.00
5 | 5500.00
6 | 3500.00
7 | 96.00
8 | 96.00
9 | 96.00
10 | 144.00
11 | 2940.00
12 | 72.00
13 | 48.00
14 | 96.00
15 | 120.00
16 | 120.00
17 | 144.00
18 | 1360.00
19 | 1900.00
20 | 120.00
```

### SQL  

```sql
-- calculated charge in payment table
SELECT
  booking_id,
  amount
FROM
  payment
```

### Output

```text
booking_id | amount
1 | 3600.00
2 | 16500.00
3 | 8400.00
4 | 14500.00
5 | 5500.00
6 | 4750.00
7 | 6000.00
8 | 10800.00
9 | 7600.00
10 | 19650.00
11 | 2940.00
12 | 11700.00
13 | 6200.00
14 | 11800.00
15 | 13750.00
16 | 23500.00
17 | 9000.00
18 | 2200.00
19 | 1900.00
20 | 16500.00
```
