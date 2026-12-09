-- Query 4
-- For each car model, display the total rental revenue earned, showing only the models whose revenue exceeds ₹10,000.

select m.model,sum(p.amount) as revenue
from bookings b
natural join car c
natural join car_model m
natural join payment p
group by m.model
having sum(p.amount) > 10000
