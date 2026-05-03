# DexValue Collection Manager

DexValue is a Pokémon TCG collection manager for tracking cards in user binders. The app connects to a PostgreSQL database and lets users view binder inventory, add cards, update owned quantity or condition, remove cards, check recent market prices, and review trade/sale records.

## What the app does

- Shows binder inventory with user, collection, card, set, quantity, and condition
- Adds a selected card to a user binder
- Updates card quantity and condition
- Deletes cards from a binder
- Displays recent market price snapshots
- Displays trade and sale records

## Tech stack

- Python
- Flask
- PostgreSQL
- psycopg2
- python-dotenv
- HTML/CSS

## Project files

- `app.py` - Flask routes and database operations
- `db.py` - PostgreSQL connection setup
- `schema.sql` - database tables, keys, and constraints
- `data.sql` - sample DexValue data
- `templates/index.html` - main app page
- `static/style.css` - app styling
- `.env.example` - database settings template
- `requirements.txt` - Python packages needed to run the app

## Setup instructions

These steps assume PostgreSQL is already installed.

### 1. Get the project

Clone the repository:

    git clone https://github.com/rjblanco3/dexvalue-phase3.git
    cd dexvalue-phase3

If you already have the project folder locally, just open the existing folder.

### 2. Create a virtual environment

Windows:

    python -m venv venv
    venv\Scripts\activate

If PowerShell blocks activation, use the virtual environment directly:

    .\venv\Scripts\python.exe -m pip install -r requirements.txt

Mac/Linux:

    python3 -m venv venv
    source venv/bin/activate

### 3. Install packages

    pip install -r requirements.txt

If the virtual environment was not activated on Windows, use:

    .\venv\Scripts\python.exe -m pip install -r requirements.txt

### 4. Create the database

Open PostgreSQL and create the database:

    CREATE DATABASE dexvalue;

### 5. Load the schema and data

Run these commands from inside the project folder:

    psql -U your_postgres_username -d dexvalue -f schema.sql
    psql -U your_postgres_username -d dexvalue -f data.sql

Replace `your_postgres_username` with the PostgreSQL username on your computer.

### 6. Create the `.env` file

Copy `.env.example` and rename the copy to `.env`.

Update the values to match your local PostgreSQL setup:

    DB_NAME=dexvalue
    DB_USER=your_postgres_username
    DB_PASSWORD=your_postgres_password
    DB_HOST=localhost
    DB_PORT=5432

The real `.env` file is not included because it can contain a local database password.

### 7. Run the app

    python app.py

If the virtual environment was not activated on Windows, use:

    .\venv\Scripts\python.exe app.py

Then open this in a browser:

    http://127.0.0.1:5000

## Notes

Each person running the app needs their own `.env` file because PostgreSQL usernames and passwords are different on each system. The included `schema.sql` and `data.sql` files can be used to rebuild the database locally.
