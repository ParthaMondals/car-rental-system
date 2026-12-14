import psycopg

# Default Example PostgreSQL connection config environment
# Change accordingly in secret
# DB_URL=postgresql://postgres:password@localhost:5432/car_rental

PG_HOST = "localhost"
PG_PORT = 5432
PG_DB = "car_rental"
PG_USER = "postgres"
PG_PASSWORD = "password"


def get_connection():
    return psycopg.connect(
        host=PG_HOST, port=PG_PORT, dbname=PG_DB, user=PG_USER, password=PG_PASSWORD
    )
