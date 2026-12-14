#!/bin/bash

USER=postgres
DB=car_rental
export PGPASSWORD=password


for i in Q*.sql ; do
	echo "========> Running query $i <========"
	cat $i
	psql -U $USER -d $DB -f $i > "out$i.txt"
	echo -e "\n\n========> Output of Query $i <========"
	cat "out$i.txt"
done
