"""Базовые тесты для проверки работоспособности тестового окружения."""

import pytest


class TestBasic:
    """Базовые тесты инфраструктуры."""

    def test_import_xmi(self) -> None:
        """Проверяем, что пакет xmi импортируется."""
        # arrange & act
        import xmi

        # assert
        assert xmi is not None

    def test_example(self) -> None:
        """Пример простого теста."""
        # arrange
        expected = 2

        # act
        result = 1 + 1

        # assert
        assert result == expected


@pytest.mark.parametrize(
    "value,expected",
    [
        (0, False),
        (1, True),
        (-1, True),
        (100, True),
    ],
)
def test_parametrized_example(value: int, expected: bool) -> None:
    """Пример параметрического теста."""
    # arrange & act
    result = bool(value)

    # assert
    assert result == expected
