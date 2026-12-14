# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

A personal learning repository (public on GitHub): Markdown notes, small Python exercises with tests, and small projects. Most prose, including READMEs, templates and notes, is written in **Persian**. Keep new content in Persian unless the user asks otherwise. Code, file names and commit messages are in English.

## Commands

The CI in `.github/workflows/check.yml` uses Python 3.12 and only the standard library. It runs on every push and PR:

```bash
python -m compileall -q exercises projects                      # syntax check
python -m unittest discover -s exercises/python/001-fizzbuzz -p "test_*.py"   # one exercise's tests
shellcheck scripts/*.sh                                          # lint shell scripts
```

To run all exercise tests the way CI does, loop over every directory that contains a `test_*.py` file. Each exercise is tested on its own: there is no package structure, and every test file puts its own directory on `sys.path` and imports `solution`.

Scaffolding (auto-numbers the new item from the existing count in its topic folder):

```bash
bash scripts/new-note.sh <topic> <name>        # -> notes/<topic>/NN-<name>.md from templates/note.md
bash scripts/new-exercise.sh <topic> <name>    # -> exercises/<topic>/NNN-<name>/README.md from templates/exercise.md
```

`new-exercise.sh` only creates the README. Add `solution.py` and `test_solution.py` yourself, following `exercises/python/001-fizzbuzz/`, so that CI picks the exercise up.

## Layout and conventions (from CONTRIBUTING.md)

- `notes/<topic>/NN-name.md`: two-digit prefix, one folder per topic.
- `exercises/<topic>/NNN-name/`: three-digit prefix, with `README.md`, `solution.py` and `test_solution.py` (`unittest`).
- `projects/<name>/`: self-contained small apps. `todo-app` is an `argparse` CLI that stores its data in `projects/todo-app/todos.json` (gitignored inside the project).
- `templates/`: the Persian note and exercise templates. The scaffolding scripts fill in their fields with `sed`, matching the Persian field labels, so keep those labels unchanged if you edit the templates.
- File and folder names are lowercase English with hyphens.
- `.editorconfig`: 2-space indent, 4 for Python, LF line endings.

## Commit messages

Use the format `type(topic): short description`, where type is one of `notes`, `exercise`, `project`, `docs` or `chore`. For example: `notes(python): add list comprehension`.

Small changes go straight to `main`. Larger ones go on a branch (e.g. `notes/python-loops`) with a PR, using `.github/pull_request_template.md`.
