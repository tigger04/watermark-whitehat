# ABOUTME: Makefile for watermark-whitehat project
# ABOUTME: Standard entry points for build, test, install, and release

.PHONY: help install install-dev test lint format clean release build

PYTHON := python3
VENV := .venv
BIN := $(VENV)/bin
VERSION := $(shell grep -m1 'version' pyproject.toml | cut -d'"' -f2)

help: ## Show this help message
	@echo "watermark-whitehat v$(VERSION)"
	@echo ""
	@echo "Usage: make [target]"
	@echo ""
	@echo "Targets:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-15s %s\n", $$1, $$2}'

$(VENV)/bin/activate:
	$(PYTHON) -m venv $(VENV)
	$(BIN)/pip install --upgrade pip

install: $(VENV)/bin/activate ## Install package and dependencies
	$(BIN)/pip install -e .
	@echo ""
	@echo "Installation complete. Activate with: source $(VENV)/bin/activate"

install-dev: $(VENV)/bin/activate ## Install with development dependencies
	$(BIN)/pip install -e ".[dev]"
	@echo ""
	@echo "Dev installation complete. Activate with: source $(VENV)/bin/activate"

test: ## Run test suite
	$(BIN)/pytest tests/ -v --tb=short

test-cov: ## Run tests with coverage report
	$(BIN)/pytest tests/ -v --cov=src --cov-report=term-missing --cov-report=html

lint: ## Run linter (ruff)
	$(BIN)/ruff check src/ tests/

format: ## Format code (ruff)
	$(BIN)/ruff format src/ tests/
	$(BIN)/ruff check --fix src/ tests/

clean: ## Remove build artifacts and caches
	rm -rf $(VENV)
	rm -rf build/ dist/ *.egg-info/
	rm -rf .pytest_cache/ .ruff_cache/ .coverage htmlcov/
	find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete

build: ## Build distribution packages
	$(BIN)/pip install build
	$(BIN)/python -m build

release: ## Create a new release (usage: make release VERSION=x.y.z)
ifndef VERSION
	$(eval NEW_VERSION := $(shell echo $(VERSION) | awk -F. '{print $$1"."$$2+1".0"}'))
else
	$(eval NEW_VERSION := $(VERSION))
endif
	@echo "Releasing version $(NEW_VERSION)"
	@sed -i '' 's/version = ".*"/version = "$(NEW_VERSION)"/' pyproject.toml
	@sed -i '' 's/__version__ = ".*"/__version__ = "$(NEW_VERSION)"/' src/__init__.py
	git add pyproject.toml src/__init__.py
	git commit -m "release: v$(NEW_VERSION)"
	git tag -a "v$(NEW_VERSION)" -m "Release v$(NEW_VERSION)"
	@echo ""
	@echo "Release v$(NEW_VERSION) created. Push with: git push && git push --tags"

# CLI shortcuts
detect: ## Run detect command (usage: make detect IMAGE=path/to/image.png)
	$(BIN)/watermark-whitehat detect $(IMAGE)

run-test: ## Run test suite on image (usage: make run-test IMAGE=path/to/image.png)
	$(BIN)/watermark-whitehat test $(IMAGE)
