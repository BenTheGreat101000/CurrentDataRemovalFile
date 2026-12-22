# Security Policy

## Supported versions

| Version | Status | Security updates |
| --- | --- | --- |
| V4.0 (`versions/V4.0 DataRemovalTracker-SelfContained.bat`) | **Current primary** | Supported |
| V3.0 | Historical | Not guaranteed |
| V2.0 | Historical | Not guaranteed |
| V1.0 | Historical | Not guaranteed |

Prefer the current V4 launcher for new installs and security-relevant testing.

## Reporting a vulnerability

Please report security vulnerabilities privately rather than through public issues.

Use the repository's GitHub Security tab and private vulnerability reporting when available:

<https://github.com/BenTheGreat101000/CurrentDataRemovalFile/security>

Do not publish exploit details or sensitive user information in a public issue.

## Helpful report information

A useful report may include:

- Concise description of the issue
- Affected launcher version (exact filename when possible)
- Component (launcher, embedded application, documentation workflow, dependency)
- Security impact
- Safe reproduction steps
- Suggested remediation, if known

Do not include passwords, API keys, session cookies, authentication tokens, private database contents, or unrelated personal information.

## Security considerations

CurrentDataRemovalFile distributes a Windows launcher containing an embedded application archive. Users should consider the security implications of:

- Executing downloaded batch files
- Installing Python packages from package indexes
- Browser automation and Chromium components
- Interacting with third-party websites and services
- Maintaining local databases, logs, and backups
- Sharing diagnostic output

A local dashboard address (`http://127.0.0.1:8765`) limits the listener to the loopback interface. It does not prove that every application operation is offline.

## Release integrity

Official release packages may include SHA-256 checksums. A checksum can help determine whether a downloaded file matches the published file. It does not independently prove that the original file is trustworthy or free of vulnerabilities.

Obtain distributions from the official repository or its [Releases](https://github.com/BenTheGreat101000/CurrentDataRemovalFile/releases) page.

## Response and remediation

The maintainer will make reasonable efforts to investigate reports and address confirmed issues. No guaranteed response time, remediation time, or vulnerability-free status is promised.
