# ADR-0001: Project Rules and Practices

Status: Accepted
Date: 2025-09-10

## Context
We maintain a monorepo integrating 3DFin (GPL) and dendromatics and will extend it with PlotSafe features.

## Decision
- Follow the rules set in AGENTS.md and CONTRIBUTING.md:
  - PEP8, line length 88 for new code, bilingual comments, docstrings everywhere.
  - Parameters via config.yaml and CLI flags; avoid hardcoding.
  - Logging with Python logging and --verbose.
  - Unit tests via pytest for every new function/class; smoke tests for pipeline changes.
  - Branching with feature/* and fix/*; required commit message format.
  - Windows‑compatible commands for environment and scripts.
- Licensing:
  - Preserve upstream GPL notices on existing and derivative files.
  - Do not add proprietary license headers. New modules align with repository licensing; upstream notices must remain intact.

## Consequences
- Clear expectations for contributors and automations.
- Compatibility with upstream while enabling PlotSafe‑specific extensions.
