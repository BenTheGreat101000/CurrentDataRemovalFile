# Support

This document explains how to request help with CurrentDataRemovalFile.

## Before requesting support

1. Read [README.md](README.md).
2. Follow the relevant steps in [TROUBLESHOOTING.md](TROUBLESHOOTING.md).
3. Confirm which launcher version you are using. Prefer `versions/V4.0 DataRemovalTracker-SelfContained.bat`.
4. Check [versions/README.md](versions/README.md) for launcher status.
5. Check existing GitHub issues for similar problems.
6. Run the launcher's available diagnostics when appropriate.
7. If you maintain a local clone, you can run offline repository checks with:

```powershell
.\scripts\Validate-Repository.ps1
```

That script validates documentation and structure only. It does not launch the application or modify any `.bat` file.

## Reporting a problem

Open an issue using the appropriate repository template. Include:

- Description of the problem
- Expected behavior
- Actual behavior
- Windows version
- Exact launcher filename (for example V4.0)
- Relevant error messages
- Steps to reproduce

## Protect private information

Before sharing logs, screenshots, or diagnostic output, remove:

- Passwords and API keys
- Authentication tokens and session cookies
- Personal information
- Private file paths that are not needed for diagnosis
- Private application data and database contents

Do not upload a complete application data directory or backup.

## Installation and dashboard problems

Use the launcher's install/repair and diagnostic options as appropriate. The documented local dashboard is `http://127.0.0.1:8765`. Review [TROUBLESHOOTING.md](TROUBLESHOOTING.md) for the next checks.

A failed dashboard connection does not by itself identify the cause. Check launcher output and application logs under `%LOCALAPPDATA%\DataRemovalTracker\`.

## Security problems

Do not post vulnerabilities in public issues. Follow [SECURITY.md](SECURITY.md) and use the repository's private vulnerability reporting route when available.

## Response expectations

Support is provided on a reasonable-effort basis. No response or resolution time is guaranteed.
