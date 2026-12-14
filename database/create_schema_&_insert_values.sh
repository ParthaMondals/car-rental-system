#!/bin/bash

USER=postgres
DB=car_rental
export PGPASSWORD=password


psql -U $USER -d postgres -c "DROP DATABASE IF EXISTS $DB;"
psql -U $USER -d postgres -c "CREATE DATABASE $DB;"

for i in schemas.sql insert_values.sql ; do
	psql -U $USER -d $DB -f $i
done
