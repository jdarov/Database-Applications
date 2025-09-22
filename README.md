# Database-Apps-Python
## Contents
- [Overview](#overview)
- [Quick Start](#quick-start)
- [Lessons and Milestones](#lessons-and-milestones)
- [Code Samples](#code-samples)
- [Makefile / Scripts](#makefile--scripts)
- [Requirements](#requirements)
- [Goals](#goals)
- [Contributing](#contributing)
- [License](#license)
## Overview
This repository documents my journey into building database-driven applications with Python. The primary focus is on mastering PostgreSQL integration using psycopg2, including safe CRUD operations, transactions, schema design, and wiring SQL into real Python apps. Through a mix of exercises and small projects, I explore how to:
- Connect Python applications to a PostgreSQL database
- Perform CRUD operations
- Use transactions and cursors safely
- Design schemas and enforce relationships
- Write efficient queries and integrate them into Python workflows
- Build end-to-end mini apps that rely on relational data
This repo serves both as a learning log and a portfolio of backend development skills.
## Quick Start
Clone the repository and install dependencies:
    git clone https://github.com/jdarov/Database-Apps-Python.git
    cd Database-Apps-Python
    pip install -r requirements.txt
Create a PostgreSQL database and a configuration file:
    createdb database_apps_python   # or use psql to create the DB
Create config.py with database connection settings:
    # config.py
    DB_CONFIG = {
        "dbname": "database_apps_python",
        "user": "your_username",
        "password": "your_password",
        "host": "localhost",
        "port": 5432
    }
    # Optional: environment-based config (requires python-dotenv)
    # from os import getenv
    # from dotenv import load_dotenv
    # load_dotenv()
    # DB_CONFIG = {
    #     "dbname": getenv("PGDATABASE", "database_apps_python"),
    #     "user": getenv("PGUSER", "your_username"),
    #     "password": getenv("PGPASSWORD", "your_password"),
    #     "host": getenv("PGHOST", "localhost"),
    #     "port": int(getenv("PGPORT", "5432"))
    # }
Run example scripts:
    python examples/connect_test.py
    python examples/crud_demo.py
Example psycopg2 usage pattern:
    # examples/connect_test.py
    import psycopg2
    from config import DB_CONFIG
    def main():
        with psycopg2.connect(**DB_CONFIG) as conn:
            with conn.cursor() as cur:
                cur.execute("SELECT version();")
                print("PostgreSQL:", cur.fetchone()[0])
    if __name__ == "__main__":
        main()
## Lessons and Milestones
1. Connecting Python to PostgreSQL
   - psycopg2 basics: connections, cursors, queries
   - Error handling and connection cleanup
2. CRUD Operations
   - Inserting, selecting, updating, deleting records
   - Parameterized queries to prevent SQL injection
3. Transactions and Context Managers
   - COMMIT vs ROLLBACK
   - Python with blocks for safe sessions
4. Schema Design
   - Creating tables with primary keys and foreign keys
   - Constraints, defaults, and sequences
5. Application Integration
   - Building Python apps that persist and query relational data
   - Example mini-apps: job tracker, expense tracker, book manager
## Code Samples
- examples/connect_test.py – test database connection
- examples/crud_demo.py – showcase CRUD with psycopg2
- apps/expense_tracker/ – track expenses in a Postgres DB
- apps/job_tracker/ – log applications and statuses
## Makefile / Scripts
Useful commands (optional, if you set these up):
    make initdb     # Create database schema and seed data
    make dropdb     # Drop database
    make test       # Run tests
## Requirements
- Python 3.11 or newer
- PostgreSQL 14 or newer
- psycopg2-binary
- python-dotenv (optional, for environment variables)
Install everything with:
    pip install -r requirements.txt
Sample requirements.txt:
    psycopg2-binary
    python-dotenv
## Goals
- Develop fluency with psycopg2 for Python and PostgreSQL interaction
- Practice SQL in real-world application contexts
- Learn best practices for error handling, transactions, and schema design
- Build portfolio-ready mini apps demonstrating backend development skills
## Contributing
This repo is primarily for personal learning, but feedback and pull requests are welcome.
## License
MIT License. See LICENSE for details.
