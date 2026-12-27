# Copilot Instructions

## Repository state

- The repository has two coupled outputs: VS Code Copilot configuration (`.github/agents/`, `.github/skills/`, `.github/prompts/`) and the generated Python/CI project (`src/`, `tests/`, wrappers, and `.github/workflows/ci.yml`).
- The instruction files are the source of truth for repository scaffolding. Generated files may be absent on `develop` and are created by the `/create-project`, `/create-build`, and `/create-actions` workflows; do not create them as a side effect of instruction-only edits.
- Do not report the repository as complete until `/check` prints `Статус: PASSED`.
- Do not generate application files as a side effect of editing the agent configuration unless the user explicitly requests the corresponding `/create-project`, `/create-build`, or `/create-actions` workflow.
- Treat `.github/agents/`, `.github/skills/`, `.github/prompts/`, `README.md`, and `docs/` as the source of truth for the repository’s VS Code Copilot format. Keep their names and Ukrainian/English conventions consistent with those files.
- Use `git --no-pager status --short --branch` to distinguish the current branch and pre-existing work before making changes. Do not discard unrelated changes or change branches without an explicit request.

## Project architecture

This repository defines a VS Code Copilot build-engineer agent; its prompts and skills describe how to generate and verify a cross-platform Python Hello World project.

- `.github/agents/build-engineer.agent.md` defines the agent's role, constraints, and completion criteria.
- `.github/skills/` holds the detailed `project-scaffold`, `build-and-test`, and `github-actions` procedures.
- `.github/prompts/` exposes the user commands. `/init` orchestrates `/git-init`, `/create-project`, `/create-build`, `/create-actions`, and `/check` in that order, stopping at the first failure.
- The generated app flow is `project_name=hello` → `src/hello.py` and `src/add.py` → pytest configuration and launch/CI wrappers → `.github/workflows/ci.yml`. The CI wrappers run tests and stage the app in `dist/`; the workflow selects the platform-specific wrapper and uploads the artifact.
- `docs/architecture.md` describes this flow and the responsibilities of agents, skills, and prompts.
- `/init` is the only end-to-end orchestrator. Prompt files must be read and executed as complete instructions; do not pre-run `/check` or later stages before their prerequisites have passed.
- The custom `/init` prompt must keep `name: init` in frontmatter and its description must clearly distinguish the repository orchestrator from the built-in VS Code `Generate Agent Instructions` command.
- The workflow is sequential: `/git-init` → `/create-project` → `/create-build` → `/create-actions` → `/check`. Stop at the first failed step and do not substitute an unverified success.
- `src/hello.py` is the application entry point and imports `add` from `src/add.py`; pytest imports `add` with `pytest.ini` set to `pythonpath = src`.
- `src/hello.py` is copied to `dist/hello.py` together with `src/add.py`; therefore the copied entry point must remain self-contained with both files in `dist/`.
- `.github/workflows/ci.yml` is orchestration only: it selects a matrix runner and invokes `./ci.sh` or `ci.bat`. Python, pip, and pytest commands belong in those wrappers, not in the workflow.

## Build and test commands

Run commands from the repository root. Create `.venv` only when it does not exist, and never activate it; use its interpreter directly.

Create the environment:

```bash
# Linux/macOS
python3 -m venv .venv

# Windows
python -m venv .venv
```

Install dependencies:

```bash
# Linux/macOS
.venv/bin/python -m pip install -r requirements.txt

# Windows
.venv\Scripts\python.exe -m pip install -r requirements.txt
```

Run the full test suite:

```bash
# Linux/macOS
.venv/bin/python -m pytest -v

# Windows
.venv\Scripts\python.exe -m pytest -v
```

Run only the addition test:

```bash
# Linux/macOS
.venv/bin/python -m pytest -v tests/test_basic.py::test_basic_addition

# Windows
.venv\Scripts\python.exe -m pytest -v tests\test_basic.py::test_basic_addition
```

Use the platform wrappers for app and CI workflows:

```bash
# Linux/macOS
./run.sh
./ci.sh

# Windows
run.bat
ci.bat
```

No repository lint command or lint configuration is currently present. Do not invent one; validate YAML or Python changes using the checks below only when the relevant files and tools exist.

When workflow files exist, validate YAML with an available parser:

```powershell
python -c "import yaml; yaml.safe_load(open('.github/workflows/ci.yml', encoding='utf-8'))"
```

If `actionlint` is available, it may be used as an additional CI configuration check. The workflow must contain `ubuntu-latest`, `windows-latest`, and `macos-latest`.

When validating the generated project:

```powershell
# Windows
python dist\hello.py
```

```bash
# Linux/macOS
python3 dist/hello.py
```

## Repository-specific conventions

- Check a file's contents before changing it. Preserve existing non-conflicting content, report differing files instead of overwriting them, and keep repeated runs idempotent.
- Before changing an existing file, explain whether its content could be replaced or conflict with the requested change.
- Stop at the first error and report the step, exact file or command, and failure reason. Do not hide a failed check or claim success without a final `PASSED` status from `/check`.
- `/check` is read-only for project files. It may use `.venv/` and `.pytest_cache/`, but must not create or modify source, test, build, workflow, or ignore files.
- `/check` must set `PYTHONDONTWRITEBYTECODE=1` for Python commands and must never treat missing generated files as something it creates.
- Keep platform-specific environment paths correct: `.venv/bin/python` on Linux/macOS and `.venv\Scripts\python.exe` on Windows. All Python and pip invocations in wrappers must use that environment; do not activate it.
- Bash wrappers use `set -euo pipefail`. Batch wrappers check `%errorlevel%` after each command and exit non-zero on failure.
- `pytest.ini` configures `pythonpath = src` and `testpaths = tests`; tests import the application module from `src`.
- Keep build/test execution in `ci.sh` and `ci.bat`. The GitHub Actions workflow uses a Windows/Linux/macOS matrix and invokes only the matching wrapper in its `run` steps; do not duplicate Python, pip, or pytest commands in the workflow.
- The `/git-init` prompt requires literal `build/`, `dist/`, and `.venv/` lines in `.gitignore`; an existing `.venv` line does not satisfy `.venv/`. `/check` validates full-line matches exactly.
- Keep `.venv/`, `dist/`, and build output out of Git. `.gitignore` must contain exact full-line entries `build/`, `dist/`, and `.venv/`; an entry such as `.venv` does not satisfy `.venv/`.
