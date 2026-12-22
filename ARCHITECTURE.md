# Architecture

## Overview

CurrentDataRemovalFile distributes the Data Removal Tracker application through self-contained Windows batch launchers. V4 is the current primary distribution; V1, V2, and V3 are retained as historical launchers. The current primary launcher file is `versions/V4.0 DataRemovalTracker-SelfContained.bat`.

## Repository layout

The repository is organized into four main areas:

1. `versions/` - launcher distributions, each containing its embedded application archive, plus `versions/README.md`.
2. `scripts/` - repository maintenance helpers (for example offline validation). These scripts do not replace the launcher.
3. `.github/` - issue templates, contribution templates, Dependabot, and automated workflows.
4. Root documentation and policy files - installation guidance, architecture, security, release instructions, and project metadata.

See [FILE-INDEX.md](FILE-INDEX.md) for the complete file-by-file inventory.

The application source is bundled inside the V4 launcher archive. It is not currently maintained as a separate top-level source directory.

## Distribution model

The launcher contains an embedded Base64-encoded ZIP archive. During installation, the launcher decodes and validates the archive, extracts application files into a staging directory, and installs or repairs the local application.

The repository is not required as an application download source during normal installation. Updating repository documentation does not change the embedded application archive.

Changing the embedded application requires regenerating a complete launcher and validating it. Hand-editing `::B64:` lines is not supported.

## Local installation

The documented default installation root is `%LOCALAPPDATA%\DataRemovalTracker\`.

| Component | Default location |
| --- | --- |
| Application | `app\` |
| Python environment | `.venv\` |
| Application data | `app\data\` |
| Launcher log | `launcher.log` |

Application data is maintained separately from the repository. The launcher documents local backups under `%USERPROFILE%\Documents\DataRemovalTracker-Backups\`. Exact data files and database behavior depend on the embedded application implementation.

## Runtime interface

The documented dashboard address is `http://127.0.0.1:8765`.

The loopback address limits the dashboard listener to the local machine's loopback network interface. It does not prove that every underlying application operation is offline. The application may use external websites, integrations, browser automation, and package repositories.

## Trust boundaries

| Boundary | Notes |
| --- | --- |
| Downloaded launcher | Prefer official repository or Releases; verify checksums when published |
| Embedded ZIP archive | Validated by CI extract + required-file checks |
| Python package indexes | Used during setup for dependencies |
| External websites / integrations | Used by the application; not controlled by this repository |
| Local data, logs, backups | Treat as sensitive; never commit them |

A checksum detects whether a file matches a published digest. It does not independently prove that the original file is trustworthy or vulnerability-free.

## Validation layers

| Layer | What it covers |
| --- | --- |
| `scripts/Validate-Repository.ps1` | Offline structure, docs metadata, encoding, BAT inventory |
| Repository Validation workflow | Required files, embedded ZIP, Python compile, deps, adapter self-tests |
| Markdown lint / link check | Documentation quality |
| CodeQL (Actions) | Workflow security analysis |
| Release workflow | Package V4 launcher + SHA-256 sums |
| Manual Windows testing | Interactive install, launch, and dashboard behavior |

Automated checks do not fully reproduce every interactive Windows installation or launcher operation.

## V4 runtime behavior

V4 adds a responsive style layer to HTML/Jinja dashboard templates inside the embedded application package. The style layer provides shared layout, typography, controls, focus states, responsive tables, restrained transitions, dark-mode support, and reduced-motion handling.

The launcher validates the local Python environment, prefers Python 3.12 and then 3.13, caches dependency installation by the requirements-file hash, starts the local server with persistent output and error logs, waits for the health endpoint, and opens the browser when the server is ready.

## Design principles

- Preserve the self-contained launcher distribution.
- Keep application data separate from repository files.
- Preserve existing functionality during maintenance.
- Validate embedded application contents before packaging.
- Avoid unnecessary dependencies.
- Keep documentation consistent with verified implementation.
- Treat local data and backups as potentially sensitive.
- Never describe an automated check as a complete substitute for Windows runtime testing.
- Never modify historical or current `.bat` launcher files unless intentionally publishing a new launcher version.
