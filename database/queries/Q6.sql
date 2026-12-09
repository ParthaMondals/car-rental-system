-- Query 6 
-- Incomplete hai: Display the three most frequently booked car models in each month.
select EXTRACT(MONTH FROM (b.booking_date)) as month,m.model,count(*)
from bookings b
natural join car c 
natural join car_model m
group by m.model,EXTRACT(MONTH FROM (b.booking_date))
order by month desc
