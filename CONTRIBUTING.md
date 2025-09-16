# Contributing Guide (Monorepo)

This document defines how we work in this LiDAR PlotSafe fork based on 3DFin/dendromatics.

## Prerequisites (Windows)
- Windows 11, Python 3.12
- Git, CMake, Ninja (optional), Visual Studio Build Tools (optional if compiling C++)
- Create and activate venv:
  - CMD: `.\\.venv\\Scripts\\activate.bat`
  - PowerShell: `.\\.venv\\Scripts\\Activate.ps1`
- Install dev stack (editable): run `setup-3dfin.ps1`

## Branching & Commits
- Branches: `feature/<name>` or `fix/<name>`; open PRs into `main`.
- Commit format (required):
  ```
  [YYYY-MM-DD] Brief summary of changes

  Detailed description of changes:
  - Add DBH calculation in metrics.py.
  - Fix outlier filter threshold.
  - Updated component X to integrate Y functionality.
  - Refactored component Z to improve readability and maintainability.
  - Fixed bug related to issue C, ensuring correct behavior.
  - Other minor improvements and optimizations.
  ```

## Style & Structure
- PEP8, snake_case, 4 spaces, max line length 88 for new code.
- Docstrings: Google/NumPy style for every function and class.
- Bilingual comments: English first, then Spanish on the next line.
- Modular code in the appropriate module; avoid monolithic scripts.

## Configuration
- Do not hardcode: read parameters from `config.yaml` and/or CLI flags.
- Keep compatibility with existing INI configs used by 3DFin when integrating.

## Logging
- Use Python `logging` with levels. Honor `--verbose` for DEBUG logging.

## Tests
- Pytest required for new functions/classes. Place tests under `tests/` near the package.
- Include edge cases and typical inputs. Provide small sample data when needed.

## Running
- CLI help: `python -m three_d_fin --help`
- Qt resources (if GUI changed): regenerate via `pyuic5`/`pyrcc5` or `hatch run qt-all`.
- Example pipeline run:
  ```
  3DFin cli path\\to\\input.las path\\to\\out_dir 3DFin-main\\src\\three_d_fin\\3DFinconfig.ini --normalize
  ```

## Licensing
- Preserve upstream GPL licenses on existing and derivative files.
- Proprietary header “© 2025 LiDAR PlotSafe Project. All rights reserved.” may be added only to new, non-derivative files explicitly authored here.

## CI (recommended)
- Lint + unit tests on PRs; optional smoke pipeline on small sample.

## Prompting (AI assistance)
- Include context (section number from the documentation), intended functionality, and example I/O in prompts.

