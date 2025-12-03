.PHONY: help install install-dev test test-cov lint format type-check clean pre-commit build release version

help:  ## Показать это сообщение помощи
	@echo "Доступные команды:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2}'

install:  ## Установить основные зависимости
	pip install -e .

install-dev:  ## Установить зависимости для разработки
	pip install -e ".[dev]"
	pre-commit install

test:  ## Запустить тесты
	pytest

test-cov:  ## Запустить тесты с покрытием
	pytest --cov=xmi --cov-report=term-missing --cov-report=html

lint:  ## Запустить линтеры
	ruff check src tests

format:  ## Отформатировать код
	black src tests
	ruff check --fix src tests

type-check:  ## Проверить типы
	mypy src

clean:  ## Очистить временные файлы
	rm -rf build dist *.egg-info
	rm -rf .pytest_cache .mypy_cache .ruff_cache
	rm -rf htmlcov .coverage coverage.xml
	find . -type d -name __pycache__ -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete

pre-commit:  ## Запустить pre-commit для всех файлов
	pre-commit run --all-files

build:  ## Собрать пакет
	python -m build

version:  ## Показать текущую и следующую версию
	@echo "Текущая версия:"
	@python -c "import sys; sys.path.insert(0, 'src'); import xmi; print(xmi.__version__)"
	@echo "\nСледующая версия (будет создана при релизе):"
	@semantic-release version --print || echo "Установите python-semantic-release: pip install python-semantic-release"

changelog:  ## Показать unreleased изменения
	@semantic-release changelog --unreleased || echo "Установите python-semantic-release: pip install python-semantic-release"

release-check:  ## Проверить, что будет сделано при релизе
	@echo "Анализ коммитов для релиза:"
	@semantic-release version --print || echo "Установите python-semantic-release: pip install python-semantic-release"

all: format lint type-check test  ## Запустить все проверки
