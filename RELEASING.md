# Releasing

This guide describes the repository's GitHub Actions release process.

## Before a release

1. Confirm the intended launcher exists under `versions/` (for V4: `V4.0 DataRemovalTracker-SelfContained.bat`).
2. Confirm the embedded ZIP archive is valid (CI extracts and tests it).
3. Update `CHANGELOG.md`.
4. Update documentation when behavior or requirements have changed (`README.md`, `FILE-INDEX.md`, `ARCHITECTURE.md` as needed).
5. Review changed files and confirm no private data is included.
6. Push the intended commit to `main`.
7. Confirm Repository Validation, Markdown Lint, Documentation Link Check, and CodeQL pass.
8. Confirm no unintended changes to historical `.bat` files.

The release workflow checks the V4 launcher, embedded application files, and dashboard UX marker before packaging.

## Workflow behavior

- Pull requests targeting `main` run package validation but cannot publish a release.
- A manual workflow run creates a downloadable artifact and does not publish an official Release, even when the selected ref is a tag.
- Only a pushed semantic-version tag such as `v4.0.0` runs the publication job.
- The packaging job has read-only repository permissions. The separate publication job receives `contents: write` because GitHub requires that permission to create a Release.

## Official tagged release

The release workflow runs automatically for tags matching `v*` that use semantic-version format.

For a V4.0.0 release, review the exact commit, then create and push the tag:

```powershell
$tag = 'v4.0.0'
git tag -a $tag -m 'CurrentDataRemovalFile V4.0.0'
git push origin $tag
```

Only create the tag after confirming that the commit is ready for release.

The workflow packages the launcher, generates SHA-256 checksums, and publishes a GitHub Release.

## Manual workflow run

A manual run prepares a downloadable workflow artifact. It does not create an official GitHub Release.

## Verify checksums

After downloading a release file, compare its SHA-256 hash with the matching entry in `SHA256SUMS.txt`:

```powershell
Get-FileHash .\DataRemovalTracker-SelfContained.bat -Algorithm SHA256
```

The hashes must match exactly.

## Release safety

- Do not publish private application data.
- Do not include credentials or tokens.
- Do not overwrite historical launcher versions unintentionally.
- Do not publish a release before CI checks have completed.
- Do not describe untested runtime behavior as verified.
- Do not hand-edit embedded Base64 payload lines inside a launcher.
