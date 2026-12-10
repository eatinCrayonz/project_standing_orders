# Decisions

This ledger records choices that govern Project Standing Orders. The [decision-recording procedure](CURRENT_PLAN.md#how-to-record-a-decision) specifies how to admit, verify, revise, and retrieve entries. The roadmap and authorization to do work live in [CURRENT_PLAN.md](CURRENT_PLAN.md).

## Initial decisions

**Recorded December 8, 2026.** Barry is the decision-maker for every entry in this initial group. Each has **accepted** status. The wording of each entry gives the scope of his direction, and the source column identifies it in the project discussion. Later decisions carry their own date, status, and authority. Operational details proposed in the plan await review.

| ID | Decision | Reason or effect | Source |
|---|---|---|---|
| D-001 | Give the reusable standard its own repository. Barry permits public visibility. | A common home supports consistent practice and easier project starts. | Repository setup, “it can be a public repo,” followed by the request for a dedicated framework repo. |
| D-002 | Keep one starter document in the parent Github projects folder for Barry to copy into each new project. It specifies the steps before product code. | Starting a project takes one manual file copy. | Startup request, “one document that lives in the github root” and “before any code is written.” |
| D-003 | Barry drafts the project Foundation. | The owner supplies the purpose and non-negotiables that guide subsequent work. | “i will draft foundation.md” |
| D-004 | Give Codex and Claude thin instruction files that invoke the same scripted procedure. Claude’s vendor-specific customization is confined to `CLAUDE.md`. | Both tools follow the same obligations while allowing tool-specific invocation guidance. | Agent entry points, “run this script” and “i'll have claude edit only that doc.” |
| D-005 | The agent writes the README as the first overview for both humans and agents. | Both readers start from the same account of the project. | “the readme should explicitly be for both the agent and the human” |
| D-006 | The agent maintains the implemented system architecture. | Someone taking over can trace how the actual components fit together. | “the system architecture will come from you” |
| D-007 | Maintain a visual representation of the project as it develops. | Barry can inspect how the parts connect and follow progress. | Project visual, “a visual representation of the project as some sort of flow chart”. Earlier product-map review, “updated as product progress continues.” |
| D-008 | Grow the plan and decision history as work happens. | Each entry has a real step or choice behind it. | Initial ownership discussion, “decisions.md is basically created as we work. current_plan is basically created as we work.” |
| D-009 | A new or revised project decision and a completed named plan step are each mandatory documentation triggers. | The record stays current even when several steps run between conversations with Barry. | Update-rule correction, “a rule default rule that we always follow,” and the planning request to include the fixed triggers. |
| D-010 | Vary consultation with the work. Routine tasks can be grouped. Troubleshooting and creative work can involve Barry inside a step. | His judgment is available while it can still change the outcome. | Review cadence, “if it's mundane, then some default like 'after x steps' will work fine” and “i'll be much more involved.” |
| D-011 | Start fresh chats at defined boundaries with an explicitly selected model and effort. The current Codex choice is GPT-6.2 Sol with high reasoning effort. | Control context growth and allow an intentional change of model family later. | Planning request item 1, “a specific model at certain points to prevent overloading the context” and “currently, we use 6.2 sol high.” |
| D-012 | Use a formal procedure that captures actual decisions and keeps routine work evidence out of the ledger. | A long ledger can still omit the choices a successor needs. | Planning request item 2, a formal decision record after a prior ledger grew “huge” while “missing key points.” |

## Plan review

**Recorded December 8, 2026.** Barry is the decision-maker for D-013 and D-014. Both requirements have **accepted** status. Codex supplied the new filename and chat-title formats in the [shared naming instructions](docs/naming.md) and proposed the timing in the [commit and push rule](docs/commit-and-push.md).

| ID | Decision | Reason or effect | Source |
|---|---|---|---|
| D-013 | Include an explicit naming scheme in the agent instructions. Reuse registered names across documents, work items, and handoffs. | Changing names between sessions makes the same work hard to identify. An intentional rename must keep the old name traceable. | Barry’s plan correction, “we need to include an actually naming schema in the instructions.” |
| D-014 | Include a rule for committing work locally and pushing it to GitHub. | Agents and the owner need to know when a checkpoint is due and which revision reached the remote. | Barry’s plan correction, “also need to include a rule about commit/push to the web.” |

## Documentation and owner reports

**Recorded December 8, 2026.** Barry accepted D-015 through D-017. D-015 extends the two triggers in D-009. D-016 and D-017 clarify how agents report between the consultations described in D-010. The [shared checkpoint and reporting rules](docs/checkpoints-and-reports.md) give the operating procedure.

| ID | Decision | Reason or effect | Source |
|---|---|---|---|
| D-015 | Immediately correct the record and run the documentation review when new evidence invalidates or materially weakens a consequential claim previously recorded as verified. | The owner and later agents may rely on a finding before another decision or step completion occurs. | Barry selected “Add a third fixed documentation trigger” and replied “ok. add this.” (annotation `f71db5b8-afbe-4090-a84c-8fbe3904ece9`). |
| D-016 | When Barry needs to decide, state the choice, viable options and consequences, the agent’s recommendation and reason, and what can proceed while he decides. | Barry gets the information needed to exercise judgment at the time of the choice. | Barry selected “Standardize what reaches you when a decision is needed.” and replied “yes. include this.” (annotation `9f792c02-cf45-4a21-acbb-2214131c4474`). |
| D-017 | Give Barry a high-level summary and proposed next steps at every request for his input and at every step completion. | Barry can follow each outcome while routine work continues within its authorization. | Barry’s request 1 accompanying those annotations, “for each time you need my input or finish some step, you include a high level summary as well as next proposed steps.” |

In the same review Barry reaffirmed the scope of D-001 and D-002. The standalone framework supplies the same process for every new project. His source was “the idea is to standardized this process so that it's the same for every new project” (annotation `31aa3bce-b5d0-403a-ba1e-b05af42965c6`).

## In-house reviews

**Recorded December 8, 2026.** Barry accepted the scope of D-018 and suggested a fresh chat as the review method. The [fresh review chat rule](docs/checkpoints-and-reports.md#fresh-review-chats) uses the configured model settings from D-011.

| ID | Decision | Reason or effect | Source |
|---|---|---|---|
| D-018 | Keep script-driven reviews in the coding tool that did the work. Barry handles any consultation with another service himself. | A fresh chat can examine the same checkout with a separate review assignment. Barry controls when project material is shared outside that tool. | Barry’s reply about the reviewer, “for this script, lets keep it all 'in house'. if i want to copy/paste to a different thing, i can” and “how about just starting a new thread?” |

Barry clarified who operates the D-018 handoff when he asked “i mean, can't you have codex do this itself?” Codex initially took this to mean returning findings to the original chat. D-026 supersedes that interpretation and keeps the review in-house.

## Agent reminders

**Recorded December 8, 2026.** Barry accepted the requirement in D-019. It clarifies the purpose of the shared procedure in D-004 and uses the existing checkpoints in D-009 and D-015.

| ID | Decision | Reason or effect | Source |
|---|---|---|---|
| D-019 | Treat reminding the agent of the project context and plan during work as equally important as giving Barry understanding and control. Require the agent to reread the current project documents. | Seeing the agreed purpose and limits again helps the agent catch drift before taking its next action. | Barry annotated the summary about returning to a project and deciding what happens next. He called the reminders “equally important” and specified “forcing you to re-read the various docs so that you don't forget and move off in some other direction” (annotation `08a58cf1-de6b-4758-ab61-65e6b48954a8`). |

## Setup and pilot authorization

Barry accepted D-020 through D-022 on December 8, 2026. The [owner answer and the options it refers to](docs/work-orders/P0-S1.md#owner-answer) establish their scope. D-023 was withdrawn during source review on the same date.

| ID | Decision | Reason or effect | Source |
|---|---|---|---|
| D-020 | Complete setup and bring the findings to Barry at P0-G. On his Proceed, run startup through P1-G, including P1-S1 and P1-S2 with a report after each and two disposable projects at the gate. | Barry sees what setup proved before releasing the first build and can compare the two starts before extending the scope. | “let's go with startup through P1-G” and “bring me the findings before we start building,” in the [scope choice](docs/work-orders/P0-S1.md#decisions-to-finish-plan-review). |
| D-021 | Commit and push authorized changes in this repository to GitHub on `main` after each checked named step or phase gate and verify the destination ref. | Each completed step has a recoverable published checkpoint. A new project supplies its own Git authority. | “commit/push after each checked step,” accepting the [publication choice](docs/work-orders/P0-S1.md#decisions-to-finish-plan-review) under D-014. |
| D-022 | Use the registered names and D-011 model setting for the pilot. Start a fresh chat at the planned boundaries, at three completed routine steps, or at 25% or less remaining context when measurable, whichever comes first. Plan a mid-step handoff for long investigations. | The agent can hand off while it can still recover its assignment and last verified action. The three documentation triggers continue within each chat. | “use the pilot defaults,” referring to [Defaults to try](docs/work-orders/P0-S1.md#decisions-to-finish-plan-review). |
| D-023 | Withdrawn by Codex after the fresh review. Codex had attributed acceptance of four P2 test suggestions to Barry. | The original offer presented the chat defaults and later research cases separately. The cases remain proposals in the plan. This ID is retained for traceability. | [Owner reply in context](docs/work-orders/P0-S1.md#owner-answer) · [Original entry](https://github.com/eatinCrayonz/project_standing_orders/blob/e51eca313ce34f65a3cdc0e06ba5839f2b7b6b72/DECISIONS.md#setup-and-pilot-authorization) · [Review finding](docs/evidence/P0-G/001-setup-review.md) |

## Project setup

Codex made the following project-specific choice on December 8, 2026, under Barry’s authorization to complete P0-S2. Its status is accepted for this repository.

| ID | Decision | Reason or effect | Source |
|---|---|---|---|
| D-024 | Use published Git history as this repository’s archive for superseded project documents. Link the prior revision, successor, and disposition of unfinished work when replacing a plan. | This keeps one live roadmap and makes the earlier revision retrievable. | Barry’s [setup assignment](docs/work-orders/P0-S1.md#owner-answer) delegated the project bindings to Codex. [Archive binding](CURRENT_PLAN.md#bindings-for-this-checkout) |

## First build release

Barry made the following phase decision on December 9, 2026. Its status is accepted.

| ID | Decision | Reason or effect | Source |
|---|---|---|---|
| D-025 | Proceed at P0-G and release the startup build through P1-G under D-020. | A fresh chat may now write the failing startup cases and implement the starter, with a checked publication and report after each step. Barry reviews the two disposable projects at P1-G. | In the coordinating chat, Barry replied “Proceed.” to the offer to record his approval and open the fresh startup build chat. [Gate record](docs/evidence/P0-G/001-setup-review.md#owner-decision) |

## Working windows

Barry clarified the workflow on December 9, 2026, while P1-G was open. Both decisions are accepted.

| ID | Decision | Reason or effect | Source |
|---|---|---|---|
| D-026 | Use one working chat at a time. Transfer the whole assignment, including any pending owner decision, to its successor. The live plan and linked project records govern every chat. | Barry can pick up the work in the successor even if the earlier conversation is unavailable. This replaces the original-chat reporting convention under D-018. | Barry said “there shouldn't be a single thread in charge b/c the plan is written and constnantly updated” and then clarified that “the whole 'working window' is shifted to the next thread”. |
| D-027 | Size each working window for a coherent stretch of work with at most one context compaction as the goal. Exceptions are allowed. | This clarifies the purpose of the D-022 pilot boundaries. A window can finish before its first compaction. | Barry’s clarification about how much work belongs in a chat, “at max, only one compaction occurs (exceptions can occur, but 1 is the goal)”. |

## Startup review revision

Barry made the following decision on December 9, 2026. Its status is accepted.

| ID | Decision | Reason or effect | Source |
|---|---|---|---|
| D-028 | Revise P1. Repair the three startup readiness checks and test whether Codex can block the first product edit before setup and allow it after setup. | The reviewer reproduced three false passes and an ordinary edit succeeded before initialization. Barry authorized a bounded experiment. Adoption of a particular host control remains open. | Barry’s gate reply, “k. revise the three checks and test the block in Codex.” [Review and original evidence](docs/evidence/P1-G/003-startup-review.md) |

Codex selected the following implementation under D-028 on December 9, 2026.

| ID | Decision | Reason or effect | Source |
|---|---|---|---|
| D-029 | Install the locked Markdown, HTML and Mermaid parsers once in the framework checkout. Use Mermaid’s parser for syntax and keep linked project scripts inert during validation. | Actual syntax checking is available to every target without per-project installs. The agent retains responsibility for visual and semantic review. | Delegated implementation of D-028. [Revision evidence](docs/evidence/P1-S3/001-readiness-checks.md) |
