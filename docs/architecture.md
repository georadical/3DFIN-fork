# Architecture Overview

This monorepo integrates 3DFin (GUI/CLI app) and dendromatics (algorithm core) and hosts new PlotSafe features.

## High-level Pipeline
- Preprocess: voxelization, ground/DTM (CSF), normalization.
- Stripe segmentation: verticality clustering.
- Tree individualization: assign points to stems.
- Axis & sections: axis cloud, circle fits, section metrics (including DBH).
- Outputs: LAS layers, XLSX/CSV tables, config snapshot.
- PlotSafe extensions: straightness, tilt, knots/bumps, forks/branches.

## Repositories
- `3DFin-main/`: App, GUI, processing orchestration and exports.
- `dendromatics-main/`: Algorithms: stripe, individualization, sections.
- `CSF-3DFin-master/`: Ground filtering C++ module (consumed as wheel).
- `point_geometric_features-main/`: PGEoF features C++ module (consumed as wheel).

## Extension Points (Python)
- After `generate_axis_cloud` and `compute_sections`: compute straightness/tilt and residual‑based defects.
- Export layer: append new columns to tables; optionally tag LAS per‑point with section residuals.
- Configuration: add YAML overlay for new parameters, keeping INI compatibility.

## Configuration Strategy
- Accept both `3DFinconfig.ini` and a new `config.yaml`. CLI flags override both.
- Keep all tunables in config; avoid hardcoding thresholds.

## Testing Strategy
- Unit tests for new functions/classes (pytest).
- Smoke test pipeline over a small sample TLS file.

## Licensing Notes
- Preserve upstream GPL notices. Proprietary headers only on new, non‑derivative modules created for PlotSafe.

