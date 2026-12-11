# BJ261211 — Project Instructions

## 1. Project Identity

This is the independent BJ261211 local quotation lookup application.

The old repository `quote-lookup-desktop` is separate.
Never modify or reconnect it unless the user explicitly authorizes it.

Before development, read:
1. `AI_HANDOFF.md`
2. `PROJECT_STATE.md`
3. `README.md`
4. `docs/PRODUCT_RULES.md`
5. `docs/DEVELOPMENT.md`

## 2. User Development Preferences

- Continue from the existing successful project baseline.
- Do not rebuild the environment or reinstall dependencies during ordinary feature development.
- Do not repeat Python, dependency or version checks unless an environment problem occurs, dependencies change, or packaging/release work requires it.
- Modify only the code relevant to the requested feature.
- Avoid unnecessary refactoring and unrelated file changes.
- Do not run the full test suite for every ordinary change. Run only directly relevant tests.
- Do not automatically create a virtual database for routine tests.
- Never delete, clear, overwrite or migrate user data without clearly identifying the target and obtaining explicit authorization.
- Do not change the database structure without an explicit requirement.
- Do not introduce unnecessary dependencies or upgrade existing dependencies without authorization.

## 3. Code Modification Rules

Before editing:
1. Inspect `git status` and the current branch.
2. Read the relevant source files and their callers.
3. Identify the smallest set of files that need modification.
4. Explain the planned changes and possible side effects.

During editing:
- Preserve existing functionality and business rules.
- Keep code concise, readable and modular.
- Add detailed Chinese comments to important business logic, database operations, path handling and platform-specific behavior.
- Do not modify unrelated files.

After editing:
1. Review the exact Git diff.
2. Run only relevant tests.
3. Report what was actually tested and what remains untested.
4. Update `PROJECT_STATE.md` and `AI_HANDOFF.md` after meaningful changes.
5. Update `docs/PRODUCT_RULES.md` when business rules change.

## 4. Environment Baseline

Use the versions recorded in `AI_HANDOFF.md` and `docs/DEVELOPMENT.md`.

Do not reinstall or upgrade dependencies as a routine precaution.

Environment check scripts:
- `check_environment.command`
- `check_environment.bat`
- `tools/check_environment.py`

Normal application startup must not trigger environment repair or dependency installation.

## 5. Business Rules

`docs/PRODUCT_RULES.md` is the business-rule authority.

Do not change quotation formulas, discount conversion, matching priority, Excel field mapping, historical quotation behavior, batch semantics or export scope without an explicit user request.

Preserve compatibility with the existing database and user data directories.

## 6. Git Rules

- Keep this repository independent from `quote-lookup-desktop`.
- Never run `git init` again.
- Never use `git add .` as the default staging operation.
- Stage only explicitly reviewed files.
- Never commit, push, reset, rebase or discard changes without explicit user authorization.
- Never delete unknown or untracked user files.
- Keep changes small and focused.

## 7. Communication

- Communicate with the user in Chinese.
- The user prefers short, efficient iterations.
- Give one concise operation group at a time and wait for the complete output before continuing.
- Do not claim a test, build, commit, push or device acceptance succeeded unless it was actually performed and verified.
- Clearly distinguish verified facts from assumptions and untested items.

## 8. First Handoff Review

On first opening this project:
- Read the project documents listed above.
- Inspect the current Git branch, latest commit and working tree.
- Summarize the architecture and existing functionality.
- Identify confirmed environment versions and test results.
- Distinguish completed, unverified and untested items.
- Propose the next steps.

Do not immediately modify source code, databases, startup scripts or build configuration.
Do not reinstall dependencies, run a full environment check, run all tests or build all platforms during the initial review.
Stop after the read-only review and wait for the user's next instruction.
