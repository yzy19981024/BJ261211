# BJ261211 Git Repository Setup

The project archive already contains a valid, independent local Git repository:

- Branch: `main`
- Initial commit: `Initial BJ261211 source baseline`
- Working tree: clean at package creation
- Remote: not configured yet

The old repository `quote-lookup-desktop` is not connected or modified.

## Connect a new GitHub repository

1. Create a new **private** empty GitHub repository named `BJ261211`.
2. Do not initialize it with a README, license, or `.gitignore`; those files are already in this project.
3. Open Terminal in the extracted `BJ261211` folder and run:

```bash
git status --short
git remote add origin <NEW_PRIVATE_REPOSITORY_URL>
git push -u origin main
```

The first command should show no changes. Replace the placeholder with the URL of the new private repository. Do not use the old repository URL.

## Ongoing changes

- Review `git diff` before every commit.
- Stage only files related to the requested feature; do not use `git add .` by default.
- Do not commit databases, backups, uploads, credentials, `.env`, `.venv`, or customer data.
- Keep the old repository separate and unchanged.
