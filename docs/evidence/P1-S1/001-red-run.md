# P1-S1 — Test project startup

On December 9, 2026, the checkout started clean on `main` at `1b27db45036cfb1e18dab0c9a71d2e2a5a963c78`. A direct `git ls-remote --exit-code --refs origin refs/heads/main` returned that exact SHA. The desktop host confirmed the fresh build chat and model settings after the coordinating chat corrected its title. [Handoff](../../handoffs/P1-S1/C01.md)

Windows PowerShell host version was PowerShell 7.7.0. `pwsh -NoProfile -File tests/startup.ps1` exited 1 with this output before any startup implementation was added.

```text
FAIL empty folder with one copied starter and owner Foundation -- Missing copyable START_PROJECT.md.
FAIL missing Foundation leaves startup blocked without writing -- Missing shared entry point standing-orders.ps1.
FAIL conflicting same-role filename leaves startup blocked without writing -- Missing shared entry point standing-orders.ps1.
FAIL premature edit is blocked at the script readiness boundary -- Missing shared entry point standing-orders.ps1.
0/4 passed.
```

The red run establishes the missing implementation. The test specifies the expected behavior, including both filename conflicts. Native ordinary writes and delivery to Codex and Claude remain gate checks. [Work order](../../work-orders/P1-S1.md)

## Step checkpoint

| Reviewed item | Disposition |
|---|---|
| `AGENTS.md` | Reviewed — still accurate. This checkout still uses the manual entry procedure. |
| `CLAUDE.md` | Reviewed — still accurate. No host-specific procedure has shipped. |
| `FOUNDATION.md` | Reviewed — still accurate. The first test step leaves Barry’s purpose unchanged. |
| `README.md` | Reviewed — still accurate. The starter is described as intended. |
| `SYSTEM_ARCHITECTURE.md` and project flow | Reviewed — still accurate. The diagram depicts the manual procedure and the proposed script is still absent. |
| `CURRENT_PLAN.md` | Updated with the red-run result, next authorized item, and retained P1-G stop. |
| `DECISIONS.md` | Reviewed — still accurate. The tests follow D-002, D-003, D-004, D-013, D-019, D-020, D-021, and D-025. No standing decision or scope change arose. |

Supporting records reviewed include the P0-G release, shared naming, checkpoint and Git rules, the startup assignment, and the work order. The handoff now identifies the actual release and confirmed chat.
