# Changelog

Format based on Keep a Changelog; versions follow Semantic Versioning.

## [0.1.0] - 2026-12-10
### Added
- `cyberplatform` Python package: intelligence collectors (CISA KEV, NVD API 2.0) with merge, de-duplication, classification and prioritisation; risk register with audit log; Monte Carlo risk quantification; control crosswalk, gap and maturity assessment; compliance-as-code engine with JSON Schema; Sigma linter; EN/AR static dashboards; REST API with token auth; CLI.
- KSA module: 9 authorities, 24 regulatory instruments with verification status and applicability rules, 2025-2026 regulatory change log, applicability screening, PDPL breach deadline tool (current and October 2026 draft regime), regulatory watch, 14 bilingual technical compliance rules, bilingual PDPL breach procedure and cybersecurity policy templates, sector index pages.
- GRC: international frameworks registry, topic crosswalk (NIST CSF 2.0, ISO/IEC 27001:2022, CIS v8.1, NCA ECC/CCC, SAMA CSF, AI governance), risk register CSV, bilingual third-party questionnaire.
- Detection engineering: 6 Sigma rules (Linux, Windows, AI agents).
- Labs: SSH brute force and password spray detection; AI agent prompt-injection guardrail.
- CI/CD: GitHub Actions (CI, daily intel PR, weekly regulatory watch PR, security scanning, dashboards), Dependabot, GitLab CI equivalent with scheduled merge requests and Pages.
- Docker image and hardened compose file; documentation (verification policy, architecture and threat model, API reference).

### Known limitations
See COVERAGE.md ("Known failures and limitations") and ROADMAP.md.
