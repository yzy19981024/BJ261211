# BJ261211 Git Repository Setup

The project archive already contains a valid, independent local Git repository:

- Branch: `main`
- Initial commit: `Initial BJ261211 source baseline`
- Working tree: clean at package creation
- Remote: `origin` configured for `BJ261211`; `main` has been pushed; repository privacy must be confirmed

The old repository `quote-lookup-desktop` is not connected or modified.

## Remote status

The repository is already connected to `origin`. Do not run `git remote add origin` again. Verify the current URL with `git remote -v`; do not use the old repository URL. If the remote must be changed, obtain explicit authorization first.

Before further pushes, confirm that the GitHub repository is private and that the local commit identity is correct.

## Ongoing changes

- Review `git diff` before every commit.
- Stage only files related to the requested feature; do not use `git add .` by default.
- Do not commit databases, backups, uploads, credentials, `.env`, `.venv`, or customer data.
- Keep the old repository separate and unchanged.
