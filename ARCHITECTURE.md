# Architecture

## Overview

CurrentDataRemovalFile distributes Data Removal Tracker through self-contained Windows batch launchers.

The current primary launcher is `versions/V3.0 DataRemovalTracker-SelfContained.bat`. V1 and V2 remain available as historical versions.

## Distribution model

The launcher contains an embedded Base64-encoded ZIP archive. During installation, the launcher decodes and validates the archive, extracts application files into a staging directory, and installs or repairs the local application.

The application payload is bundled inside the launcher. The repository is not required as an application download source during installation.

## Local installation

The documented default installation root is `%LOCALAPPDATA%\DataRemovalTracker\`.

| Component | Default location |
| --- | --- |
| Application | `app\` |
| Python environment | `.venv\` |
| Launcher log | `launcher.log` |

Application data is maintained separately from the repository. The launcher documents local backups under `%USERPROFILE%\Documents\DataRemovalTracker-Backups\`.

Exact data files and database behavior depend on the embedded application implementation.

## Runtime interface

The documented dashboard address is `http://127.0.0.1:8765`.

The loopback address limits the interface to the local machine's loopback network interface. It does not prove that every underlying application operation is offline. The application may use external websites, integrations, browser automation, and package repositories.

## Repository responsibilities

The GitHub repository stores launcher distributions, documentation, licensing information, issue and pull request templates, dependency update configuration, automated testing, and release packaging workflows.

Updating repository documentation does not automatically modify the application archive embedded in a launcher.

## Trust boundaries

Important trust boundaries include the downloaded launcher, embedded ZIP archive, Python package repositories, external websites and integrations, and local application data, logs, and backups.

Verify official release checksums when available. Do not publish passwords, API keys, tokens, private paths, or sensitive application data in issues or logs.

## Validation

The repository validation workflow checks the embedded archive, verifies required files, compiles Python source, installs dependencies, and runs included adapter self-tests. These checks do not fully reproduce every interactive Windows installation or launcher operation.

## Design principles

- Preserve the self-contained launcher distribution.
- Keep application data separate from repository files.
- Preserve existing functionality during maintenance.
- Validate embedded application contents before packaging.
- Avoid unnecessary dependencies.
- Keep documentation consistent with actual implementation.
- Treat local data and backups as potentially sensitive.
