# Contributing

## Workflow
1. Open an issue (use the *Research item* template for new content).
2. Branch from `main`, make the change, run `pytest -q`, `ruff check src tests simulation-labs`, `cyberplatform detection lint detection-engineering/rules`.
3. Open a pull request and complete the checklist. At least one reviewer approves; regulatory content needs a reviewer who has read the official source.

## Content standards
- Follow [documentation/verification-policy.md](documentation/verification-policy.md). Every fact has a source and a verification status.
- Distinguish verified, experimental, production-ready, unverified, incomplete and failed items explicitly; record gaps in ROADMAP.md rather than filling them with guesses.
- KSA content: give the instrument version, issuer, dates (Gregorian, plus Hijri where the source uses it), and an official link. Arabic and English where practical.
- Detection rules: valid Sigma, UUID `id`, ATT&CK tags, false positives, start as `experimental` or `test`.
- Compliance rules: validate against `src/cyberplatform/compliance/schema.json`; each `related_requirements` entry has a verification status; label thresholds that come from policy rather than regulation.
- Labs: synthetic data only, no outbound network, include validation and cleanup.

## Code standards
Python 3.10+, type hints, ruff clean, tests for new logic, no new dependency without justification in the PR.

## Commit messages
`<area>: <change>` e.g. `ksa: add NCNICC category thresholds`, `detection: tune lsass rule`.
