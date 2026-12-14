# car-rental-system
A collaborative Car Rental Management System built using PostgreSQL. The project aims to manage customers, vehicles, owners, drivers, bookings, and payment transactions through a structured relational database system.

## Dev/Test Setup
### Back-end database setup
For generalized postgres setup. (Here postgres version 18 used)  
```bash
docker compose up -d
```
Now Create the initial database schema and insert values using the readymade scripts:  
if using psql directly in system  
```bash
# or on docker interactive mode
docker exec -it mypsql bash 
```
It will automatically create the database tables and insert initial data values
```bash
cd database && bash 'create_schema_&_insert_values.sh'
```
The Query testing reports are also can be automatically generated using `database/queries/run_quries_store_output.sh`. This is intended to make the `queries_report.md` automatically.

### API Setup with python & Front-end
The api and connection with postgres is made using python FastAPI followed in `/api`. the python env setup is follows:  
```bash
# create the virtual environment
python3 -m venv .venv

# Activate it
source .venv/bin/activate

# Install dependencies
pip install -r requirements.txt
```
Now able to run the API using 
```bash
python3 /api/main.py
```
