# Project Standing Orders — system architecture

## Current implementation

The [starter](START_PROJECT.md) points to `standing-orders.ps1` and `standing-orders.json` in the framework checkout. The script checks the physical target, registered file names, existing authorities, and Git state at startup. It uses the owner’s Foundation and confirmed facts to create missing initial records for a new project. The two agent entries use the same script to read the actual plan, ledger, diagram, and shared rules.

| Project question | Where the answer lives |
|---|---|
| What does Barry want the project to accomplish? | Barry supplies the [Foundation](FOUNDATION.md). The [README](README.md) orients both readers. |
| What can the agent do next, and where must it stop? | The [current plan](CURRENT_PLAN.md#authority-and-current-position) owns the authorized action and stop point. |
| Who made a consequential choice, and why? | The [decision ledger](DECISIONS.md) records authority and points back to the source. Detailed observations stay with the work that produced them. |
| What happens when the record needs attention? | Both agent entry files point to the [fixed triggers and owner reports](docs/checkpoints-and-reports.md). The agent accounts for the seven root documents, the diagram, and affected supporting material. |

## Project flow

The script owns the startup and readiness commands. The agent reads their results and checks what the current plan allows. At a documentation trigger, the agent reviews all seven authorities and the diagram again.

```mermaid
flowchart TD
    starter["Copy the starter and supply the Foundation"] --> init["Initialize the project's records"]
    init -->|Startup block| report["Report the outcome and proposed next action"]
    init -->|Records ready| brief["Present current records and shared rules"]
    entry["Open Codex or Claude in the project"] -->|Run the project entry| brief
    entry -.->|Observed in Codex before setup| early["Native edit writes a file"]
    pilot["First edit in the Codex pilot"] --> approval{"Does current Readiness pass at patch approval?"}
    approval -->|Fail| denied["Codex declines the edit"]
    approval -->|Pass for the requested file| written["Codex applies the one approved addition"]
    brief --> ready{"Entries, registered step, diagram and owner scope checked?"}
    ready -->|Yes| work["Work within the named step and stop point"]
    ready -->|Block| report
    work -->|Documentation trigger| review["Reread records and review the diagram"]
    review -->|Step finished or owner input needed| report
    review -->|Authorized work continues| brief
```

The arrows back to the Foundation and plan are deliberate. On returning from a checkpoint, the agent rereads the current documents and checks the proposed action against its assignment, even within the same chat. When a required item is blocked, the agent records who can resolve it and what evidence is needed. The work that depends on it waits. [Checkpoint rules](docs/checkpoints-and-reports.md#rereading-the-project-documents)

## Enforcement and planned automation

`Brief` presents the current text and identifies it by a fingerprint. Successful `Readiness` calls present the same text and can reject an earlier fingerprint if a record has changed. The generated entries resolve the current checkout and check its project key against the plan. One native Codex edit succeeded before initialization. Claude Code required sign-in before reaching an edit. [Host observations](docs/evidence/P1-G/001-host-observations.md)

`Initialize` and `Readiness` call a local Node validator in the framework checkout. It checks both entries’ shared briefing command and required instruction text, resolves the step ID and title against one roadmap registration, and parses the Mermaid source in the project-flow section or its linked HTML. Linked HTML is inspected with project scripts disabled. Other HTML visuals receive a structural check. The agent still reviews the rendered visual and its agreement with the actual system. These checks also run before a first initialization writes files and when setup repeats. [Revision evidence](docs/evidence/P1-S3/001-readiness-checks.md)

Scripted step closure, publication, and chat orchestration are later roadmap items. [Build order and acceptance](CURRENT_PLAN.md#build-order-and-acceptance)

The opt-in Codex experiment runs a client of the installed App Server. When Codex requests file-change approval, the client checks the exact proposed addition and runs the shared `Readiness` command. It can decline the request or approve that one patch. The executable used the same read-only sandbox and on-request approval policy in both conditions. Normal project entry still relies on the agent to invoke the script. [Codex edit evidence](docs/evidence/P1-S4/001-codex-first-edit.md)
