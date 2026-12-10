# Cybersecurity-2026

**Cybersecurity intelligence, detection engineering and GRC platform, with a dedicated Kingdom of Saudi Arabia (KSA) module.**
Works on GitHub and GitLab (including self-managed GitLab).

> Release 0.1.0 (10 December 2026) is a working foundation, not a finished product. Each component's status is in [COVERAGE.md](COVERAGE.md), and the planned work is in [ROADMAP.md](ROADMAP.md). Facts carry a verification status (see [documentation/verification-policy.md](documentation/verification-policy.md)). Automated compliance checks are not a compliance opinion.

## What works today

| Capability | Where | Try it |
|---|---|---|
| Threat intel collection (CISA KEV, NVD API 2.0), de-duplication, classification, prioritisation | `src/cyberplatform/intel` | `cyberplatform intel kev --since 2026-01-01` |
| Risk register (SQLite + audit log), 5x5 scoring, heat map | `src/cyberplatform/grc/risk.py` | `cyberplatform risk add --title "..." -l 4 -i 5` |
| Quantitative risk (FAIR-style Monte Carlo) | `src/cyberplatform/grc/quant.py` | `cyberplatform risk simulate --freq 0.1 0.5 2 --mag 50000 400000 3000000` |
| Control crosswalk, gap and maturity assessment | `GRC/control-mapping/crosswalk.yaml` | API `/api/frameworks/crosswalk` |
| Compliance-as-code engine + 14 KSA technical rules (EN/AR) | `KSA/compliance-as-code` | `cyberplatform compliance run --evidence KSA/compliance-as-code/evidence-examples/sample-org.json` |
| KSA regulatory registry (24 instruments) and applicability screening | `KSA/regulations/registry.yaml` | `cyberplatform ksa applicability --profile KSA/tools/profile-example.yaml` |
| PDPL breach deadline calculator (current rules + Oct 2026 draft) | `src/cyberplatform/ksa/pdpl.py` | `cyberplatform ksa pdpl-breach --aware-at 2026-12-10T09:00 --harm` |
| Regulatory change monitoring | `src/cyberplatform/ksa/watch.py` | weekly workflow |
| Sigma detection rules (6) + linter | `detection-engineering/rules` | `cyberplatform detection lint detection-engineering/rules` |
| Labs: SSH brute force; AI-agent prompt-injection guardrail | `simulation-labs/` | `python simulation-labs/lab-01-ssh-bruteforce/validate.py` |
| REST API with token auth | `src/cyberplatform/api/app.py` | `docker compose up --build` |
| Static dashboards, English and Arabic (RTL) | `src/cyberplatform/reporting` | `cyberplatform dashboard --lang ar` |
| CI/CD: tests, lint, CodeQL, gitleaks, pip-audit, Dependabot, scheduled intel and regulatory-watch PRs | `.github/workflows`, `.gitlab-ci.yml` | push to GitHub or GitLab |

## Quick start

```bash
git clone <your-repo-url> Cybersecurity-2026 && cd Cybersecurity-2026
python -m venv .venv && source .venv/bin/activate      # Windows: .venv\Scripts\activate
pip install -e ".[dev]"
pytest -q                                              # 23 tests
cyberplatform --help
```

Run the API:
```bash
cp .env.example .env    # set a long random CYBERPLATFORM_API_TOKEN
docker compose up --build
curl http://127.0.0.1:8080/health
```
API reference: [documentation/api.md](documentation/api.md). Architecture and threat model: [documentation/architecture.md](documentation/architecture.md).

## Publishing this repository

**GitHub**
1. Create an empty repository (no README) on GitHub.
2. From this folder: `git init && git add . && git commit -m "Initial import" && git branch -M main && git remote add origin https://github.com/<you>/<repo>.git && git push -u origin main`
3. Settings > Actions > General: allow Actions to create pull requests (for the intel and regulatory-watch workflows).
4. Optional secrets: `NVD_API_KEY`, and `GITLEAKS_LICENSE` if the repository belongs to an organisation.

**GitLab**
1. Create a blank project, then push the same way to the GitLab remote.
2. Add masked variable `GITLAB_PUSH_TOKEN` (project access token, `write_repository`).
3. Create pipeline schedules with variable `JOB=intel` (daily) and `JOB=regwatch` (weekly).

## Repository layout

```
src/cyberplatform/   shared engines: intel, grc, compliance, ksa, detection, reporting, api, cli
KSA/                 everything Saudi: authorities, registry, change log, rules, templates, sector pages
GRC/                 frameworks registry, crosswalk, templates, methodology notes
detection-engineering/  Sigma rules
simulation-labs/     isolated, synthetic-data labs with automated validation
intelligence/        collected feeds (filled by the daily workflow)
<domain folders>     ai-security, cloud-security, identity-security, ... (status in each README)
documentation/       verification policy, architecture, API
tests/               pytest suite and synthetic fixtures
```

## Ground rules
- Public repository = public information, synthetic data and reusable tools only. Real risk registers, audit evidence, credentials and personal data belong in a private deployment ([SECURITY.md](SECURITY.md)).
- No live malware, stolen credentials, destructive payloads or offensive exploitation code.
- No copying of licensed control text (ISO, regulator documents): reference by ID and link.

## Licence
Code: MIT ([LICENSE](LICENSE)). Third-party standards and regulations remain the property of their publishers and are referenced, not reproduced.
