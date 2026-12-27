---
description: Перевірити інструкції та згенерований Python-проєкт без редагування файлів і вивести підсумок PASS/FAIL.
agent: build-engineer
---

# check

## Режим роботи

ТІЛЬКИ ЧИТАННЯ для файлів проєкту: не створюй, не змінюй і не видаляй файли проєкту. Дозволено створити або використати лише тимчасові каталоги `.venv/` і `.pytest_cache/`, оскільки вони мають бути в `.gitignore`. Не запускай команди, що змінюють інші файли проєкту.

Виконай усі перевірки, виведи таблицю з результатом `PASS` або `FAIL` для кожного пункту та після неї підсумковий статус. Якщо передумова не виконується або команда завершується помилкою, познач відповідний пункт `FAIL`, занотуй причину й продовж перевірки, які ще можна виконати.

## Передумови

- Поточний каталог є коренем git-репозиторію.
- Не змінюй робочу гілку, індекс Git або файли проєкту.
- Дозволені локальні зміни лише всередині `.venv/` та `.pytest_cache/`.
- Щоб Python не створював `__pycache__/` у проєкті, запускай усі Python-команди з `PYTHONDONTWRITEBYTECODE=1` (на Windows встанови змінну середовища для відповідної команди).

## Перевірки

1. **Інструкції та skills**
   - Існує `.github/agents/build-engineer.agent.md`.
   - Існують три skill-файли:
     - `.github/skills/project-scaffold/SKILL.md`
     - `.github/skills/build-and-test/SKILL.md`
     - `.github/skills/github-actions/SKILL.md`
   - Кожен із трьох skills має розділи «Вхід», «Вихід» і «Перевірки».

2. **Файли проєкту**
   - Існують `src/hello.py`, `src/add.py`, `tests/test_basic.py`, `requirements.txt`, `pytest.ini`, `run.sh`, `run.bat`, `ci.sh` та `ci.bat`.

3. **Створення venv і залежності**
   - Визнач операційну систему.
   - Якщо `.venv/` відсутній, створи середовище:
     - Linux/macOS: `python3 -m venv .venv`
     - Windows: `python -m venv .venv`
   - Установи залежності з `requirements.txt` через Python саме з venv:
     - Linux/macOS: `.venv/bin/python -m pip install -r requirements.txt`
     - Windows: `.venv\Scripts\python.exe -m pip install -r requirements.txt`
   - Не використовуй `activate`. Не перезаписуй інші файли, щоб обійти помилки встановлення.

4. **pytest**
   - Запусти pytest з `PYTHONDONTWRITEBYTECODE=1`: `.venv/bin/python -m pytest -v` на Linux/macOS або `.venv\Scripts\python.exe -m pytest -v` на Windows.
   - Переконайся, що `test_basic_addition` пройшов (passed).

5. **Hello World**
   - Запусти `src/hello.py` інтерпретатором із venv з `PYTHONDONTWRITEBYTECODE=1`:
     - Linux/macOS: `.venv/bin/python src/hello.py`
     - Windows: `.venv\Scripts\python.exe src\hello.py`
   - Переконайся, що вивід містить рівно `Hello, World!`.

6. **GitHub Actions workflow**
   - Перевір `.github/workflows/ci.yml` як валідний YAML, використовуючи доступний `actionlint` або встановлений YAML-парсер.
   - Переконайся, що workflow містить `ubuntu-latest`, `windows-latest` і `macos-latest`.
   - Перевір усі значення `run`: вони мають викликати лише `./ci.sh` або `ci.bat`; прямі команди `python`, `pip` чи `pytest` у кроках `run` не допускаються.
   - Якщо немає доступного YAML-валідатора/парсера або workflow не читається, познач перевірку `FAIL` із причиною.

7. **Відстежувані файли**
   - Використай `git ls-files` і переконайся, що серед відстежуваних шляхів немає файлів у `build/`, `dist/` чи `.venv/`, а також `.env`, файлів `*.key` або `*.pem`.
   - Ця перевірка лише читає індекс Git; не змінюй його.

8. **Правила `.gitignore`**
   - Переконайся, що `.gitignore` містить правила `build/`, `dist/` і `.venv/`.

## Повідомлення про помилку

- Для кожного `FAIL` вкажи номер перевірки, конкретний файл або команду та причину.
- Не приховуй вивід і код завершення невдалої команди; не позначай невиконану перевірку як `PASS`.
- Якщо створення `.venv/` або встановлення залежностей не вдалося, познач відповідну перевірку та залежні від неї перевірки як `FAIL`, але продовж незалежні перевірки.
- Якщо є хоча б один `FAIL`, підсумковий статус — `FAILED`.
- Лише якщо всі перевірки мають `PASS`, підсумковий статус — `PASSED`.

## Формат результату

Виведи таблицю:

| Перевірка | Результат | Деталі |
|---|---|---|
| 1. Інструкції та skills | PASS/FAIL | Причина або короткий підсумок |
| 2. Файли проєкту | PASS/FAIL | Причина або короткий підсумок |
| 3. venv і залежності | PASS/FAIL | Причина або короткий підсумок |
| 4. pytest | PASS/FAIL | Причина або короткий підсумок |
| 5. Hello World | PASS/FAIL | Причина або короткий підсумок |
| 6. Workflow | PASS/FAIL | Причина або короткий підсумок |
| 7. Відстежувані файли | PASS/FAIL | Причина або короткий підсумок |
| 8. `.gitignore` | PASS/FAIL | Причина або короткий підсумок |

Після таблиці надрукуй рівно один підсумок:

```text
Статус: PASSED
```

або:

```text
Статус: FAILED
```
