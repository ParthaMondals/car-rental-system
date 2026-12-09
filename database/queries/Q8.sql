-- Query 8. List the customers who have rented cars of every fuel type available in the fleet.
select cs.name,count(distinct m.fuel_type)
from bookings b
natural join car c
natural join car_model m 
natural join customer cs
group by cs.name
having count(distinct m.fuel_type) =3
