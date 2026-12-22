# Repository scripts

Helpers in this folder support the **GitHub repository**, not the installed application.

| Script | Purpose |
| --- | --- |
| `Validate-Repository.ps1` | Offline checks for required files, documentation metadata, encoding, and launcher inventory |

## Validate-Repository.ps1

```powershell
.\scripts\Validate-Repository.ps1
```

### What it does

- Confirms required documentation and workflow files exist and are non-empty
- Checks V4 references in README, CHANGELOG, ARCHITECTURE, and CITATION
- Scans Markdown for common mojibake sequences
- Lists SHA-256 prefixes for `versions/*.bat` files
- Confirms the V4 launcher contains embedded `::B64:` markers

### What it does not do

- Does not execute any `.bat` launcher
- Does not install or start the application
- Does not modify files
- Does not replace GitHub Actions CI

For full embedded-application validation (extract ZIP, install dependencies, run self-tests), use the Repository Validation workflow on GitHub.
