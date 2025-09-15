.PHONY: up down logs be fe lint format test

up:
	docker compose up --build

down:
	docker compose down

logs:
	docker compose logs -f

be:
	docker compose exec backend bash

fe:
	docker compose exec frontend sh

lint:
	docker compose run --rm backend bash -lc "ruff check . && black --check ."
	docker compose run --rm frontend sh -lc "npm run lint"

format:
	docker compose run --rm backend bash -lc "ruff check --fix . && black ."
	docker compose run --rm frontend sh -lc "npx prettier -w ."

test:
	docker compose run --rm backend bash -lc "pytest -q"
