import datetime

from pydantic import BaseModel


# bookings table model
class GetBookings(BaseModel):
    booking_id: int
    customer_id: int
    driver_id: int
    car_id: int
    booking_date: datetime.datetime
    pickup_date: datetime.datetime
    return_date: datetime.datetime


class CreateBookings(BaseModel):
    customer_id: int
    driver_id: int
    car_id: int
    booking_date: datetime.datetime
    pickup_date: datetime.datetime
    return_date: datetime.datetime


# payment table model

# car table model

# car_model table model

# customers table model
# owner table model
# driver table model
