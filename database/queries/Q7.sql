-- Query 7. Display the rental revenue for each month together with the cumulative revenue up to that month.
select month, rental_revenue, sum(rental_revenue) OVER (order by month) as cumulative_revenue
from (
select EXTRACT(MONTH FROM (b.booking_date)) as month, sum(p.amount) as rental_revenue
from bookings b
natural join payment p
group by EXTRACT(MONTH FROM (b.booking_date))
)
