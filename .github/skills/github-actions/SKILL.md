---
name: github-actions
description: Застосовувати для налаштування GitHub Actions CI для кросплатформного Python-проєкту на Linux, Windows і macOS без прямих команд python/pip/pytest у workflow.
---

# Skill: github-actions

## Вхідні параметри

- Наявні скрипти `ci.sh` для Linux/macOS та `ci.bat` для Windows.
- Наявний каталог `dist/`, який CI має створити та заповнити артефактами.
- Репозиторій розміщений на GitHub.

## Очікуваний вихід

Створити файл `.github/workflows/ci.yml` із такою конфігурацією:

- Тригери:
  - `push` для гілок `develop` та `master`.
  - `pull_request` для гілок `develop` та `master`.
- Одна job із матрицею операційних систем:
  - `ubuntu-latest`
  - `windows-latest`
  - `macos-latest`
- Для матриці встановити `fail-fast: false`.
- Кроки:
  1. `actions/checkout`
  2. `actions/setup-python@v5` із `python-version: "3.12"`
  3. Запуск `./ci.sh` на не-Windows системах із `shell: bash`.
  4. Запуск `ci.bat` на Windows із `shell: cmd`.
  5. `actions/upload-artifact@v4` із:
     - шляхом `dist/`
     - унікальним ім’ям `hello-${{ matrix.os }}`
     - `if-no-files-found: error`

## Обов’язкова структура кроків запуску

Для Linux/macOS:

```yaml
- name: Run CI (Linux/macOS)
  if: runner.os != 'Windows'
  shell: bash
  run: ./ci.sh
```

Для Windows:

```yaml
- name: Run CI (Windows)
  if: runner.os == 'Windows'
  shell: cmd
  run: ci.bat
```

## Заборонене в workflow

- Не виконувати команди `python`, `pip` або `pytest` напряму в кроках `run` файла `ci.yml`.
- Не дублювати логіку `ci.sh` або `ci.bat` всередині workflow.
- Не використовувати секрети, змінні секретного доступу або credentials.
- Не містити слова `token`, `password` або `secret` у конфігурації workflow.
- Не передавати дані або артефакти в зовнішні системи поза GitHub Actions.

## Правила роботи з файлами

- Не перезаписувати наявний `.github/workflows/ci.yml` без перевірки поточного вмісту.
- Якщо файл уже має очікувану конфігурацію, залишити його без змін.
- Якщо файл відрізняється, не перезаписувати автоматично та повідомити користувача.
- Не створювати додаткові workflow-файли для тієї самої CI-задачі.
- Повторне виконання skill має бути ідемпотентним.

## Перевірки

Після створення або оновлення перевірити:

1. YAML-файл синтаксично валідний.
   - За наявності PyYAML:

     ```bash
     python -c "import yaml; yaml.safe_load(open('.github/workflows/ci.yml', encoding='utf-8'))"
     ```

   - За наявності `actionlint`:

     ```bash
     actionlint
     ```

2. У workflow присутні всі три операційні системи:
   - `ubuntu-latest`
   - `windows-latest`
   - `macos-latest`
3. Тригери налаштовані для `push` і `pull_request` на гілки `develop` та `master`.
4. Матриця має `fail-fast: false`.
5. Кроки запуску викликають лише `./ci.sh` або `ci.bat`.
6. Кроки `run` не містять `python`, `pip` або `pytest`.
7. Крок завантаження артефакта використовує `dist/`, `hello-${{ matrix.os }}` і `if-no-files-found: error`.
8. Файл не містить слів `token`, `password` або `secret`.

## Типова помилка

Якщо на runner Linux/macOS скрипт `ci.sh` не має права на виконання, встановити виконуваний бітовий режим через Git:

```bash
git update-index --chmod=+x ci.sh
```

Якщо об’єкт CI все ще не запускається, перевірити локальний режим файла і використати Bash-інструкцію:

```yaml
shell: bash
run: ./ci.sh
```

Не викликати Python, pip або pytest напряму з `ci.yml`.

## Приклад входу

```text
ci.sh
ci.bat
dist/
python=3.12
```

## Очікуваний результат

```text
.github/workflows/ci.yml
```

Workflow має запускатися для push і pull request у `develop` та `master`, виконувати відповідний CI-wrapper на кожній операційній системі з матриці та завантажувати унікальний артефакт `dist/` для кожного runner-а.
