# Руководство по участию в проекте

Спасибо за интерес к проекту XMI! Мы рады любому вкладу в развитие библиотеки.

## Как начать

1. Форкните репозиторий
2. Клонируйте свой форк:
   ```bash
   git clone https://github.com/your-username/xmi.git
   cd xmi
   ```
3. Настройте окружение для разработки:
   ```bash
   python -m venv venv
   source venv/bin/activate  # Windows: venv\Scripts\activate
   pip install -e ".[dev]"
   pre-commit install
   ```

## Процесс разработки

### Ветвление (GitFlow)

Проект использует GitFlow:
- `main` - стабильная версия
- `develop` - активная разработка
- `feature/*` - новые функции
- `bugfix/*` - исправления ошибок
- `release/*` - подготовка релизов
- `hotfix/*` - срочные исправления в production

Создайте ветку от `develop`:
```bash
git checkout develop
git pull origin develop
git checkout -b feature/my-awesome-feature
```

### Test-Driven Development (TDD)

Мы следуем TDD подходу:

1. **Red**: Напишите тест, который не проходит
2. **Green**: Напишите минимальный код, чтобы тест прошёл
3. **Refactor**: Улучшите код, сохраняя работоспособность тестов

Пример:

```python
# tests/test_my_feature.py
import pytest
from xmi.core import MyClass


class TestMyClass:
    """Тесты для MyClass."""

    def test_my_feature(self) -> None:
        """Проверяем, что my_feature работает корректно."""
        # arrange
        sut = MyClass()

        # act
        result = sut.my_method("test")

        # assert
        assert result == "expected"
```

### Стиль кода

#### Python

- Используйте type hints для всех функций и методов
- Покрытие кода тестами должно быть >90%
- Следуйте PEP 8 (проверяется black и ruff)
- Документируйте публичные API с помощью docstrings (Google style)

Пример docstring:

```python
def my_function(arg1: str, arg2: int) -> bool:
    """Краткое описание функции.

    Подробное описание того, что делает функция,
    если требуется более детальное объяснение.

    Args:
        arg1: Описание первого аргумента.
        arg2: Описание второго аргумента.

    Returns:
        Описание возвращаемого значения.

    Raises:
        ValueError: Когда arg2 отрицательный.

    Examples:
        >>> my_function("test", 42)
        True
    """
    if arg2 < 0:
        raise ValueError("arg2 должен быть положительным")
    return len(arg1) > arg2
```

#### Тесты

```python
class TestMyClass:
    """Тесты для MyClass."""

    def test_method_with_valid_input(self) -> None:
        """Проверяем поведение метода с валидными данными."""
        # arrange
        sut = MyClass()
        input_data = "test"

        # act
        result = sut.method(input_data)

        # assert
        assert result is not None


# Параметрические тесты
@pytest.mark.parametrize(
    "input_value,expected",
    [
        ("test1", True),
        ("test2", False),
        ("", False),
    ],
)
def test_method_parametrized(input_value: str, expected: bool) -> None:
    """Проверяем метод с различными входными данными."""
    # arrange
    sut = MyClass()

    # act
    result = sut.method(input_value)

    # assert
    assert result == expected
```

### Запуск проверок

Перед коммитом убедитесь, что все проверки проходят:

```bash
# Форматирование
black src tests

# Линтинг
ruff check src tests

# Проверка типов
mypy src

# Тесты
pytest

# Тесты с покрытием
pytest --cov=xmi --cov-report=term-missing

# Все проверки сразу
pre-commit run --all-files
```

## Правила коммитов

### Conventional Commits

Используем [Conventional Commits](https://www.conventionalcommits.org/ru/):

```
<тип>: <Краткое описание>

[Детальное описание]

[Футер]
```

#### Типы коммитов

- `feat:` - новая функциональность
- `fix:` - исправление ошибки
- `docs:` - изменения в документации
- `style:` - форматирование, отступы (не влияет на код)
- `refactor:` - рефакторинг кода
- `test:` - добавление или изменение тестов
- `chore:` - изменения в инфраструктуре, зависимостях
- `perf:` - улучшение производительности
- `ci:` - изменения в CI/CD

#### Правила оформления

- Используйте **русский язык**
- Заголовок с **заглавной буквы**
- Заголовок не больше **50 символов**
- Детальное описание не больше **120 символов** на строку
- Отделяйте заголовок от описания пустой строкой
- **Не использовать смайлики** и псевдографику

#### Примеры

```
feat: Добавить поддержку стереотипов в метамодель

Реализован класс Stereotype с поддержкой базовых операций.
Добавлены тесты для проверки создания и применения стереотипов.
```

```
fix: Исправить парсинг атрибутов с множественностью

Исправлена ошибка при чтении атрибутов с multiplicity из XMI.
Добавлен регрессионный тест.

Closes #123
```

```
docs: Обновить примеры использования в README

Добавлены примеры работы с ассоциациями и композицией.
```

### Семантическое версионирование

Проект использует [Semantic Versioning](https://semver.org/lang/ru/):

- `MAJOR` - несовместимые изменения API
- `MINOR` - новая функциональность (обратно совместимая)
- `PATCH` - исправления ошибок (обратно совместимые)

## Pull Request

1. Убедитесь, что все тесты проходят
2. Обновите документацию, если требуется
3. Опишите изменения в PR:
   - Что изменено
   - Почему изменено
   - Как это работает
   - Ссылки на связанные issue

### Шаблон PR

```markdown
## Описание

Краткое описание изменений.

## Тип изменения

- [ ] Исправление ошибки (bugfix)
- [ ] Новая функциональность (feature)
- [ ] Breaking change (изменение, нарушающее обратную совместимость)
- [ ] Документация

## Как протестировано

Описание того, как изменения были протестированы.

## Чеклист

- [ ] Код соответствует стилю проекта
- [ ] Проведён self-review
- [ ] Код прокомментирован в сложных местах
- [ ] Обновлена документация
- [ ] Изменения не создают новых warnings
- [ ] Добавлены тесты
- [ ] Все тесты проходят локально
- [ ] Зависимые изменения были смержены
```

## Архитектура

### Hexagonal Architecture

```
src/xmi/
├── core/           # Доменная модель (центр гексагона)
│   ├── model.py   # Основные классы метамодели
│   ├── elements.py
│   └── relationships.py
├── ports/          # Интерфейсы (порты)
│   ├── reader.py  # Интерфейс для чтения
│   └── writer.py  # Интерфейс для записи
└── adapters/       # Адаптеры (реализации портов)
    ├── xmi_reader.py
    └── xmi_writer.py
```

### Принципы SOLID

- **S**ingle Responsibility - один класс = одна ответственность
- **O**pen/Closed - открыт для расширения, закрыт для модификации
- **L**iskov Substitution - подклассы должны быть взаимозаменяемы
- **I**nterface Segregation - много узких интерфейсов лучше одного широкого
- **D**ependency Inversion - зависимости на абстракциях, а не на конкретике

## Вопросы?

- Откройте [issue](https://github.com/yourusername/xmi/issues)
- Задайте вопрос в [discussions](https://github.com/yourusername/xmi/discussions)

Спасибо за ваш вклад! 🎉
