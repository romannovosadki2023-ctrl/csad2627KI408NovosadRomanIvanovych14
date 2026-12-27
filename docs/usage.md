# Інструкція з запуску

## Запуск агента в VS Code

1. Відкрийте корінь репозиторію в VS Code.
2. Відкрийте Copilot Chat.
3. Виберіть агента `build-engineer`.
4. Виконайте повну послідовну збірку та перевірку:

```text
/init
```

Для окремої перевірки поточного стану проєкту використайте:

```text
/check
```

## Локальна збірка та перевірка

Виконуйте команди з кореня репозиторію.

### Linux/macOS

```bash
./ci.sh
```

### Windows

```bat
ci.bat
```

## Запуск програми

### Через wrapper

#### Linux/macOS

```bash
./run.sh
```

#### Windows

```bat
run.bat
```

### Через зібраний файл

#### Linux/macOS

```bash
python3 dist/hello.py
```

#### Windows

```bat
python dist\hello.py
```

## Запуск тестів

### Linux/macOS

```bash
.venv/bin/python -m pytest -v
```

### Windows

```bat
.venv\Scripts\python -m pytest -v
```
