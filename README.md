# CharterOps

CharterOps is a Flask web application connected to a Microsoft SQL Server relational database. It supports charter flight searches, itinerary selection, seat availability, and passenger bookings.

## Technologies

- Microsoft SQL Server
- Python 3
- Flask
- pyodbc
- python-dotenv
- Microsoft ODBC Driver 18 for SQL Server
- HTML5, CSS3, and JavaScript
- Docker

## Project Structure

```text
CharterOps/
├── app.py
├── database.py
├── connection.py
├── requirements.txt
├── README.md
├── .env.example
├── .gitignore
├── database/
│   ├── CharterOps.sql
│   ├── CharterOps_sample_data.sql
│   ├── CharterFlights.sql
│   └── CharterFlights_root.sql
├── templates/
│   ├── dashboard.html
│   ├── airports.html
│   ├── aircraft.html
│   ├── passengers.html
│   ├── crew.html
│   ├── bookings.html
│   ├── flights.html
│   ├── assignments.html
│   └── booking.html
└── static/
    ├── booking.html
    └── css/
        └── dashboard.css
```

**Note:** `CharterFlights.sql` and `CharterFlights_root.sql` are legacy scripts from an earlier database design. They are not compatible with the current CharterOps application and should not be executed.

The `.env` file contains local database credentials and is intentionally excluded from version control.

## Prerequisites

- Python 3
- Docker with SQL Server running, or a locally installed SQL Server instance
- Microsoft ODBC Driver 18 for SQL Server
- Git

## Setup

### 1. Clone the repository

```bash
git clone https://github.com/jbrown28/CharterOps.git
cd CharterOps
```

### 2. Create a Python virtual environment

```bash
python3 -m venv .venv
source .venv/bin/activate
```

### 3. Install dependencies

```bash
python -m pip install -r requirements.txt
```

### 4. Configure database credentials

Create a `.env` file in the project root directory:

```dotenv
SQLSERVER_PASSWORD=your_local_sql_server_password
```

Replace the placeholder with the password for your local SQL Server account.

Do not commit `.env` to Git or share its contents.

### 5. Create and populate the database

Ensure SQL Server is running and accessible.

Execute the following scripts in order:

1. `database/CharterOps.sql` — creates the CharterOps database and its seven relational tables.
2. `database/CharterOps_sample_data.sql` — inserts the sample records.

Execute each script using a SQL Server query tool connected to your SQL Server instance.

**Important:** The sample-data script is intended for a fresh database and should only be executed once. It inserts predetermined identity values and is not designed for repeated execution.

The database contains the following tables:

- AIRPORT
- AIRCRAFT
- FLIGHT
- PASSENGER
- CREW
- BOOKING
- ASSIGNMENT

## Running the Application

Start the Flask application:

```bash
python app.py
```

On macOS systems requiring OpenSSL 3 for the ODBC driver, use:

```bash
DYLD_LIBRARY_PATH="$(brew --prefix openssl@3)/lib" python app.py
```

Open the booking interface:

<http://127.0.0.1:5000/booking>

By default, the application runs with Flask debug mode enabled for local development.

To disable debug mode, set the `FLASK_DEBUG` environment variable to `false` before starting the application:

```bash
DYLD_LIBRARY_PATH="$(brew --prefix openssl@3)/lib" FLASK_DEBUG=false python app.py
```

## Booking Flights

1. Select an origin airport.
2. Select a destination airport.
3. Click **Search** to find available flights.
4. Select a direct flight or connecting itinerary.
5. Enter passenger information.
6. Select available seats.
7. Click **Book** to submit the reservation.

The application validates passenger information, flight availability, seat assignments, and connecting-flight requirements before saving bookings to SQL Server.

## Database

The application connects to the `CharterOps` database.

The database uses primary keys, foreign keys, unique constraints, and check constraints to maintain relational integrity and enforce data requirements.

The schema and sample-data scripts have been tested against a newly created database to verify that the tables and sample records can be recreated successfully.

## Security

- Database credentials are stored in a local `.env` file.
- `.env` is excluded from Git using `.gitignore`.
- SQL queries use parameterized statements for database operations.
- Local database credentials should never be committed to the repository.
