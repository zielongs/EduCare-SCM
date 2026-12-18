# M7 Part B Integration Tracker

Use this file to prepare Part B without inventing results. Leave actual-result and evidence fields as `PENDING` until the owner supplies genuine repository or verification evidence.

## Evidence index

| ID | CR/section | Required evidence | Owner | Link/commit/figure | Review status |
|---|---|---|---|---|---|
| E0 | Baseline | `v1.0-baseline` tag and commit | M1/M6 | PENDING | PENDING |
| E1 | CR-01 | Issue, branch, commits, PR/review, verification | CR-01 owner | PENDING | PENDING |
| E2 | CR-02 | Issue, branch, commits, PR/review, redacted verification | CR-02 owner | PENDING | PENDING |
| E3 | CR-03 | Issue, branch, commits, PR/review, verification | CR-03 owner | PENDING | PENDING |
| E4 | CR-04 | Issue, branch, commits, PR/review, verification | CR-04 owner | PENDING | PENDING |
| E5 | Release/audit | Maintained tag, traceability and configuration audit | M6 | PENDING | PENDING |

## B1 impact-analysis intake

| CR | Direct affected item | Indirect dependency | Consequence | Check/evidence | Status |
|---|---|---|---|---|---|
| CR-01 | PENDING | PENDING | PENDING | PENDING | Waiting for owner |
| CR-02 | `lib/services/gemini_service.dart` | Controller and AI/admin screens | Endpoint/configuration changes may affect recommendation flow | Static analysis, dependency review and redacted evidence | Draft only |
| CR-03 | PENDING | PENDING | PENDING | PENDING | Waiting for owner |
| CR-04 | `lib/student_login.dart` | Firebase Auth call and student navigation | Logging/input changes may affect login validation and privacy | Source review, whitespace case and no-sensitive-print check | Draft only |

## B2 refined-risk intake

| CR | Candidate ripple/refined risk | Priority | Actual check applied | Evidence | Status |
|---|---|---|---|---|---|
| CR-01 | PENDING | PENDING | PENDING | PENDING | Waiting |
| CR-02 | Configuration change propagates through service, controller and UI; credential exposure remains a repository risk | High | PENDING | PENDING | Draft only |
| CR-03 | PENDING | PENDING | PENDING | PENDING | Waiting |
| CR-04 | Whitespace handling or removed logging may be inconsistent across other login/register screens | Medium | PENDING | PENDING | Draft only |

## B5 verification intake

| CR | Acceptance condition | Procedure/input | Expected result | Actual result | Evidence/status |
|---|---|---|---|---|---|
| CR-01 | PENDING | PENDING | PENDING | PENDING | PENDING |
| CR-02 | Labelled simulated endpoint change is traceable and introduces no new analyser errors | Inspect changed constant; run `flutter analyze`; review dependency path | Simulated change is present, traceable and no new errors are introduced | PENDING | PENDING |
| CR-03 | PENDING | PENDING | PENDING | PENDING | PENDING |
| CR-04 | Sensitive credential output is removed and whitespace-only input is blocked before Firebase | Inspect handler; search for sensitive print; check whitespace case; run `flutter analyze` | No sensitive print remains; whitespace-only input is rejected; no new analyser errors | PENDING | PENDING |

## B6 evidence gate

Do not finalise the SDG 9 statement until at least one completed, evidenced activity exists. Suitable evidence includes reviewed CR pull requests, traceable commits, verification records, configuration-audit results and the maintained-version tag.

## Integration rule

M7 may structure, check and combine owner packages. M7 must not replace `PENDING` with an actual result, claim a review occurred, or mark acceptance as met without accessible evidence.
