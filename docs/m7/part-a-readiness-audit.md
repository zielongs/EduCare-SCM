# M7 Part A Readiness Record

Member: Alyssa Annabelle binti James Pekan (86283)
Updated: 24 December 2026

## A3 – Preliminary Risk Analysis

Likelihood and consequence: 1 = low, 2 = medium, 3 = high.

| Risk | CR | Likelihood | Consequence | Reason | Proposed response |
|---|---|---:|---:|---|---|
| Incorrect replacement status | CR-01 | 2 | 2 | Decisions affect request state. | Check approval, rejection and displayed status. |
| External API failure or credential exposure | CR-02 | 3 | 3 | External endpoint and credential dependency. | Test configuration, protect credentials and redact evidence. |
| Registration input edge cases | CR-03 | 2 | 2 | Spaces and email case affect validation. | Check valid, empty and whitespace inputs. |
| Login regression | CR-04 | 2 | 3 | Input checks affect authentication. | Check valid and whitespace-only login. |
| Integration or evidence inconsistency | All | 2 | 3 | Changes are developed on separate branches. | Review changes and verify evidence before release. |

## A6 – Tool Selection and Justification

| Activity | Tool | Intended use | Reason |
|---|---|---|---|
| Version control | Git | Manage branches, commits and tags. | Traceable history and recovery. |
| Change control | GitHub Issues and Pull Requests | Track CRs, peer reviews and merges. | Shared change record. |
| Development | Flutter SDK and Dart | Inspect and modify affected files. | Matches EduCare's technology stack. |
| Static checks | flutter analyze and git diff | Check changed files and unintended edits. | Repeatable verification. |
| Acceptance checks | flutter test, manual checks and screenshots | Record outcomes for each CR. | Supports B5 verification evidence. |

Git is required by the project specification. Docker is optional and unnecessary for the planned local Flutter checks.

- [ ] Transfer the revised A3 and A6 tables into the shared report.
- [ ] Check the report references and AI-use declaration.
