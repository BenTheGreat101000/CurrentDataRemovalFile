# Changelog

All notable project changes are recorded here. Repository documentation changes are distinguished from changes to the application embedded in a launcher.

## [Unreleased]

### Added
- `versions/README.md` launcher index and handling rules (does not modify any `.bat` file).
- `scripts/Validate-Repository.ps1` offline local validation helper.
- `scripts/README.md` explaining repository-side scripts.
- `.editorconfig` for consistent line endings across editors.
- Supported-versions table in SECURITY.md.
- Stronger issue templates (launcher dropdown, topic/area fields).
- Issue chooser links to troubleshooting and support docs.

### Fixed
- Documentation encoding (mojibake dashes) in architecture and related Markdown.
- README local path table escaping.
- FILE-INDEX and CI required-file lists aligned with actual repository contents.
- LICENSE-SUMMARY punctuation and control-language clarity.

### Changed
- Expanded link-check coverage for FILE-INDEX, TROUBLESHOOTING, versions README, and scripts README.
- Clarified BAT preservation rules across architecture, contributing, PR template, and file index.
- Expanded TROUBLESHOOTING with antivirus guidance and maintainer validation notes.
- Strengthened local validation script (workflow files, encoding scan, BAT inventory, B64 markers).
- Architecture documentation now describes validation layers and trust boundaries in table form.
- CITATION.cff includes release date, license reference, and keywords.
- GitHub Actions dependencies updated via Dependabot PR #6: `actions/checkout@v7`, `actions/setup-python@v7`, `actions/upload-artifact@v7` (CI green on the PR before merge).
- Release packaging now runs with read-only repository permissions; only the tagged-release publication job receives `contents: write`.
- Pull requests validate release packaging without publishing; manual runs create an artifact, while only a pushed semantic-version tag publishes an official Release.
- Duplicate embedded-archive verification was consolidated, and release tag data is passed through environment variables rather than interpolated into shell source.

## [4.0.0] - 2026-12-21

### Added
- Responsive dashboard UX theme with light/dark appearance support.
- Motion preferences, visible keyboard focus, and refined controls.
- Persistent local server output/error logs.
- Automatic browser opening after the local health endpoint becomes ready.
- Python 3.12/3.13 preference, virtual-environment validation, and recovery backups.
- Requirements hash caching to avoid reinstalling unchanged dependencies.
- Clearer diagnostics, verified local server stop control, and safer data backups.

### Preserved
- Embedded self-contained application distribution.
- Existing local application data and backup locations.
- V1, V2, and V3 launcher files as historical versions.

## [3.0.0] - 2026-12-21

### Added
- Animated launcher startup indicator.
- Redesigned V3 console menu and clearer application status.
- Built-in diagnostics for application files, Python setup, and local health.
- System information screen.
- V3 self-contained launcher distribution.

### Preserved
- Embedded application archive.
- Existing local installation and data locations.
- V1 and V2 historical launcher files.

## [1.0.0]

### Added
- Initial self-contained Windows launcher.
- Application installation and repair functionality.
- Local application dashboard.
- Launcher diagnostics and maintenance options.
- Local data backup functionality.

Historical details should be updated only when verified against the corresponding version.
