# Changelog

All notable project changes are recorded here. Repository documentation changes are distinguished from changes to the application embedded in a launcher.

## [Unreleased]

### Added
- `versions/README.md` launcher index and handling rules (does not modify any `.bat` file).
- `scripts/Validate-Repository.ps1` offline local validation helper.
- `.editorconfig` for consistent line endings across editors.

### Fixed
- Documentation encoding (mojibake dashes) in architecture and related Markdown.
- README local path table escaping.
- FILE-INDEX and CI required-file lists aligned with actual repository contents.

### Changed
- Expanded link-check coverage for FILE-INDEX and TROUBLESHOOTING.
- Clarified BAT preservation rules in architecture and file index.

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
