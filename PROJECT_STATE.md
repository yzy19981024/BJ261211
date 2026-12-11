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
- Local Git repository on `main`; `origin` is configured and `main` has been pushed; no release tag yet.

## Recent changes (2026-12-11)
- Multi-code exact query and single-keyword fuzzy query are enabled; fuzzy searches only product code/name, keeps the latest matching record per code, and returns at most 10 codes.
- Desktop shell now enables JS clipboard access and handles Qt WebEngine downloads with a save dialog; Excel export uses a direct download URL instead of a blob.
- Query results are multiple cards; all share copy-field settings and each card shows a copy preview.
- Display name changed to `一方报价管理系统`; internal package name and user data directory remain unchanged.
- Database list now pages 20 rows with first/prev/next/last icon controls; Excel source management and backup/restore open in secondary modals; backups can be deleted.
- Added local UI settings (menu/page background color, media, opacity, max 3 mixed media per area, manual active selection) stored in `ui_settings.json` + `uploads/ui/`; no DB schema change.
- Default query mode is now fuzzy (label marked as default); header is sticky, with a gradient transition into the page background, left-aligned header content, a back-to-top button, and opacity that works for both color and media.
- Market price 0 no longer infers purchase price or recommended price (including the legacy backfill condition); unparseable purchase text is preserved.
- Copy text uses `参数名:参数值` fields on a single line separated by two spaces; copy fields can be reordered with up/down buttons.
- Added an in-memory quote sheet: query-result `+`/quantity/`-` controls, editable sheet with copy-field columns plus quantity, actual unit price and total, and xlsx download.
- Added two pricing-rule tests (market price 0, unparseable purchase price).
- macOS `.command` launchers are now executable in Git; `.gitignore` covers `*.db-wal`, `*.db-shm`, and `.env`.
- Windows CI fix: `requirements*.txt` comments are ASCII-only to avoid pip cp1252 decode failures; dependency versions are unchanged.
- Windows batch entrypoints now set `chcp 65001`, `PYTHONUTF8=1`, and `PYTHONIOENCODING=utf-8` to avoid cp1252 output errors.
- macOS build now ad-hoc signs the full app bundle and verifies it; `--collect-all PySide6` was removed to avoid the nested Assistant.app signing loop. Local `codesign --verify --deep --strict` passed; DMG creation cannot be tested under the local sandbox and must run in CI/normal macOS.
- macOS DMG creation now retries `hdiutil: Resource busy` up to 5 times with HFS+ and a CI-unique volume name.
- Verification: 7/7 unit tests passed; `pip check` passed; exact/fuzzy query checks against a temporary database passed; settings JSON/media API tested with a temporary data directory; 20-row pagination and backup deletion tested against a temporary database; quote-sheet xlsx export workbook verified against a temporary server; Python/JavaScript syntax passed; macOS app built, signed, and started in a temp-HOME smoke test. The latest UI/quote-sheet changes still need a package rebuild and interactive verification (clipboard/download/background media/quote sheet).

## Verified environment (2026-12-11)
- Python 3.12.12, project `.venv`, runtime requirements installed.
- fastapi 0.167.0; starlette 1.10.0; pydantic 2.14.4; uvicorn 0.56.0; openpyxl 3.1.5; python-multipart 0.0.34; jinja2 3.1.6.
- `pip check` passed; 7/7 pricing/Excel unit tests passed; `app.main` import passed.
- Desktop build dependencies (PySide6/PyInstaller) are not installed in this `.venv`; install `requirements-desktop.txt` or run `check_environment.command` before a local Mac build.
- 2026-12-11: macOS Intel (x86_64) packaged app launched successfully (user-confirmed). Environment/build configuration is now locked; do not re-read or modify non-business environment/build files unless a problem, dependency change, or release requires it.

## Important limitations
- The previous package's Git metadata was incomplete; it has been replaced by a newly initialized repository and a real initial commit.
- New DMG/EXE installers have not been built or tested on target devices.
- Seven pricing/Excel unit tests passed on 2026-12-11 under Python 3.12.12 `.venv`; they are not a full end-to-end acceptance suite.
- The original V1.1 development standard and V1.0 acceptance catalog remain the authoritative project requirements; not every acceptance case has been executed.
- The environment repair script is opt-in. Normal feature updates and daily startup do not reinstall dependencies.

## Iteration policy
- Freeze the accepted baseline. Change only files required by the requested feature.
- Do not run environment/dependency checks for ordinary feature changes. Run `check_environment.command` / `.bat` only on first setup, environment errors, dependency changes, or desktop build preparation.
- Run only tests directly affected by a code change. Expand testing only for shared interfaces, database schema, lifecycle, platform packaging, or release.
- Do not use `git add .` as a default in later work; stage only explicitly reviewed files.
- Update this file and `AI_HANDOFF.md` after meaningful project changes.
- Track open issues in `docs/ISSUES.md` with file/line references; update statuses there instead of re-reading unrelated code.
- After a successful run, record the verified environment/dependency versions, test command, and result here and in `AI_HANDOFF.md`; do not repeat environment checks unless the environment changes, dependencies change, or a release is prepared.
