# csad2026KI408NovosadRomanIvanovych14

## Інформація про лабораторну роботу

- **ПІП: Новосад Роман Іванович
- **Група:** КІ-408
- **Варіант:** 14 — Python, venv + скрипт запуску, pytest

## Опис проєкту

Репозиторій містить AI-агента для VS Code Copilot, який допомагає створити кросплатформний Python-проєкт Hello World із віртуальним середовищем `venv`, скриптами запуску та тестами `pytest`. Агент також налаштовує CI на GitHub Actions для Windows, Linux і macOS та перевіряє результат.

## Запуск агента

1. Відкрий папку репозиторію у VS Code.
2. Відкрий Copilot Chat.
3. Вибери агента `build-engineer`.
4. Виконай команду `/init`.

## Доступні commands

- `/git-init` — перевірити Git-репозиторій і створити або доповнити `.gitignore`.
- `/create-project` — створити scaffold Python-проєкту Hello World.
- `/create-build` — налаштувати venv, запуск, pytest-тести та CI wrapper-скрипти.
- `/create-actions` — налаштувати кросплатформний GitHub Actions workflow.
- `/check` — перевірити файли та роботу проєкту й вивести статус PASS/FAIL.
- `/init` — послідовно виконати всі етапи та фінальну перевірку.
