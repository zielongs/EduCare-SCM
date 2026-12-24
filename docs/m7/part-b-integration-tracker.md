# M7 Part B Integration Tracker

Member: Alyssa Annabelle binti James Pekan (86283)
Repository checked: 24 December 2026. Remote main: e3d2f36.

This record supports B5, B6, B7 and the contribution record. M6 supplies the formal configuration audit findings.

## B5 – Verification and limitations

| CR | Check | Expected result | Available result | Integration |
|---|---|---|---|---|
| CR-01 | Focused replacement status tests | Decision updates displayed status | Earlier verification: 2/2 tests passed. | [PR #2](https://github.com/zielongs/EduCare-SCM/pull/2), merged at 557cd13 |
| CR-02 | Endpoint configuration and fallback tests | Correct endpoint and compatible fallback | Earlier verification: 3/3 tests passed. Report Fig. B5.2. | [PR #4](https://github.com/zielongs/EduCare-SCM/pull/4), merged at e3d2f36 |
| CR-03 | Registration normalization and validation | Normalized input and whitespace rejection | Earlier targeted analysis passed; behavioural evidence pending. | [PR #8](https://github.com/zielongs/EduCare-SCM/pull/8), not merged |
| CR-04 | Whitespace login and logging checks | Empty input blocked and sensitive print removed | Report records required-fields snackbar; focused automated test not confirmed. | [PR #6](https://github.com/zielongs/EduCare-SCM/pull/6), merged at 3027e4b |

Limitations:
- CR-01 demonstrates in-memory status. CR-02 checks configuration and fallback; live API operation and credential remediation remain unconfirmed.
- CR-03 behavioural evidence and final integrated regression results remain pending. Earlier full analysis identified a stale default widget test.

## B6 – SDG 9 contribution

Controlled changes, linked issues, commits and peer-reviewed pull requests make EduCare maintenance traceable and reviewable. CR-01 demonstrates a bounded correction with two passing widget tests and an integrated pull request. These practices support reliable and maintainable educational software, contributing indirectly to SDG 9 through continuous improvement of digital infrastructure. Evidence: [CR-01 PR #2](https://github.com/zielongs/EduCare-SCM/pull/2).

## B7 – References and evidence index

| ID | Evidence | Location |
|---|---|---|
| E01 | Baseline | [v1.0-baseline](https://github.com/zielongs/EduCare-SCM/tree/v1.0-baseline), 8e19373 |
| E02 | CR-01 | [Issue #1](https://github.com/zielongs/EduCare-SCM/issues/1), [PR #2](https://github.com/zielongs/EduCare-SCM/pull/2), 92c9089, b363378 |
| E03 | CR-02 | [Issue #3](https://github.com/zielongs/EduCare-SCM/issues/3), [PR #4](https://github.com/zielongs/EduCare-SCM/pull/4), 3f9133e, e7ce3d5, report Figures B4.2–B4.4 and B5.2 |
| E04 | CR-03 | [Issue #7](https://github.com/zielongs/EduCare-SCM/issues/7), [PR #8](https://github.com/zielongs/EduCare-SCM/pull/8), e7c4d3b |
| E05 | CR-04 | [Issue #5](https://github.com/zielongs/EduCare-SCM/issues/5), [PR #6](https://github.com/zielongs/EduCare-SCM/pull/6), 43cc0e2 |
| E06 | Configuration audit | Await final M6 findings |
| E07 | Maintained release | v1.1-maintained pending |

## Remaining tasks

- [ ] Obtain CR-03 acceptance, review and integration evidence.
- [ ] Collect missing CR-01 and CR-04 evidence and confirm captions.
- [ ] Obtain the final configuration audit and maintained release evidence.
- [ ] Transfer verified entries into B5–B7 and Appendix A/B.
- [ ] Cross-check the final report against the repository and presentation.

Appendix A contribution: Prepared A3 and A6, reviewed report readiness, maintained the Part B tracker, drafted the SDG 9 contribution and consolidated available verification and evidence references.
