# Contributing

Contributions should improve correctness, reliability, security, accessibility, documentation, or maintainability without unnecessarily removing existing functionality.

## Before contributing

1. Read [README.md](README.md).
2. Review [ARCHITECTURE.md](ARCHITECTURE.md) and [FILE-INDEX.md](FILE-INDEX.md).
3. Follow [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).
4. Read [SECURITY.md](SECURITY.md) before reporting vulnerabilities.
5. Check existing issues and pull requests.

## Contribution areas

- Bug fixes and reliability improvements.
- Documentation and accessibility improvements.
- Testing and diagnostics.
- Dependency and workflow maintenance.
- Launcher improvements.
- Application features that preserve compatibility.

## Important rules

- Preserve existing functionality unless a change explicitly requires otherwise.
- Do not silently change application data locations.
- Do not add unnecessary dependencies.
- Do not commit credentials, tokens, passwords, personal information, or private application data.
- Do not manually edit embedded Base64 archive lines; regenerate and validate the complete launcher when changing its bundled application.
- Keep historical launcher files intact unless a change explicitly targets them.
- Keep repository documentation and its file inventory synchronized.
- Clearly document new requirements and compatibility changes.
- Keep pull requests focused.

## Validation

GitHub Actions validates required files, the embedded application archive, Python syntax, dependency installation, adapter self-tests, Markdown, documentation links, and GitHub Actions code security.

Automated checks do not replace interactive testing of the launcher on a supported Windows system.

## Pull requests

Explain what changed, why it is necessary, which files were affected, how it was tested, and whether existing behavior changed. Complete the pull request checklist and remove sensitive information from logs or screenshots before attaching them.

## Bug reports and feature requests

Use the repository issue templates. Include reproducible steps and relevant error messages, but never include passwords, tokens, or private application data.
