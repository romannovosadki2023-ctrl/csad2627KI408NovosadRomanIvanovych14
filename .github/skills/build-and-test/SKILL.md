---
name: build-and-test
description: Застосовувати для налаштування віртуального середовища, pytest-тестів, скриптів запуску та локальної перевірки Python-проєкту на Linux, macOS і Windows.
---

# Skill: build-and-test

## Вхідні параметри

- Наявний файл `src/hello.py`.
- Наявний файл `src/add.py`.
- Каталог проєкту є поточною робочою директорією.

## Очікуваний вихід

Створити або узгоджено оновити такі файли:

- `requirements.txt` з залежністю `pytest>=7`.
- `pytest.ini` з конфігурацією:

  ```ini
  [pytest]
  pythonpath = src
  testpaths = tests
  ```

- `tests/test_basic.py` з тестом:

  ```python
  from add import add


  def test_basic_addition():
      assert add(2, 3) == 5
  ```

- `run.sh` для Linux/macOS.
- `run.bat` для Windows.
- `ci.sh` для Linux/macOS.
- `ci.bat` для Windows.
- Каталог `dist/`, який містить `hello.py` і `add.py` після виконання CI-скрипта.

## Створення та використання venv

- Linux/macOS:
  - Створення: `python3 -m venv .venv`.
  - Інтерпретатор: `.venv/bin/python`.
- Windows:
  - Створення: `python -m venv .venv`.
  - Інтерпретатор: `.venv\Scripts\python.exe`.
- Не використовувати `activate`.
- Усі команди Python виконувати через інтерпретатор із `.venv`.
- Не перестворювати `.venv`, якщо каталог уже існує.
- Додати `.venv/` до `.gitignore`, якщо такого правила ще немає.

## `run.sh`

Скрипт має використовувати Bash, вимкнений режим неуспіху та відповідний інтерпретатор venv:

```bash
#!/usr/bin/env bash
set -euo pipefail
```

Поведінка:

1. Створити `.venv`, якщо він відсутній.
2. Встановити `requirements.txt`.
3. Запустити `src/hello.py` через інтерпретатор із venv.

## `run.bat`

Скрипт має перевіряти `%errorlevel%` після кожної команди та завершуватися з ненульовим кодом у разі помилки.

Поведінка:

1. Створити `.venv`, якщо він відсутній.
2. Встановити `requirements.txt` через `.venv\Scripts\python.exe`.
3. Запустити `src/hello.py` через `.venv\Scripts\python.exe`.
4. Після кожної команди перевірити `%errorlevel%` і виконати вихід із ненульовим кодом.

## `ci.sh`

Скрипт має використовувати Bash, вимкнений режим неуспіху та відповідний інтерпретатор venv:

```bash
#!/usr/bin/env bash
set -euo pipefail
```

Поведінка:

1. Створити `.venv`, якщо він відсутній.
2. Встановити `requirements.txt`.
3. Виконати `python -m pytest -v` через інтерпретатор із venv.
4. Створити каталог `dist/`, якщо він відсутній.
5. Скопіювати `src/hello.py` і `src/add.py` у `dist/`.

## `ci.bat`

Скрипт має перевіряти `%errorlevel%` після кожної команди та завершуватися з ненульовим кодом у разі помилки.

Поведінка:

1. Створити `.venv`, якщо він відсутній.
2. Встановити `requirements.txt` через `.venv\Scripts\python.exe`.
3. Виконати `.venv\Scripts\python.exe -m pytest -v`.
4. Створити каталог `dist/` і скопіювати `src/hello.py` та `src/add.py`.
5. Після кожної команди перевірити `%errorlevel%` і завершитися з ненульовим кодом при помилці.

## Правила роботи з файлами

- Не перезаписувати наявні файли без попередньої перевірки їхнього вмісту.
- Якщо файл уже має очікуваний вміст, залишити його без змін.
- Якщо файл відрізняється від очікуваного, повідомити про конфлікт і не перезаписувати його.
- Не дублювати рядки в `requirements.txt`; записати лише одне правило `pytest>=7`.
- Не перестворювати `.venv`, якщо він існує.
- Не використовувати `activate`.
- Не відстежувати `.venv/` та `dist/` у Git.
- Для `run.sh` та `ci.sh` встановити виконуваний бітовий режим через:

  ```bash
  git update-index --chmod=+x run.sh ci.sh
  ```

## Перевірки

Після виконання перевірити:

1. Команда pytest показує тест `test_basic_addition` зі статусом `PASSED`.
2. Після CI існує `dist/hello.py`.
3. Команда для поточної ОС запускає зібраний файл:
   - Linux/macOS: `python3 dist/hello.py`.
   - Windows: `python dist\hello.py`.
4. Команда друкує рівно `Hello, World!`.
5. `.venv/` та `dist/` не потрапляють до Git.
6. `run.sh` та `ci.sh` мають режим виконання.

## Типові помилки

- Не знайдено `python` або `python3`: перевірити наявність і доступність команди інтерпретатора в PATH.
- Windows: інтерпретатор venv знаходиться в `.venv\Scripts\python.exe`, а не в `.venv/bin/python`.
- Linux/macOS: інтерпретатор venv знаходиться в `.venv/bin/python`, а не в `.venv\Scripts\python.exe`.
- Не створювати `.venv` повторно: перевірити каталог перед виконанням `python -m venv`.
- Не додавати `.venv/` та `dist/` до Git.

## Приклад входу

```text
src/hello.py
src/add.py
```

## Очікуваний результат

```text
requirements.txt
pytest.ini
tests/test_basic.py
run.sh
run.bat
ci.sh
ci.bat
.venv/
dist/hello.py
dist/add.py
```

Очікувана перевірка:

```text
test_basic_addition PASSED
Hello, World!
```
