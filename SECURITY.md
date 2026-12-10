# Security policy

## Reporting a vulnerability
Do not open a public issue. Use GitHub private vulnerability reporting (Security > Report a vulnerability) or, on GitLab, a confidential issue. Include affected component, version or commit, reproduction steps and impact. Maintainers aim to acknowledge within 5 working days.

## Supported versions
| Version | Supported |
|---|---|
| 0.1.x | Yes |

## What must never be committed
- Credentials, tokens, private keys, `.env` files (gitleaks runs on every push).
- Personal data of any kind, including in logs or screenshots.
- Real risk registers, audit evidence, assessment results, internal policies or incident details of any organisation.
- Licensed text (ISO standards, paid frameworks) and regulator documents whose terms do not permit redistribution.
- Live malware, exploit code for unpatched vulnerabilities, or tooling designed for unauthorised access.

## Private deployment for real data
Use a private, self-managed GitLab (or a private GitHub repository with restricted access) and:
- store the risk register database outside the repository (`CYBERPLATFORM_DB`),
- run the API behind TLS with network restrictions, and rotate `CYBERPLATFORM_API_TOKEN`,
- encrypt backups, apply PDPL retention rules, and limit access by role,
- keep the public repository as the upstream for code and generic content only.

## Hardening already in place
Token-authenticated API with constant-time comparison; request size and simulation caps; non-root, read-only container with all capabilities dropped; CodeQL, gitleaks, pip-audit and Dependabot in CI; human review for every automated pull request.

Known gaps are tracked in ROADMAP.md (PLT-01 SSO and RBAC, PLT-03 tamper-evident audit log).
