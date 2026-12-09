# Project Standing Orders — system architecture

## Current implementation

The checkout contains a written workflow. The two agent entry files lead to the same plan, ledger, and operating rules. The person or agent doing the work reads those records and applies the checks. The [current plan](CURRENT_PLAN.md#authority-and-current-position) identifies the assignment and authorized Git destination. At a checked step, the agent compares the commit with the destination branch and links the verified revision in the report to Barry.

| Project question | Where the answer lives |
|---|---|
| What does Barry want the project to accomplish? | Barry supplies the [Foundation](FOUNDATION.md). The [README](README.md) orients both readers. |
| What can the agent do next, and where must it stop? | The [current plan](CURRENT_PLAN.md#authority-and-current-position) owns the authorized action and stop point. |
| Who made a consequential choice, and why? | The [decision ledger](DECISIONS.md) records authority and points back to the source. Detailed observations stay with the work that produced them. |
| What happens when the record needs attention? | Both agent entry files point to the [fixed triggers and owner reports](docs/checkpoints-and-reports.md). The agent accounts for the seven root documents, the diagram, and affected supporting material. |

## Project flow

This diagram shows the written procedure during manual setup. A missing Foundation blocks product coding. The plan can still authorize work on the documents needed to resolve that gap.

```mermaid
flowchart TD
    entry["Read the README and the applicable agent instructions"] --> scope["Check the Foundation, current plan and relevant decisions"]
    scope -->|Work is authorized| work["Work within the named step and its stop point"]
    scope -->|Owner input is needed| report["Give Barry a summary and proposed next steps"]
    work -->|Decision, step completion or weakened verified claim| review["Review the seven documents and the diagram"]
    review --> record["Update affected records and link the evidence"]
    record -->|Step finished or owner input needed| report
    record -->|Authorized work continues| scope
    report -->|When the plan permits more work| scope
```

The arrows back to the Foundation and plan are deliberate. On returning from a checkpoint, the agent rereads the current documents and checks the proposed action against its assignment, even within the same chat. When a required item is blocked, the agent records who can resolve it and what evidence is needed. The work that depends on it waits. [Checkpoint rules](docs/checkpoints-and-reports.md#rereading-the-project-documents)

## Planned automation

The intended `START_PROJECT.md` locates one shared `standing-orders.ps1`. That script will check readiness, step closure, and handoff records. The build plan calls for testing the first-edit guard in each supported agent and observing an actual fresh-chat review. For now, the manual record shows what the agent inspected and where it stopped. [Build order and acceptance](CURRENT_PLAN.md#build-order-and-acceptance)
