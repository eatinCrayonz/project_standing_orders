# Naming instructions

Use this standard for names issued by Project Standing Orders. Before creating a name, look it up in its owning record. Reuse the exact spelling, case, punctuation, and ID in documents, commands, links, diagram labels, and chat handoffs. The plan owns phase and step titles. The decision ledger owns decision IDs.

## Fixed names

| Item | Exact path or pattern | Example |
|---|---|---|
| New project folder and repository | One lowercase ASCII project key in `snake_case`. Start with a letter. Use letters, digits, and single underscores between words. Register the key and the owner's exact project display name together in the current plan. Use the display name in prose. | `project_standing_orders` and `Project Standing Orders` |
| Seven root documents | `AGENTS.md`, `CLAUDE.md`, `FOUNDATION.md`, `README.md`, `SYSTEM_ARCHITECTURE.md`, `CURRENT_PLAN.md`, `DECISIONS.md` | `CURRENT_PLAN.md` |
| Copyable starter | `START_PROJECT.md` at the shared source, in the parent projects folder, and in the new project | `START_PROJECT.md` |
| Shared PowerShell script and settings | `standing-orders.ps1` and `standing-orders.json` in the framework root | `standing-orders.ps1` |
| Living diagram | `## Project flow` in `SYSTEM_ARCHITECTURE.md`. Embed the diagram there or link from that section to `docs/project-flow.html` for a standalone view. The README links to the section. | `SYSTEM_ARCHITECTURE.md#project-flow` |
| Phase | `P<phase>` | `P0`, `P12` |
| Step | `P<phase>-S<step>` | `P2-S1` |
| Phase gate | `P<phase>-G` | `P2-G` |
| Decision | `D-<number>`, padded to a minimum of three digits | `D-001`, `D-013`, `D-1000` |
| Supporting work order, when needed | `docs/work-orders/<step-id>.md` | `docs/work-orders/P2-S1.md` |
| Saved evidence, when needed | `docs/evidence/<work-id>/<number>-<label>.<ext>` | `docs/evidence/P2-S1/001-omitted-decision.txt` |
| Saved handoff brief, when needed | `docs/handoffs/<incoming-work-id>/<chat-number>.md` | `docs/handoffs/P2-S1/C02.md` |
| Framework-created chat title | `<project-key> <incoming-work-id> <chat-number> — <exact plan title>` | `project_standing_orders P2-S1 C02 — Record decisions` |

Paths in documentation use `/`. The fixed names reserve the spellings for their corresponding deliverables. Create a file only when the work calls for it.

## Assigning and reusing names

- **Numbers.** Phase numbers start at 0. Step numbers start at 1 within a phase. Both use ordinary decimal digits without leading zeroes. A work ID is the registered step or phase-gate ID. Decision numbers start at 1 across the project. Evidence numbers start at 1 within a work ID and use at least three digits. Chat numbers start at `C01` within the incoming work ID and use at least two digits. Use exactly the necessary padding, expanding naturally past `999` or `C99`.
- **Allocation.** Within each numbering scope, take the next number above the highest already issued, including pending and retired records. An interrupted retry reuses its reservation. Preserve every existing ID when work is inserted, reordered, deferred, or superseded. Execution order comes from the plan.
- **Titles.** Register one short sentence-case title with each plan ID. For example, write `P2-S1 — Record decisions` and carry *Record decisions* verbatim into handoffs. A group chat uses its first authorized item. A fresh chat resuming that item keeps the ID and title and advances the chat number. A retry of the same launch keeps the same chat number. The host’s chat ID and the selected model and effort are separate handoff fields.
- **File labels.** Use short lowercase ASCII words or digits separated by single hyphens for `<label>` and a lowercase extension matching the saved format. Use the same word style for other new supporting documents, as in `docs/naming.md`. Keep the registered case of IDs inside paths. Use the original path whenever referring back to an issued artifact.
- **Established project names.** When adopting an existing project, record its actual key and existing work IDs, titles, and paths. Preserve their spelling, including historical forms such as `Step 10-I`. Resolve conflicting names for a required root role with the owner. For product concepts and code, reuse the term in its owning contract and follow the project’s established language conventions.
- **Renames.** Issued work and decision IDs stay with their original records. To change a title, path, or naming convention, record a decision identifying the old name, the new name, the reason, and its scope. Update active references together and keep the old name traceable in history. Introduce a recurring new naming pattern once in its owning instructions.

## Checking names

Register work in the roadmap as a bullet such as `- **P0-S1** — **Inspect sample records**. Inspect three records.`, a Markdown heading containing `P0-S1 — Inspect sample records`, or an ID and Title table. Use the same ID and exact title in the current-step field. The startup check counts registrations in the rendered Markdown structure and ignores code examples.

Compare actual directory entries case-sensitively, including on Windows. Check definitions and references against the plan and ledger. Reject alternate spellings such as `CURRENT-PLAN.md`, `P02-S01`, and `D-13`, duplicate or reused IDs, and a handoff that paraphrases the registered title. If a conflicting path already exists, report both spellings before writing. The startup, documentation, and handoff checks use this same table.
