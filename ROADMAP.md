# Roadmap

This document records possible project priorities. It is a planning document, not a guarantee that every item will be implemented.

## Current foundation

- [x] Self-contained V4 Windows launcher and dashboard UX improvements.
- [x] Historical V1, V2, and V3 launchers retained.
- [x] Embedded application archive validation.
- [x] Automated Python syntax and application self-tests.
- [x] Markdown linting and documentation link checking.
- [x] GitHub Actions CodeQL analysis.
- [x] Automated release packaging and checksums.
- [x] Repository file index and troubleshooting guide.
- [x] `.editorconfig` and launcher folder documentation.
- [x] Offline `scripts/Validate-Repository.ps1` helper.
- [x] Strengthened issue/PR templates and security policy tables.
- [x] Documentation encoding cleanup and path-table fixes.

## Maintenance priorities

- [ ] Continue improving Windows launcher reliability.
- [ ] Expand repeatable tests for installation and repair behavior.
- [ ] Improve backup verification and recovery documentation.
- [x] Keep dependency and GitHub Actions versions maintained (Dependabot weekly).
- [x] Keep release notes and documentation synchronized.
- [ ] Review accessibility and usability improvements inside the embedded V4 app (requires a new launcher build).
- [ ] Publish an official tagged release with SHA-256 sums when ready.

## Longer-term candidates

- [ ] More complete integration tests on supported Windows versions.
- [ ] Automated comparison of embedded application versions.
- [ ] Additional integrity checks for release artifacts.
- [ ] Optional signed release artifacts, subject to an appropriate signing process.
- [ ] Consider separating maintainable application source from the launcher payload, if the distribution model is deliberately redesigned.

## Scope and status

A roadmap item is not an implemented feature. Check release notes and the actual source distribution before relying on a capability.
