# Launcher versions

This folder holds self-contained Windows launchers for Data Removal Tracker.

| File | Status |
| --- | --- |
| `V4.0 DataRemovalTracker-SelfContained.bat` | **Current** primary launcher |
| `V3.0 DataRemovalTracker-SelfContained.bat` | Historical |
| `v2.0 DataRemovalTracker-SelfContained.bat` | Historical |
| `V1.0 DataRemovalTracker-SelfContained.bat` | Historical |

## Rules

- Prefer **V4.0** for new installs.
- Do not edit, rename, or regenerate historical `.bat` files unless publishing an intentional new launcher build.
- Each launcher embeds a Base64-encoded ZIP of the application. Do not hand-edit `::B64:` payload lines.
- Official releases may publish SHA-256 checksums on the GitHub Releases page.

See the root [README.md](../README.md) for installation steps.
