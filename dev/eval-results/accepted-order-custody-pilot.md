# Accepted Order Custody Test-Refactoring Pilot

This is read-only evaluation evidence for `xp-review-test-refactoring`, not an
authorized change plan for Tradamatic. No Tradamatic file was modified.

Scope: `/Users/pabloper/dev/trada/tradamatic/tests/behaviors/accepted-order-custody-vitest.test.ts`, including all six tests and its file-local helpers.

Green baseline: Tradamatic revision `645040dc1f586223c203d0e3a4b84cd080ce892f`; clean working tree before and after review; Node `v24.18.1`; `source /Users/pabloper/.nvm/nvm.sh && nvm use 24.18.1 >/dev/null && npm run test:accepted-order-custody` passed 1 file and 6 tests.

| ID | Priority | Location | Evidence | Mechanical refactoring | Preservation proof | Status | Disposition |
|---|---|---|---|---|---|---|---|
| TRF-01 | Must | `createStory09ResponderApplicationFixture`, line 97 and callers at lines 597, 646, and 689 | `Story09` is planning metadata, so the executable helper name does not describe the accepted-order custody behavior it supports. | Rename Function to `createETradeCustodyApplicationFixture`. | immediate: `source /Users/pabloper/.nvm/nvm.sh && nvm use 24.18.1 >/dev/null && npm run test:accepted-order-custody`; affected: same owning-spec command; broader: `source /Users/pabloper/.nvm/nvm.sh && nvm use 24.18.1 >/dev/null && npm run test:behaviors` | Open | Proposed by read-only pilot; not authorized for execution. |
| TRF-02 | Should | `createStory09ResponderApplicationFixture`, lines 107-160 | Registry mutation, responder construction, authorization, account loading, scheduler capture, reconciliation callbacks, and evidence collection are interleaved, so the business fixture cannot be read top-down and a caller cannot see which lifecycle actions have already occurred. | Extract Function for responder and reconciliation infrastructure while leaving authorization and account loading visibly sequenced in the fixture. | immediate: `source /Users/pabloper/.nvm/nvm.sh && nvm use 24.18.1 >/dev/null && npm run test:accepted-order-custody`; affected: same owning-spec command; broader: `source /Users/pabloper/.nvm/nvm.sh && nvm use 24.18.1 >/dev/null && npm run test:behaviors` | Open | Proposed by read-only pilot; not authorized for execution. |
| TRF-03 | Should | Order construction at lines 608-615, 649-656, and 704-711 | Three sibling scenarios repeat the same E*Trade Buy/Day/Market/5/FAK7 example; those stable values do not distinguish snapshot identity, persistence-independent reconciliation, or status-independent persistence. | Extract Fixture named `acceptedETradeOrderFor(account)` and keep only scenario-defining variation at each test. | immediate: `source /Users/pabloper/.nvm/nvm.sh && nvm use 24.18.1 >/dev/null && npm run test:accepted-order-custody`; affected: same owning-spec command; broader: `source /Users/pabloper/.nvm/nvm.sh && nvm use 24.18.1 >/dev/null && npm run test:behaviors` | Open | Proposed by read-only pilot; not authorized for execution. |
| TRF-04 | Should | Request assertions at lines 668-678 and 725-729 | Sibling scenarios repeat raw URL suffix filters and counts for the same observable outcome: exactly one preview, one placement, and one status lookup. The transport mechanics obscure that broker workflow. | Extract Function named `expectSinglePreviewPlacementAndStatusLookup` with the existing assertions unchanged. | immediate: `source /Users/pabloper/.nvm/nvm.sh && nvm use 24.18.1 >/dev/null && npm run test:accepted-order-custody`; affected: same owning-spec command; broader: `source /Users/pabloper/.nvm/nvm.sh && nvm use 24.18.1 >/dev/null && npm run test:behaviors` | Open | Proposed by read-only pilot; not authorized for execution. |

Report completion gate: `source /Users/pabloper/.nvm/nvm.sh && nvm use 24.18.1 >/dev/null && npm run test:behaviors`

The findings are based on business language, abstraction level, duplicated stable
fixtures, and observable assertion vocabulary. File length was not used as a
failure threshold. The trace found no general defect in the skill's review
heuristics; only the separately requested output-mode refinement remains.
