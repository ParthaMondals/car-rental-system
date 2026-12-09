-- Query 9: List the customers whose total payments exceed the average total payment per
-- customer.

select c.customer_id,c.name,sum(p.amount) as total_payment
from bookings b
natural join customer c
natural join payment p
group by c.customer_id
having sum(p.amount) > (select avg(total_payment)
from (
select c.customer_id,sum(p.amount) as total_payment
from bookings b
natural join customer c
natural join payment p
group by c.customer_id
order by c.customer_id
))
order by c.customer_id
