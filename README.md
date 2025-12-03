# XMI - Библиотека для работы с XMI 2.1 и UML моделями

[![CI](https://github.com/yourusername/xmi/actions/workflows/ci.yml/badge.svg)](https://github.com/yourusername/xmi/actions/workflows/ci.yml)
[![codecov](https://codecov.io/gh/yourusername/xmi/branch/main/graph/badge.svg)](https://codecov.io/gh/yourusername/xmi)
[![Python Version](https://img.shields.io/badge/python-3.14+-blue.svg)](https://www.python.org/downloads/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

Библиотека для работы с UML моделями классов и их сериализацией/десериализацией в формате XMI 2.1.

## Описание

Иногда требуется синхронизировать UML-модели (в разных редакторах) с объектно-ориентированными моделями.
Это нужно, например, при написании конвертера из JSON Schema в UML Class Model или в аналогичных случаях.

В качестве универсального формата UML-редакторов подходит спецификация XMI 2.1.
Эта библиотека содержит метамодель классов и отношений, позволяет материализовать её из файлов `.xmi` и, наоборот, создавать из модели файлы `.xmi`.

## Возможности

- 🏗️ **Конструирование моделей**: Создание объектно-ориентированных моделей с использованием метамодели и удобного API
- 📥 **Материализация**: Загрузка моделей из XMI-документов
- 📤 **Дематериализация**: Сохранение моделей в XMI-документы
- 🔄 **Идемпотентность**: Полный цикл Model → XMI → Model сохраняет целостность данных
- 🎯 **Соответствие стандартам**: Поддержка спецификации XMI 2.1
- 🏛️ **Hexagonal Architecture**: Чистая архитектура с разделением на порты и адаптеры

## Требования

- Python 3.14+
- Pydantic 2.10+
- lxml 5.3+

## Установка

### Из исходников (для разработки)

```bash
git clone https://github.com/yourusername/xmi.git
cd xmi
pip install -e ".[dev]"
```

### Из PyPI (когда будет опубликовано)

```bash
pip install xmi
```

## Быстрый старт

```python
from xmi import Model, Class, Attribute

# Создание модели
model = Model(name="MyModel")

# Добавление класса
user_class = Class(name="User")
user_class.attributes.append(
    Attribute(name="username", type="String")
)
model.add_element(user_class)

# Сохранение в XMI
from xmi.adapters import XmlXmiWriter
writer = XmlXmiWriter()
writer.write(model, "output.xmi")

# Загрузка из XMI
from xmi.adapters import XmlXmiReader
reader = XmlXmiReader()
loaded_model = reader.read("output.xmi")
```

## Разработка

### Настройка окружения

1. Клонируйте репозиторий:
```bash
git clone https://github.com/yourusername/xmi.git
cd xmi
```

2. Создайте виртуальное окружение и установите зависимости:
```bash
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -e ".[dev]"
```

3. Установите pre-commit hooks:
```bash
pre-commit install
```

### Релизы и версионирование

Проект использует автоматизированное семантическое версионирование:

- **Коммиты** следуют [Conventional Commits](https://www.conventionalcommits.org/ru/)
- **Версии** следуют [Semantic Versioning](https://semver.org/lang/ru/)
- **CHANGELOG** генерируется автоматически
- **Релизы** создаются автоматически при мердже в `main`

Подробнее см. [docs/3. Процесс релизов.md](docs/3.%20Процесс%20релизов.md)

### Запуск тестов

```bash
# Запуск всех тестов
pytest

# Запуск с покрытием
pytest --cov=xmi --cov-report=html

# Запуск конкретного теста
pytest tests/test_basic.py::test_example
```

### Линтеры и форматтеры

```bash
# Black - форматирование кода
black src tests

# Ruff - линтинг
ruff check src tests

# Mypy - проверка типов
mypy src

# Все проверки сразу (через pre-commit)
pre-commit run --all-files
```

### Структура проекта

```
xmi/
├── src/xmi/              # Исходный код библиотеки
│   ├── core/            # Доменная модель (метамодель UML)
│   ├── ports/           # Интерфейсы (порты)
│   └── adapters/        # Адаптеры (XMI reader/writer)
├── tests/               # Тесты
├── docs/                # Документация
├── .github/             # GitHub Actions workflows
├── pyproject.toml       # Конфигурация проекта
└── README.md           # Этот файл
```

## Архитектура

Проект следует принципам Hexagonal Architecture:

- **Core (Domain)**: Метамодель UML (классы, атрибуты, отношения, стереотипы)
- **Ports**: Интерфейсы для работы с моделью
- **Adapters**: Реализации для XMI (in/out)

## Принципы разработки

- ✅ TDD (Test-Driven Development)
- ✅ SOLID принципы
- ✅ Чистая архитектура
- ✅ Типизация (mypy strict mode)
- ✅ Покрытие кода тестами >90%

## Дорожная карта

Подробный план работ находится в [docs/2. План работ.md](docs/2.%20План%20работ.md)

Основные этапы:
1. ✅ Подготовка и настройка инфраструктуры
2. 🚧 Проектирование доменной модели
3. 📋 Разработка Core (метамодель)
4. 📋 Разработка XMI Reader
5. 📋 Разработка XMI Writer
6. 📋 Интеграционное тестирование
7. 📋 Документация
8. 📋 Релиз

## Вклад в проект

Мы приветствуем вклад в развитие проекта! Пожалуйста:

1. Создайте форк репозитория
2. Создайте ветку для вашей функции (`git checkout -b feature/amazing-feature`)
3. Закоммитьте изменения (`git commit -m 'feat: Добавить amazing-feature'`)
4. Отправьте изменения в ветку (`git push origin feature/amazing-feature`)
5. Откройте Pull Request

### Правила коммитов

Используем [Conventional Commits](https://www.conventionalcommits.org/ru/):

- `feat:` - новая функциональность
- `fix:` - исправление ошибок
- `docs:` - изменения в документации
- `test:` - добавление или изменение тестов
- `refactor:` - рефакторинг кода
- `chore:` - изменения в инфраструктуре

## Лицензия

Этот проект распространяется под лицензией MIT. См. файл [LICENSE](LICENSE) для подробностей.

## Авторы

XMI Project Contributors

## Поддержка

- 📖 [Документация](https://xmi.readthedocs.io) (в разработке)
- 🐛 [Issue Tracker](https://github.com/yourusername/xmi/issues)
- 💬 [Discussions](https://github.com/yourusername/xmi/discussions)
