# Coverage matrix

Last updated: 2026-12-10 (release 0.1.0). Labels: **Working** = tested on synthetic data in CI · **Experimental** = runs and is tested, design or accuracy under evaluation · **Partial** = some components exist · **Scaffold** = folder, template or plan only. Nothing is production-ready yet.

## Platform
| Component | Status | Tests | Notes |
|---|---|---|---|
| Intel collectors (KEV, NVD 2.0) | Working | fixtures | Live fetch runs only in scheduled CI |
| Merge / dedup / classify / prioritise | Working | yes | Keyword/CWE classification is a triage aid |
| Risk register + audit log | Working | yes | SQLite; single-tenant |
| Monte Carlo quantification | Working | yes | Simplified FAIR decomposition |
| Crosswalk, gap, maturity | Working | yes | Topic-level only; ISO/NIST/CIS refs need licensed-text review |
| Compliance-as-code engine | Working | yes | JSON Schema validated packs |
| REST API | Working | yes | Token auth only, no RBAC |
| CLI | Working | yes | |
| Dashboards EN/AR | Working | yes | Static HTML |
| Sigma linter | Working | yes | Structural checks; no backend conversion yet |
| Regulatory watch | Working | partial | Fingerprint logic tested; live fetch in CI only |

## Security domains
| Domain | Status | Content |
|---|---|---|
| Threat intelligence | Working | KEV/NVD pipeline |
| Incidents | Scaffold | Template only; no incidents recorded |
| Vulnerability management | Partial | Pipeline + KSA-VULN-001 |
| AI / LLM / agent security | Experimental | Lab 02, ASI01 Sigma rule, telemetry schema |
| Cloud / Kubernetes | Partial | KSA-DATA-001, CCC references |
| Network | Partial | KSA-NET-001, lab 01 |
| Endpoint | Partial | 4 Windows Sigma rules, KSA-EDR-001 |
| Application / API | Scaffold | |
| Identity / AD | Partial | KSA-IAM-001..005, LSASS rule |
| Data security / privacy | Partial | PDPL tools |
| Cryptography / PQC | Scaffold | Readiness guide |
| OT / ICS / IoT | Scaffold | OTCC reference |
| Supply chain | Scaffold | |
| Mobile | Scaffold | |
| Digital forensics | Scaffold | |
| Incident response | Partial | PDPL procedure |
| Threat hunting | Scaffold | Template |
| Detection engineering | Working | 6 rules (1 experimental-AI, 1 experimental-Windows, 4 test) |
| Security architecture | Partial | Platform threat model |
| DevSecOps | Working | Repository pipeline |
| Simulation labs | Working | 2 labs |

## GRC
| Capability | Status |
|---|---|
| Risk assessment and register | Working |
| Qualitative and quantitative analysis | Working |
| Regulatory applicability | Working (KSA) |
| Compliance-as-code, automated testing | Working |
| Control mapping, gap, maturity | Working (topic level) |
| Audit and evidence management | Scaffold |
| Policy management | Partial (templates) |
| Third-party assessment | Partial (questionnaire, no scoring tool yet) |
| Executive dashboards | Working (static) |
| Continuous compliance monitoring | Partial (CI run on evidence files) |

## KSA instruments: verification status (24 tracked)
| Status | Count | Instruments |
|---|---|---|
| verified-official | 8 | CCC, NCNICC, SCyWF, SAMA CSF, SAMA ITGF, CST CRF, CST Ops Regs, CMA Guidelines |
| verified-secondary | 9 | ECC, DCC, CSCC, OTCC, PDPL, NDMO Standards, AI Ethics, GenAI Guidelines, AI RMF |
| needs-verification | 3 | TCC, OSMACC, NCS (version identifiers) |
| draft-or-consultation | 4 | NCA AI Cybersecurity Guidelines, NCA Licensing Framework, PDPL IR amendments, SDAIA RAI Policy |

Counts computed from `KSA/regulations/registry.yaml` on 2026-12-10.

## Known failures and limitations
- Lab 02 misses one synthetic injection (`m09`) and raises one false alarm (`b07`); kept on purpose and documented.
- ECC-2:2024 control count is 108 in most sources but 110 in some; unresolved until checked against the official PDF.
