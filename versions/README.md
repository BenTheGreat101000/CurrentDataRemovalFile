# Launcher versions

This folder holds self-contained Windows launchers for Data Removal Tracker.

| File | Status | Notes |
| --- | --- | --- |
| `V4.0 DataRemovalTracker-SelfContained.bat` | **Current** | Primary launcher for new installs |
| `V3.0 DataRemovalTracker-SelfContained.bat` | Historical | Retained for reference |
| `v2.0 DataRemovalTracker-SelfContained.bat` | Historical | Retained for reference |
| `V1.0 DataRemovalTracker-SelfContained.bat` | Historical | Retained for reference |

## Rules

- Prefer **THE NEWEST VERSION** for new installs and support discussions.
- Do not edit, rename, or regenerate historical `.bat` files unless publishing an intentional new launcher build.
- Each launcher embeds a Base64-encoded ZIP of the application.
- Do not hand-edit `::B64:` payload lines.
- Changing the embedded application requires a full launcher rebuild and validation (CI + Windows smoke test).
- Official releases may publish SHA-256 checksums on the [Releases](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/releases) page.

## Installation pointer

1. Download the V4 launcher from this folder or from a published Release.
2. Run it on Windows.
3. Use **Install / Repair**, then **Launch Dashboard**.

See the root [README.md](../README.md) and [TROUBLESHOOTING.md](../TROUBLESHOOTING.md) for full steps and recovery guidance.
