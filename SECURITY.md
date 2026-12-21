# Security Policy

## Supported versions

The V4 launcher is the current primary distribution line. V1, V2, and V3 are retained for historical reference and may not receive future fixes or security updates.

## Reporting a vulnerability

Please report security vulnerabilities privately rather than through public issues.

Use the repository's GitHub Security tab and private vulnerability reporting when available:

<https://github.com/BenTheGreat101000/CurrentDataRemovalFile/security>

Do not publish exploit details or sensitive user information in a public issue.

## Helpful report information

A useful report may include a concise description, affected version, component, security impact, safe reproduction information, and suggested remediation.

Do not include passwords, API keys, session cookies, authentication tokens, private database contents, or unrelated personal information.

## Security considerations

CurrentDataRemovalFile distributes a Windows launcher containing an embedded application archive. Users should consider the security implications of executing downloaded batch files, installing Python packages, using browser automation, interacting with third-party services, maintaining local databases, sharing logs, and restoring backups.

A local dashboard address does not prove that every application operation is offline.

## Release integrity

Official release packages may include SHA-256 checksums. A checksum can help determine whether a downloaded file matches the published file. It does not independently prove that the original file is trustworthy or free of vulnerabilities.

Obtain distributions from the official repository or its Releases page.

## Response and remediation

The maintainer will make reasonable efforts to investigate reports and address confirmed issues. No guaranteed response time, remediation time, or vulnerability-free status is promised.
