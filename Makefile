.PHONY: help install lint format typecheck pre-commit

help:  ## Show this help.
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'

install: ## Install dev requirements 
	pip install -e .[dev]

setup: ## Init pre-commit (only once)
	pre-commit install

freeze: ## Freeze requirements (optional)
	pip-compile --extra dev --output-file=requirements_dev.txt pyproject.toml

upgrade: ## Upgrade all versions dev requirements
	pip-compile --upgrade --extra dev --output-file=requirements_dev.txt pyproject.toml

lint: ## Check style
	black .
	isort .
	flake8 .

check_types: ## Check types
	mypy src/ 




