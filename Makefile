ensure-tools:
	brew install uv
	pip install -q --no-input streamlit alembic uvicorn dotenv psycopg2
build: ensure-tools
	docker compose -f docker/docker-compose.yml build
	uv venv --allow-existing
	uv -q --no-progress pip install .
	alembic upgrade head
run-backend: ensure-tools build
	uv -q --no-progress run python -m uvicorn --app-dir backend app.main:app --reload
run-frontend:
	streamlit run frontend/app.py

