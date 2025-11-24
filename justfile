set shell := ["bash", "-c"]

# Install dependencies using uv
install:
    @echo "Installing dependencies..."
    uv sync

# Run the application locally
run:
    @echo "Starting app on http://127.0.0.1:8000"
    uv run uvicorn app.main:app --reload --host 127.0.0.1 --port 8000

# Run tests
test:
    @echo "Running tests..."
    uv run pytest

