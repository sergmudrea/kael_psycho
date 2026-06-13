#!/bin/bash

# Activate virtual environment
source venv/bin/activate

# Run migrations
alembic upgrade head

# Start application
python -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload