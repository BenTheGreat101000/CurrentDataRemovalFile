# CurrentDataRemovalFile

## Data Removal Tracker — Private Local Control Center

A self-contained Windows launcher and application distribution designed to help users remove and track data-removal activities through a locally hosted dashboard.

---

## Overview

CurrentDataRemovalFile provides a convenient way to install, launch, maintain, and access the Data Removal Tracker application through a single Windows batch file.

The launcher contains an embedded application archive, allowing the application source to be installed directly from the BAT file rather than downloaded from GitHub during installation.

The project is designed to simplify application management while keeping the launcher, installation process, and local application files organized.

## Features

### Application Management

- Launch the local application dashboard.
- Install or repair the application.
- Restore application files from the embedded archive.
- Preserve existing application data during supported repair operations.
- Maintain an isolated Python virtual environment.

### Local Dashboard

- Launch the application through a browser.
- Host the dashboard locally at `http://127.0.0.1:8765`.
- Access the application through its local interface.

### Maintenance and Diagnostics

- Run available adapter self-tests.
- Inspect launcher activity logs.
- Open the application directory.
- Open the local data directory.
- Create dated local data backups.

### V3 Launcher Improvements

- Animated startup indicator and redesigned console menu.
- System information and built-in diagnostics screens.
- Preserves the embedded application archive and local installation model.
- Retains V1 and V2 as historical downloads.

### Self-Contained Distribution

- Application archive embedded directly inside the BAT file.
- No GitHub download required during installation.
- Automatic extraction of the embedded application archive.
- Python dependency installation through the bundled requirements file.

---

## Requirements

| Component | Purpose |
| --- | --- |
| Windows | Operating environment |
| Python 3 | Runs the application |
| pip | Installs Python dependencies |
| Python venv | Isolates application dependencies |
| Playwright | Supports browser automation |
| Chromium | Browser automation engine |
| PowerShell | Installation and maintenance operations |

The launcher attempts to locate Python using the Windows `py -3` command first, then falls back to `python`.

A working internet connection may be required to install Python dependencies and the Playwright Chromium browser.

## Installation

1. Open the `versions/` directory.
2. Download `V3.0 DataRemovalTracker-SelfContained.bat`.
3. Save it somewhere accessible on your Windows computer.
4. Run the BAT file.
5. Select **INSTALL / REPAIR** from the menu.
6. Allow the installation process to complete.
7. Return to the menu and select **LAUNCH APPLICATION**.

The launcher installs the application under:

```text
%LOCALAPPDATA%\DataRemovalTracker\
```

The main application directory is:

```text
%LOCALAPPDATA%\DataRemovalTracker\app\
```

The Python virtual environment is maintained at:

```text
%LOCALAPPDATA%\DataRemovalTracker\.venv\
```

## Data and Backups

The launcher provides a dedicated option for creating dated backups of the application's local data.

Backups are stored in:

```text
%USERPROFILE%\Documents\DataRemovalTracker-Backups\
```

Each backup uses a timestamped folder name.

The repair process also attempts to preserve existing application data and create a backup of the previous application installation.

Users should maintain independent backups of important information.

## Privacy and Data Handling

CurrentDataRemovalFile is intended for adult users aged **18 years or older**.

The project is not intended to collect, solicit, or process children's personal information.

The launcher uses a local dashboard address and maintains local application files. However, the underlying application may interact with external websites, services, or integrations as part of its functionality.

Users should review the application's actual behavior, applicable provider privacy policies, and relevant data-handling practices before use.

The existence of a local dashboard does not establish that every application operation is entirely offline.

```text
CurrentDataRemovalFile/
│
├── versions/
│   ├── V1.0 DataRemovalTracker-SelfContained.bat
│   ├── v2.0 DataRemovalTracker-SelfContained.bat
│   └── V3.0 DataRemovalTracker-SelfContained.bat
│
├── LICENSE
├── LICENSE-SUMMARY.md
├── README.md
├── CHANGELOG.md
├── ARCHITECTURE.md
├── CONTRIBUTING.md
├── SECURITY.md
├── SUPPORT.md
│
├── .gitignore
├── .gitattributes
├── .markdownlint-cli2.jsonc
│
└── .github/
    ├── CODEOWNERS
    ├── FUNDING.yml
    ├── dependabot.yml
    ├── PULL_REQUEST_TEMPLATE.md
    │
    ├── ISSUE_TEMPLATE/
    │   ├── bug_report.yml
    │   ├── feature_request.yml
    │   ├── question.yml
    │   └── config.yml
    │
    └── workflows/
        ├── tests.yml
        ├── codeql.yml
        ├── release.yml
        ├── link-check.yml
        └── markdown-lint.yml
```

## Troubleshooting

### Python Not Found

Install Python 3 and ensure the Python launcher or executable is accessible through your system PATH.

### Dependency Installation Failed

Check your internet connection and verify that the Python environment can access the required package repositories.

### Chromium Installation Failed

Run INSTALL / REPAIR again after checking your internet connection. Browser automation may not function correctly until Chromium is installed.

### Application Will Not Launch

Run INSTALL / REPAIR, then try launching the application again.

### Self-Tests Fail

Inspect the displayed error messages and launcher log for additional information.

## Releases

When a versioned release is published, it will appear in the repository's GitHub Releases section.

A published release may include:

- The self-contained BAT launcher.
- A packaged copy of the launcher.
- A SHA-256 checksum.
- Automatically generated release notes.

## Security

Security issues should be reported responsibly.

See [SECURITY.md](SECURITY.md) for the vulnerability reporting policy.

## License

This project uses a custom license.

- **[LICENSE](LICENSE)** — the complete primary license and controlling terms.
- **[LICENSE-SUMMARY.md](LICENSE-SUMMARY.md)** — a simplified, secondary explanation for convenience.

The summary is incomplete and does not replace the full license. If there is any difference between the two documents, refer to the complete license.

By using, copying, modifying, or distributing this project, you are responsible for complying with the applicable license terms.

**Project:** CurrentDataRemovalFile  
**Author:** BenTheGreat101000  
**Platform:** Windows  
**Intended Audience:** Adults aged 18 and older
