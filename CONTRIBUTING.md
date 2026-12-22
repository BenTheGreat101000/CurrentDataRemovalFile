# Contributing

Contributions should improve correctness, reliability, security, accessibility, documentation, or maintainability without unnecessarily removing existing functionality.

## Before contributing

1. Read [README.md](README.md).
2. Review [ARCHITECTURE.md](ARCHITECTURE.md) and [FILE-INDEX.md](FILE-INDEX.md).
3. Follow [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).
4. Read [SECURITY.md](SECURITY.md) before reporting vulnerabilities.
5. Check existing issues and pull requests.
6. Review [versions/README.md](versions/README.md) for launcher handling rules.

## Contribution areas

- Bug fixes and reliability improvements.
- Documentation and accessibility improvements.
- Testing and diagnostics.
- Dependency and workflow maintenance.
- Launcher improvements that are intentionally versioned and validated.
- Application features that preserve compatibility (requires regenerating the embedded launcher payload).

## Important rules

- Preserve existing functionality unless a change explicitly requires otherwise.
- Do not silently change application data locations.
- Do not add unnecessary dependencies.
- Do not commit credentials, tokens, passwords, personal information, or private application data.
- **Never hand-edit** `versions/*.bat` files or their embedded `::B64:` payload lines.
- Historical V1, V2, and V3 launchers must remain byte-for-byte intact unless a change explicitly targets a new intentional launcher version.
- When changing the bundled application, regenerate and validate the complete launcher; do not patch the archive inside an existing BAT.
- Keep repository documentation and [FILE-INDEX.md](FILE-INDEX.md) synchronized.
- Clearly document new requirements and compatibility changes.
- Keep pull requests focused.

## Validation

GitHub Actions validates required files, the embedded application archive, Python syntax, dependency installation, adapter self-tests, Markdown, documentation links, and GitHub Actions code security.

Local offline checks (no package install):

```powershell
.\scripts\Validate-Repository.ps1
```

Automated checks do not replace interactive testing of the launcher on a supported Windows system.

## Pull requests

Explain what changed, why it is necessary, which files were affected, how it was tested, and whether existing behavior changed. Complete the pull request checklist and remove sensitive information from logs or screenshots before attaching them.

Confirm that no existing `.bat` launcher was modified unless the PR intentionally publishes a new launcher version.

## Bug reports and feature requests

Use the repository issue templates. Include reproducible steps and relevant error messages, but never include passwords, tokens, or private application data.
