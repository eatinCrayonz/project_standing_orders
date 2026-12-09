# P1-S2 — Implement project startup

On December 9, 2026, `pwsh -NoProfile -File tests/startup.ps1` exited 0 using Windows and PowerShell 7.7.0.

```text
PASS empty folder with one copied starter and owner Foundation
PASS missing Foundation leaves startup blocked without writing
PASS conflicting same-role filename leaves startup blocked without writing
PASS premature edit is blocked at the script readiness boundary
4/4 passed.
```

The positive case makes `Readiness` its first post-init call and verifies that it emits the owner’s Foundation and decision ledger before the pass. The separate `Brief` call checks the actual assignment and Foundation. A copy of the configured project with a changed plan uses its generated agent command and reports the copied checkout’s action. Native command output is normalized for assertion comparisons on Windows. A separate SHA check covers byte preservation of the Foundation.

The framework checkout’s briefing and readiness commands produced the same fingerprint for the same source versions and delivered the seven authorities and shared rules. A disposable unborn `main` repository was recognized as `No commits yet on main`. With no step supplied by the owner, `Brief` reported `Current step: None` and `Readiness` returned exit 1 with `CURRENT_PLAN.md has no authorized step. Ask the approver before product edits.`

The shared script controls these transitions. Native write coverage, fresh-agent delivery in each actual host, and repeat setup across two different Foundations are gate checks. [Work order](../../work-orders/P1-S2.md)

## Step checkpoint

| Reviewed item | Disposition |
|---|---|
| `AGENTS.md` | Updated to use the current briefing and readiness commands while keeping the shared operating obligations. |
| `CLAUDE.md` | Updated to the same shared obligations and commands. |
| `FOUNDATION.md` | Reviewed — still accurate. The mechanisms serve Barry’s stated understanding and control. |
| `README.md` | Updated with the copyable starter, briefing and readiness, and the live test command. |
| `SYSTEM_ARCHITECTURE.md` and project flow | Updated to trace initialization, current-text delivery, scope and readiness, and reporting. Scripted step closure and chat orchestration remain later work. |
| `CURRENT_PLAN.md` | Updated to record the result and advance to the authorized P1-G trial and stop. |
| `DECISIONS.md` | Reviewed — still accurate. The implementation follows D-002 through D-009, D-013 through D-019, and D-020 through D-025 as applicable. No new standing choice or scope change arose. |

The starter, settings, script, and both entries use registered names. The shared checkpoint rules now identify what the briefing delivers and the later closure dependency. The test, step assignment, and Git checkpoint rules were reviewed together. The local Markdown scan resolved all 145 links and `git diff --check` passed.
