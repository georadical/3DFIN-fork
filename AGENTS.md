Scope: Entire monorepo (this directory and all subfolders)

Purpose
- Define rules, contracts, and expectations for all contributors and sub‑agents working on this LiDAR PlotSafe fork based on 3DFin and dendromatics.

Golden Principles
- Follow Project Documentation: All code and prompts must align with the “LiDAR PlotSafe Pipeline Documentation”. Reference section numbers when requesting code or clarifications.
- Python‑first: Improvements happen in Python; native (C++) libs are consumed as prebuilt wheels unless explicitly stated otherwise.

Code Style & Structure
- Style: PEP 8, snake_case, 4‑space indents, max line length 88 for NEW code. Do not reformat upstream code unnecessarily (many files use 120).
- Docstrings: Google or NumPy style for every public function and class.
- Comments: Add descriptive comments to every code snippet/block: first in English, immediately followed by the Spanish equivalent. Keep comments concise and concrete.
- Modularity: Implement each functionality in its designated module (e.g., io.py, preprocess.py, segmentation.py, features/metrics.py). Avoid monolithic scripts; prefer functions/classes.
- Configuration: Expose parameters via CLI flags and a config.yaml. Do not hardcode values; read from config.yaml or CLI. Maintain compatibility with existing INI configs where applicable.
- Logging: Use Python logging with levels (DEBUG/INFO/WARNING/ERROR). Honor a --verbose flag.
- Resource Management: Release large objects promptly; use context managers for files and external resources.

Testing & Quality
- Unit tests: For every new function/class, add a pytest test under the closest package tests/ folder. Cover typical inputs and edge cases.
- Smoke tests: Changes in processing/pipeline must include a minimal end‑to‑end run over a small sample dataset.
- Static checks: Prefer ruff and mypy if configured; do not introduce formatting tools not already present.

Version Control & Workflow
- Branching: main is protected. Use feature/* and fix/* branches. Submit PRs with small, reviewable changes.
- Commit messages (required format):
  [YYYY-MM-DD] Brief summary of changes

  Detailed description of changes:
  - Bullet 1
  - Bullet 2
  - …
- Environment: Assume Windows 11 Command Prompt compatibility. Provide Windows‑compatible commands for installs and scripts.

Architecture & Extensibility
- Work primarily in:
  - 3DFin-main/src/three_d_fin/processing/* for orchestration (GUI/CLI)
  - dendromatics-main/src/dendromatics/* for algorithms (stripe, individualization, sections)
  - New features in a dedicated Python namespace (e.g., three_d_fin/features or dendromatics/features) with clear I/O contracts.

Licensing (IMPORTANT)
- Upstream code (3DFin, dendromatics, CSF, pgeof) is GPL‑3.0 or similar. We must preserve upstream licenses on existing files and derivative modifications.
- Proprietary header “© 2025 LiDAR PlotSafe Project. All rights reserved.” may be added to NEW, non‑derivative files that are clearly separated. If a new file is a modification/derivative of GPL code, it remains GPL and must not be relabeled as proprietary.
- When in doubt, ask before adding headers. Do not remove or alter upstream license notices.

Agent Responsibilities
- Respect contracts: function signatures, types, and return values are part of the public API within each module.
- Document prompts: When asking for AI assistance, include brief context (section number, intended functionality) plus example input/output.
- Keep changes minimal and focused. Avoid unrelated refactors in feature PRs.

