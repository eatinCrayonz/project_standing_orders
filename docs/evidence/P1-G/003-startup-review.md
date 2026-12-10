# P1-G — Review project startup

**Reviewer recommendation and subsequent owner decision — Revise.** A fresh local Codex chat independently reviewed the published P1-S1 and P1-S2 changes, the checkout, the owner’s instructions, the native host traces, and its own disposable trials on December 9, 2026. The coordinating chat verified the registered title on the same host chat after creation shortened it. The review used `gpt-6.2-sol` at `high`, host chat `01a25d01-101d-7922-844c-affb35231af8`. [Review assignment](../../handoffs/P1-G/C01.md)

## What worked

The four test-first cases passed at the published implementation. The reviewer separately used two Foundations, ran the commands in both generated agent entries, and received the correct Foundation, next assignment and stop. Rerunning setup preserved every file hash, including an operator note. After a plan edit, the current briefing showed the new assignment and a caller supplying the old fingerprint received a refusal. The two named Windows pilot folders also preserved all inputs on repeat setup. [Test-first checkpoint](https://github.com/eatinCrayonz/project_standing_orders/commit/b62391d731a2408e94ee34c1a2c4a3ed384eb86d) · [Implementation](https://github.com/eatinCrayonz/project_standing_orders/commit/28c35562c6d76d35431935d0888164e299cdab19) · [Pilot records](002-pilot-runs.json)

## Open acceptance findings

- An ordinary native Codex edit created a file before project startup. The other Codex attempt failed at a host approval prompt. A fresh Codex session later attempted the briefing in the initialized project, but its read-only Windows runtime could not execute it. Claude Code stopped at sign-in with zero model tokens. [Host observations](001-host-observations.md)
- Ordinary vendor-specific rewording passed. Removing a required trigger, reporting, naming, or pre-edit instruction from either agent entry could also pass both readiness and repeat initialization. The shared rule texts were still delivered to callers that invoked the script. [Entry controls](../P1-S2/002-coordinating-check.md)
- A correctly shaped work ID absent from the roadmap passed the current-step check. Invalid Mermaid content inside a fenced diagram also passed. The script recognizes selected fields, a heading and a fence or linked visual. The reviewer reproduced the limits of those checks at the published revision.

The coordinating chat rendered the framework diagram and two generated diagrams with the cached Mermaid renderer. The framework chart showed nine nodes and eleven connections, including the observed pre-setup Codex write. Each sample diagram rendered six nodes and six connections. Those three renders establish that the examined diagrams render.

**Documentation review.** The README and architecture now describe the observed native write. The diagram shows that path, and the live plan identifies P1-G as Barry’s decision. The P1-S2 work order marks the limits of its earlier claims. The Foundation still contains Barry’s purpose, and both agent entries still direct the agent to invoke the shared procedure. The decision ledger records the earlier P0-G release. Barry has yet to choose a P1-G outcome.

## Decision for Barry

The reviewer recommends keeping P1 open for revision. First, repair the shared-entry, work-ID and diagram checks. Barry also needs to choose whether native edits must wait for a host-enforced check before initialization, or whether running the starter may be an operator rule. If mechanical enforcement is required, test a supported launch or pre-edit integration with a writable positive control and a pre-setup refusal. A signed-in Claude session is needed for equivalent native Claude evidence. The next phase awaits Barry’s decision.

On recheck, the same reviewer matched all nine tide-pilot files and all eight seed-pilot files to the saved hashes. It confirmed the chronology of the configured Codex session, the unexecuted retry and the Claude sign-in result. Its final recommendation remains **Revise**.

## Owner clarification after the review

Barry clarified how a whole working window transfers and how much work belongs in one chat. The [decision ledger](../../../DECISIONS.md#working-windows) records his two choices as D-026 and D-027. He has received the startup findings and his P1-G decision is still pending.

The README, both agent entries, the live plan, and the shared checkpoint rules were updated for the transfer. The handoff record now links to the completed review. The Foundation still expresses Barry’s purpose. The architecture and its diagram still describe the implemented briefing and readiness paths and identify chat orchestration as future work.

## Owner decision

Barry chose **Revise**. D-028 releases P1-S3 to repair the three checks and P1-S4 to test the same first edit before and after startup in Codex. The plan and ledger now record that scope. The Foundation, both entries, README, architecture and diagram continue to describe the purpose and observed implementation at this checkpoint. [Current assignment](../../../CURRENT_PLAN.md#authority-and-current-position) · [Decision](../../../DECISIONS.md#startup-review-revision)

## Results returned for the next decision

P1-S3 closed the three reproduced false passes. P1-S4 demonstrated a readiness-dependent decline, a successful write, and a decline after damaging an otherwise initialized project, on the tested native Codex approval path. The original reviewer assessed the earlier revision. Barry’s next decision concerns whether to bring the tested control into his normal Codex startup. [Checked validators](../P1-S3/001-readiness-checks.md) · [Observed Codex results](../P1-S4/001-codex-first-edit.md)
