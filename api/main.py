import uvicorn
from fastapi import FastAPI, HTTPException

# from models import GetBookings
from database import get_connection

app = FastAPI()


@app.get("/bookings")
def get_bookings():
    with get_connection() as conn, conn.cursor() as cur:
        cur.execute("SELECT * FROM bookings")
        return cur.fetchall()


@app.get("/customers")
def get_customers():
    with get_connection() as conn, conn.cursor() as cur:
        cur.execute("SELECT * FROM customer")
        return cur.fetchall()


@app.get("/cars")
def get_cars():
    with get_connection() as conn, conn.cursor() as cur:
        cur.execute("SELECT * FROM car natural join car_model")
        return cur.fetchall()


@app.get("/bookings/{booking_id}")
def get_booking(booking_id: int):

    with get_connection() as conn, conn.cursor() as cur:
        cur.execute("SELECT * FROM bookings WHERE booking_id = %s", (booking_id,))

        result = cur.fetchone()

        if result is None:
            raise HTTPException(status_code=404, detail="Booking not found")

        return result


if __name__ == "__main__":
    uvicorn.run("main:app", host="127.0.0.1", port=8000, reload=True)
