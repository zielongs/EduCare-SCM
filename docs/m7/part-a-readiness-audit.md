# M7 Part A Readiness Audit

Status: **Corrections required before Part B evidence is recorded.**

## Critical corrections

| Area | Finding | Required action | Owner/status |
|---|---|---|---|
| A2 | CR-01 and CR-03 are incomplete. | Complete scope, affected files, outcome, acceptance condition and classification rationale. | CR owners - Pending |
| A3 | Risk-to-CR mapping does not match the current CR set. | Rebuild A3 after all four CRs are frozen. Availability risk belongs to CR-01; login privacy/input risk belongs to CR-04. | M7 - Blocked by A2 |
| A4 | Only CR-02 CI is listed; repository tree and five SCM activity flows are missing. | Add CIs for all CRs and flows for version control, change control, release, audit and status accounting. | M6 - Pending |
| A5 | CR-01 and CR-03 are missing. | Complete feasibility rows and remove example/duplicate blank tables. | CR owners - Pending |
| A7 | Report links to the wrong repository and previously claimed a missing tag. | Use `https://github.com/zielongs/EduCare-SCM`; distinguish original-source and group SCM repositories. | M1 - Pending |

## Repository facts checked

- Group repository: `zielongs/EduCare-SCM`.
- Default branch: `main`.
- Baseline tag `v1.0-baseline` now exists.
- No CR branches, Issues or Pull Requests were visible at the audit time.
- The committed `test/widget_test.dart` is the default counter test and is not valid EduCare verification.
- Generated `build/` content is tracked and should not be used as maintenance evidence.

## Accuracy corrections

- Public `pubspec.yaml` declares Dart SDK `>=3.0.0 <4.0.0`, not `^3.9.2`.
- Firebase Auth, Realtime Database and Firestore packages are declared; avoid the absolute claim “no database”.
- If “127 commits” refers to the original source repository, label it separately from the group SCM repository.
- Figure A1.1 shows the app landing page but does not alone prove clean clone, APK build, device model or baseline commit.
- Use one maintained tag convention consistently: recommended `v1.1-maintained` after `v1.0-baseline`.
- Rotate/remove the embedded external-service credential and redact all evidence.

## M7 approval gate

- [ ] CR-01 to CR-04 are complete and frozen.
- [ ] A3 uses the final CR mapping and contains scale, rating, reason and response.
- [ ] A4 controls all relevant artefacts and contains five workflows.
- [ ] A5 covers all four CRs.
- [ ] A6 names only tools the team will actually use.
- [ ] All examples, guidelines, placeholders and empty rows are removed.
- [ ] Repository links and tag claims are accurate.
- [ ] AI-use declaration includes all tools used, including ChatGPT/Codex where applicable.
- [ ] Original authors, signatures and contribution records are complete.
