# Troubleshooting

This guide covers the documented V4 launcher and local dashboard. It avoids assuming that a symptom has only one possible cause.

## Before changing anything

1. Confirm that you are using `versions/V4.0 DataRemovalTracker-SelfContained.bat`.
2. Keep the original launcher and any existing backups.
3. Do not delete the application data directory to try to fix a startup problem.
4. Record the exact menu option, error text, and time of the failure.
5. Remove passwords, tokens, personal data, and private database contents before sharing logs.

## Installation or repair does not complete

- Run the launcher again and choose its **Install / Repair** option.
- Check that Python 3.12 or 3.13 is installed and can be started from the Windows command line.
- Confirm that the computer has internet access if Python packages or browser components need to be installed.
- Check whether security software quarantined a required file.
- Review the launcher log at `%LOCALAPPDATA%\DataRemovalTracker\launcher.log`.
- Do not manually edit the embedded Base64 archive.

## Dashboard does not open

The documented dashboard address is `http://127.0.0.1:8765`.

1. Start the launcher and choose its launch option.
2. Wait for the launcher's readiness check to finish.
3. If the browser does not open automatically, enter the dashboard address in a browser.
4. Review the launcher log and application output for the actual startup error.
5. If the port is already in use, close the other application that owns it or use the launcher's verified stop/diagnostic options where appropriate.

A browser error alone does not identify whether the cause is Python, dependencies, the application process, or the local port.

## Python or dependency errors

- Confirm that the selected Python version is 3.12 or 3.13.
- Use the launcher's install/repair flow rather than manually mixing packages into the system Python installation.
- Check the requirements installation output for the first package error.
- If installation repeatedly fails, preserve the logs and report the first meaningful error rather than only the final traceback.

## Browser automation problems

The bundled application uses browser automation components. If browser startup fails:

- Check the application log for the exact Playwright or browser error.
- Confirm that setup completed its browser component installation.
- Check available disk space and whether security software blocked the browser executable.
- Do not download replacement browser binaries from unofficial sources.

## Backup and restore

- Use the launcher's backup option.
- Keep backups outside the application installation directory.
- Do not overwrite the only known-good backup during troubleshooting.
- Verify that a backup exists and has a plausible non-zero size before relying on it.
- Treat backup contents as private.

## Stopping the local server

Use the launcher's stop option. V4 is documented to verify the target process before stopping it. Avoid terminating unrelated Python processes.

## Collecting information for a support request

Include:

- Launcher version and the menu option used.
- Windows version.
- A short description of expected and actual behavior.
- The first relevant error message.
- Whether installation, launch, or diagnostics succeeded.

Remove credentials, tokens, cookies, private paths, personal information, and application data before attaching logs. See [SUPPORT.md](SUPPORT.md) and [SECURITY.md](SECURITY.md).
