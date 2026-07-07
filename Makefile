.PHONY: install lint format test test-integration clean mlflow-local dashboard-local repro

install:
	poetry install
	poetry run pre-commit install

lint:
	poetry run ruff check src tests
	poetry run mypy src

format:
	poetry run ruff format src tests
	poetry run ruff check --fix src tests

test:
	poetry run pytest tests/unit

test-integration:
	poetry run pytest tests/integration -m integration

clean:
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type d -name ".pytest_cache" -exec rm -rf {} +
	find . -type d -name ".mypy_cache" -exec rm -rf {} +
	find . -type d -name ".ruff_cache" -exec rm -rf {} +

mlflow-local:
	poetry run mlflow server --host 0.0.0.0 --port 5000

dashboard-local:
	poetry run streamlit run src/dashboard/app.py --server.port 8501

repro:
	poetry run dvc repro