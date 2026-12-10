# Roadmap and backlog

Priorities: **P1** next release · **P2** following releases · **P3** later. Items stay here until done; nothing is marked complete without tests or a reviewed source.

## KSA
| ID | Item | Priority | Blocker / note |
|---|---|---|---|
| KSA-01 | Control-level mapping for ECC-2:2024 (IDs only, no copied text) and resolve the 108 vs 110 count | P1 | Needs reviewer with official PDF |
| KSA-02 | NCNICC-1:2025 compliance pack (category A/B) and category thresholds | P1 | Official text review |
| KSA-03 | SAMA CSF self-assessment workbook (maturity 0-5 per domain) | P1 | |
| KSA-04 | PDPL DPIA, records-of-processing and transfer assessment templates | P1 | Official PDPL + regulations texts |
| KSA-05 | Saudi incident records (publicly confirmed only) | P2 | Source quality bar |
| KSA-06 | NDMO-aligned data classification helper | P2 | |
| KSA-07 | Catalogue DGA policies and standards | P2 | Research gap |
| KSA-08 | Insurance Authority cybersecurity instruments and SAMA scope split | P2 | Research gap |
| KSA-09 | Verify TCC, OSMACC, NCS version identifiers and Arabic titles | P1 | |
| KSA-10 | Track finalisation of PDPL IR amendments, NCA AI Cybersecurity Guidelines, NCA licensing framework, SDAIA RAI Policy | P1 | Regulatory watch |
| KSA-11 | SAMA BCM and Counter-Fraud frameworks: verify dates, add to registry | P2 | |

## Intelligence
| ID | Item | Priority |
|---|---|---|
| INT-01 | More sources: OSV, GitHub Security Advisories, vendor PSIRTs, national CERT advisories | P1 |
| INT-02 | Reviewed incident write-ups for major 2026 incidents with primary sources | P1 |
| INT-03 | EPSS enrichment for prioritisation | P2 |
| INT-04 | STIX 2.1 export | P2 |

## Detection and labs
| ID | Item | Priority |
|---|---|---|
| DET-01 | pySigma conversion tests (Splunk, Elastic, Sentinel) | P1 |
| DET-02 | ATT&CK coverage report with pinned ATT&CK version | P2 |
| DET-03 | Per-username aggregation for distributed brute force | P2 |
| AI-01 | Record all OWASP Agentic Top 10 items from the official document and map detections | P1 |
| AI-02 | Arabic-language prompt-injection corpus for lab 02 | P1 |
| OT-01 | Modbus/TCP synthetic traffic lab | P2 |
| IAM-01 | AD attack-path lab with synthetic data | P2 |
| IR-01 | Ransomware playbook mapped to existing detections | P1 |
| DFIR-01 | Timeline tooling on synthetic artefacts | P3 |

## GRC and platform
| ID | Item | Priority |
|---|---|---|
| GRC-01 | Third-party questionnaire scoring tool and API endpoint | P1 |
| GRC-02 | Policy lifecycle tracking (owner, approval, review date) | P2 |
| GRC-03 | Audit evidence index and workpaper templates | P2 |
| GRC-04 | Re-verify NIST CSF 2.0, ISO 27001:2022 and CIS v8.1 references in the crosswalk against licensed texts | P1 |
| PLT-01 | SSO (OIDC) and role-based access control for the API | P1 |
| PLT-02 | PostgreSQL backend option | P2 |
| PLT-03 | Tamper-evident (hash-chained) audit log | P2 |
| CLD-01 | CSPM-style checks on exported cloud configuration | P2 |
| NET-01 | Firewall rule review tool | P3 |
| APP-01 | AppSec pipeline examples | P2 |
| SCS-01 | SBOM generation and verification | P2 |
| MOB-01 | MASVS-aligned checklist | P3 |
| CRY-01 | TLS key-exchange scanner feeding compliance evidence | P2 |
| CRY-02 | NCS mapping after official text review | P2 |
| ARC-01 | Zero Trust reference architecture with control mapping | P2 |
