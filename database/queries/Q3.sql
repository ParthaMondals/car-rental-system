-- Query 3
-- List every customer with the number of bookings they have made, including
-- customers who have never made a booking.

select c.customer_id,c.name,count(b.booking_id)
from customer c
left join bookings b
on c.customer_id = b.customer_id
group by c.customer_id,b.customer_id
order by c.customer_id
