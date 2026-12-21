# CurrentDataRemovalFile

[![Repository Validation](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/actions/workflows/tests.yml/badge.svg?branch=main)](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/actions/workflows/tests.yml)
[![Markdown Lint](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/actions/workflows/markdown-lint.yml/badge.svg?branch=main)](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/actions/workflows/markdown-lint.yml)
[![Documentation Links](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/actions/workflows/link-check.yml/badge.svg?branch=main)](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/actions/workflows/link-check.yml)
[![CodeQL](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/actions/workflows/codeql.yml/badge.svg?branch=main)](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/actions/workflows/codeql.yml)

## Data Removal Tracker â€” Private Local Control Center

CurrentDataRemovalFile is a self-contained Windows launcher and application distribution for the Data Removal Tracker application.

The launcher contains an embedded application archive. Installation extracts the bundled application locally rather than downloading its application files from this GitHub repository.

## Current version

### V4.0 - Current primary launcher

`versions/V4.0 DataRemovalTracker-SelfContained.bat`

V1, V2, and V3 are retained as historical versions.

## Features

### V4 UX improvements
- Responsive dashboard styling with a consistent visual system.
- Light and dark appearance support based on system preference.
- Clearer keyboard focus, button states, and reduced-motion support.
- Automatic local server startup, readiness checks, and browser opening.
- Python 3.12/3.13 selection with validation and dependency caching.
- Persistent server logs and safer diagnostics.
- A confirmed local server stop option that verifies the target process first.

### Application management
- Install and repair the application.
- Launch the local dashboard.
- Maintain an isolated Python virtual environment.
- Restore application files from the embedded archive.

### Diagnostics and maintenance
- Run available application self-tests.
- Inspect launcher logs.
- View system information.
- Check application files and local health.
- Open application and data directories.
- Create dated local data backups.

### Distribution
- Self-contained embedded application archive.
- No GitHub application download required during installation.
- SHA-256 checksums generated for packaged releases.
- Historical launcher versions retained in the repository.

## Installation

1. Open the [versions directory](versions/).
2. Download `V4.0 DataRemovalTracker-SelfContained.bat`.
3. Save the file on your Windows computer.
4. Run the launcher.
5. Select **INSTALL / REPAIR**.
6. Allow setup to complete.
7. Select **LAUNCH APPLICATION**.

The documented default directories are:

| Component | Location |
| --- | --- |
| Application | `%LOCALAPPDATA%\DataRemovalTracker\app\` |
| Virtual environment | `%LOCALAPPDATA%\DataRemovalTracker\.venv\` |
| Application data | `%LOCALAPPDATA%\DataRemovalTracker\app\data\` |
| Launcher log | `%LOCALAPPDATA%\DataRemovalTracker\launcher.log` |
| Backups | `%USERPROFILE%\Documents\DataRemovalTracker-Backups\` |

## Requirements

| Component | Purpose |
| --- | --- |
| Windows | Operating system |
| Python 3 | Application runtime |
| pip | Dependency installation |
| Python venv | Isolated environment |
| Playwright | Browser automation |
| Chromium | Browser automation engine |
| PowerShell | Launcher maintenance and setup |

V4 prefers a verified Python 3.12 installation, then Python 3.13. It checks the selected interpreter before creating the virtual environment.

An internet connection may be needed to install Python dependencies and Chromium.

## Dashboard

The documented local dashboard address is `http://127.0.0.1:8765`.

The application uses a loopback address for its local interface. This does not establish that every application operation is offline or that every integration avoids external services.

## Repository structure

```text
CurrentDataRemovalFile/
|-- versions/
|   |-- V1.0 DataRemovalTracker-SelfContained.bat
|   |-- v2.0 DataRemovalTracker-SelfContained.bat
|   |-- V3.0 DataRemovalTracker-SelfContained.bat
|   `-- V4.0 DataRemovalTracker-SelfContained.bat
|-- .github/
|   |-- ISSUE_TEMPLATE/
|   `-- workflows/
|-- README.md
|-- CHANGELOG.md
|-- ARCHITECTURE.md
|-- CONTRIBUTING.md
|-- SECURITY.md
|-- SUPPORT.md
|-- CODE_OF_CONDUCT.md
|-- ROADMAP.md
|-- RELEASING.md
|-- CITATION.cff
|-- LICENSE
`-- LICENSE-SUMMARY.md
```

## Automated validation

GitHub Actions provides automated checks for:

- Embedded application archive integrity and required files.
- Python source syntax, dependency installation, and included adapter self-tests.
- Markdown formatting and documentation links.
- GitHub Actions security analysis through CodeQL.

Passing automated checks does not replace interactive testing on a real Windows installation.

## Releases

Official published releases are available from the [GitHub Releases page](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/releases).

Release packages include the self-contained launcher and SHA-256 checksums. See [RELEASING.md](RELEASING.md) for release procedures.

## Documentation

| Document | Description |
| --- | --- |
| [Architecture](ARCHITECTURE.md) | Project structure and design |
| [Changelog](CHANGELOG.md) | Version history |
| [Contributing](CONTRIBUTING.md) | Contribution instructions |
| [Security](SECURITY.md) | Security policy |
| [Support](SUPPORT.md) | Troubleshooting and assistance |
| [Code of Conduct](CODE_OF_CONDUCT.md) | Community standards |
| [Roadmap](ROADMAP.md) | Development priorities |
| [Releasing](RELEASING.md) | Release procedure |
| [Citation](CITATION.cff) | Software citation metadata |
| [License](LICENSE) | Full license |
| [License Summary](LICENSE-SUMMARY.md) | Simplified license explanation |

## Privacy

The project is intended for adults aged 18 years and older.

The application may handle locally stored information and interact with external services. Review the actual application behavior and applicable provider policies before use. Protect local data, backups, and logs.

## License

This project uses a custom license.

- [LICENSE](LICENSE) contains the complete primary license.
- [LICENSE-SUMMARY.md](LICENSE-SUMMARY.md) provides a simplified explanation.

The full license controls if the documents differ.

**Project:** CurrentDataRemovalFile  
**Author:** BenTheGreat101000  
**Platform:** Windows  
**Intended audience:** Adults aged 18 and older
