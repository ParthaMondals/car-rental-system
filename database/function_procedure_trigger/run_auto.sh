#!/bin/bash

USER=postgres
DB=car_rental
export PGPASSWORD=password


psql -U $USER -d postgres -c "DROP TRIGGER IF EXISTS booking_set_hourly_rate ON bookings;"
psql -U $USER -d postgres -c "DROP FUNCTION IF EXISTS set_hourly_rate();"

# run the query select tail rows and store output  in file ..
psql -U $USER -d $DB -f trigger.sql > trigger_output.txt

# store the changes in booking table to file also.
psql -U $USER -d $DB -c "SELECT * FROM bookings;" > trigger_output.txt
