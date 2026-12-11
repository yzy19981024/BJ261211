# BJ261211 Project State

Updated: 2026-12-11

## Project identity
- Project folder and repository: `BJ261211`
- Initial version: `1.0.0` (new independent source baseline; not a claim of production release)
- Source basis: prior generated source package plus the archived V3.0.2 no-customer-data source used for cross-checking.
- User data directory remains compatible with the existing application: macOS `~/Library/Application Support/QuoteLookup`; Windows `%LOCALAPPDATA%\QuoteLookup`.
- No live database, customer quote records, backups, credentials, or upload files are included.

## Included
- FastAPI + SQLite application and browser UI.
- Existing quote calculation and Excel import/export modules.
- Query/history, source batches, database management, backup/restore, single and bulk record deletion.
- Browser launchers and PySide6 desktop entry point.
- Environment check/repair scripts and platform build scripts.
- Product rules, development rules, handoff notes, and pricing/Excel unit tests.
- New local Git repository with initial commit on `main`; no remote is configured.

## Important limitations
- The previous package's Git metadata was incomplete; it has been replaced by a newly initialized repository and a real initial commit.
- New DMG/EXE installers have not been built or tested on target devices.
- Existing 5 pricing/Excel unit tests are not a full end-to-end acceptance suite.
- The original V1.1 development standard and V1.0 acceptance catalog remain the authoritative project requirements; not every acceptance case has been executed.
- The environment repair script is opt-in. Normal feature updates and daily startup do not reinstall dependencies.

## Iteration policy
- Freeze the accepted baseline. Change only files required by the requested feature.
- Do not run environment/dependency checks for ordinary feature changes. Run `check_environment.command` / `.bat` only on first setup, environment errors, dependency changes, or desktop build preparation.
- Run only tests directly affected by a code change. Expand testing only for shared interfaces, database schema, lifecycle, platform packaging, or release.
- Do not use `git add .` as a default in later work; stage only explicitly reviewed files.
- Update this file and `AI_HANDOFF.md` after meaningful project changes.
