# CurrentDataRemovalFile

[![Repository Validation](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/actions/workflows/tests.yml/badge.svg?branch=main)](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/actions/workflows/tests.yml)
[![Markdown Lint](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/actions/workflows/markdown-lint.yml/badge.svg?branch=main)](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/actions/workflows/markdown-lint.yml)
[![Documentation Links](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/actions/workflows/link-check.yml/badge.svg?branch=main)](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/actions/workflows/link-check.yml)
[![CodeQL](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/actions/workflows/codeql.yml/badge.svg?branch=main)](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/actions/workflows/codeql.yml)

## Data Removal Tracker - Private Local Control Center

CurrentDataRemovalFile distributes the Data Removal Tracker application through self-contained Windows batch launchers. The current primary distribution is **V4**.

The launcher contains an embedded application archive. Installation extracts the bundled application locally; the repository itself is not used as an application download source during normal installation.

## Current version

### V4.0 - Current primary launcher

`versions/V4.0 DataRemovalTracker-SelfContained.bat`

V1, V2, and V3 remain in the repository as historical launchers. They are not the recommended current version. See [versions/README.md](versions/README.md).

## What is included

- A self-contained Windows launcher with an embedded application archive
- Install, repair, launch, diagnostics, self-test, backup, and maintenance options in V4
- A local dashboard served at `http://127.0.0.1:8765`
- An isolated Python virtual environment
- Launcher and application logs
- Local backup support
- Repository documentation, issue templates, and automated validation workflows
- Release packaging with SHA-256 checksums

Feature descriptions refer to the V4 launcher and repository checks. They do not guarantee that every third-party service, integration, or application operation is offline.

## Installation

1. Open the [versions directory](versions/) **or** a published [Release](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/releases).
2. Download `V4.0 DataRemovalTracker-SelfContained.bat` (or the release BAT package).
3. Save it on your Windows computer.
4. Run the launcher.
5. Choose **Install / Repair**.
6. Wait for setup and dependency installation to finish.
7. Choose **Launch Dashboard**.

Use the launcher's own menu labels if they differ slightly from the wording above.

If something fails, see [TROUBLESHOOTING.md](TROUBLESHOOTING.md) before opening an issue.

## Requirements

| Requirement | Why it is needed |
| --- | --- |
| Windows | Supported launcher platform |
| Python 3.12 or 3.13 | Preferred application runtime in V4 |
| pip and Python `venv` | Dependency installation and environment isolation |
| Internet access during setup | May be needed for Python packages and browser components |
| Playwright / Chromium | Used by the bundled application's browser automation features |

V4 prefers a verified Python 3.12 installation, then Python 3.13. It validates the selected interpreter before creating the virtual environment. Exact requirements can change with the embedded application; review the bundled `requirements.txt` when auditing a particular launcher build.

## Default local locations

| Item | Default location |
| --- | --- |
| Application | `%LOCALAPPDATA%\DataRemovalTracker\app\` |
| Virtual environment | `%LOCALAPPDATA%\DataRemovalTracker\.venv\` |
| Application data | `%LOCALAPPDATA%\DataRemovalTracker\app\data\` |
| Launcher log | `%LOCALAPPDATA%\DataRemovalTracker\launcher.log` |
| Backups | `%USERPROFILE%\Documents\DataRemovalTracker-Backups\` |

The dashboard address is `http://127.0.0.1:8765`. A loopback address limits the dashboard listener to the local machine; it does not prove that all application operations avoid external services.

## Repository contents

The repository is intentionally organized around launcher distributions, documentation, and GitHub automation. The application source is bundled inside the V4 launcher's embedded archive rather than maintained as a separate top-level source directory.

```text
CurrentDataRemovalFile/
|-- .github/
|   |-- ISSUE_TEMPLATE/
|   |   |-- bug_report.yml
|   |   |-- config.yml
|   |   |-- feature_request.yml
|   |   `-- question.yml
|   |-- workflows/
|   |   |-- codeql.yml
|   |   |-- link-check.yml
|   |   |-- markdown-lint.yml
|   |   |-- release.yml
|   |   `-- tests.yml
|   |-- CODEOWNERS
|   |-- FUNDING.yml
|   |-- dependabot.yml
|   `-- PULL_REQUEST_TEMPLATE.md
|-- versions/
|   |-- README.md
|   |-- V1.0 DataRemovalTracker-SelfContained.bat
|   |-- v2.0 DataRemovalTracker-SelfContained.bat
|   |-- V3.0 DataRemovalTracker-SelfContained.bat
|   `-- V4.0 DataRemovalTracker-SelfContained.bat
|-- scripts/
|   |-- README.md
|   `-- Validate-Repository.ps1
|-- .editorconfig
|-- .gitattributes
|-- .gitignore
|-- .markdownlint-cli2.jsonc
|-- ARCHITECTURE.md
|-- CHANGELOG.md
|-- CITATION.cff
|-- CODE_OF_CONDUCT.md
|-- CONTRIBUTING.md
|-- FILE-INDEX.md
|-- LICENSE
|-- LICENSE-SUMMARY.md
|-- README.md
|-- RELEASING.md
|-- ROADMAP.md
|-- SECURITY.md
|-- SUPPORT.md
`-- TROUBLESHOOTING.md
```

For a description of every tracked project file, see [FILE-INDEX.md](FILE-INDEX.md).

## Automated checks

GitHub Actions currently checks:

- Required repository files and V4 documentation metadata
- The embedded ZIP archive and required application files
- Python source syntax
- Dependency installation and bundled adapter self-tests
- Markdown formatting and documentation links
- GitHub Actions security analysis through CodeQL

A passing workflow means the checks in that workflow passed. It does not replace interactive testing on a real Windows computer.

Local offline checks (no package install):

```powershell
.\scripts\Validate-Repository.ps1
```

## Releases

Official packages are published through the [GitHub Releases page](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/releases). The release workflow validates the V4 launcher, packages it, and generates SHA-256 checksums.

Read [RELEASING.md](RELEASING.md) before creating a release. Never create a release tag merely to test the workflow.

## Documentation

| Document | Purpose |
| --- | --- |
| [Architecture](ARCHITECTURE.md) | Distribution model, runtime boundaries, and design |
| [File index](FILE-INDEX.md) | Inventory of repository files and their roles |
| [Troubleshooting](TROUBLESHOOTING.md) | Common installation and runtime checks |
| [Changelog](CHANGELOG.md) | Recorded changes by version |
| [Roadmap](ROADMAP.md) | Planned work, clearly separated from shipped features |
| [Contributing](CONTRIBUTING.md) | Contribution and validation guidance |
| [Security](SECURITY.md) | Security policy and vulnerability reporting |
| [Support](SUPPORT.md) | Help and issue-reporting guidance |
| [Releasing](RELEASING.md) | Release workflow |
| [Code of Conduct](CODE_OF_CONDUCT.md) | Community standards |
| [Citation](CITATION.cff) | Citation metadata |
| [License](LICENSE) | Full license terms |
| [License summary](LICENSE-SUMMARY.md) | Plain-language overview of the license |

## Privacy and intended use

The project is intended for adults aged 18 and older. The application may process locally stored information and interact with external services. Review the application's behavior and relevant provider policies before use. Treat databases, logs, screenshots, and backups as potentially sensitive.

## License

This project uses a custom license. [LICENSE](LICENSE) contains the full terms; [LICENSE-SUMMARY.md](LICENSE-SUMMARY.md) is an informational summary. The full license controls if the documents differ.

**Repository:** `BenTheGreat101000/CurrentDataRemovalFile`  
**Platform:** Windows  
**Current launcher:** V4.0  
**Intended audience:** Adults aged 18 and older
