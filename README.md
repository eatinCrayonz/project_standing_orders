# Project Standing Orders

The same project records serve two equally important purposes.

- **For Barry, understanding and control.** See what has been built, what evidence supports it, what is still uncertain, and which choices are yours to make while the alternatives are still open.
- **For the agent, recurring reminders of the assignment.** Reread the current project documents at fixed checkpoints, even in the same chat when the plan has stayed the same. Before taking the next action, check it against the agreed purpose, authorized work, and stop point.

## Using this checkout

During initial setup the agent opens the Markdown documents by hand. In a configured checkout, `standing-orders.ps1 -Action Brief` presents the current project text and shared rules. `-Action Readiness` checks for the required startup records and an active step before product work. The agent applies what it reads to its next action. [Rereading and checkpoint rules](docs/checkpoints-and-reports.md#rereading-the-project-documents)

In the ordinary Windows startup pilot, Codex wrote a file before initialization. In a separate pilot wired to Codex’s file-change approval, the same edit was declined before setup and succeeded afterward. That approval integration is a test client. Claude Code stopped at sign-in before attempting the edit. [Ordinary host behavior](docs/evidence/P1-G/001-host-observations.md) · [Codex approval trial](docs/evidence/P1-S4/001-codex-first-edit.md)

- Barry and the agent work in one chat at a time. Each chat carries a coherent stretch of work, aiming for at most one context compaction. At handoff, the agent updates the plan and the next chat takes over the whole assignment. Open the plan in this checkout to see the **current step, evidence, next authorized action, and stop point**. [Current plan](CURRENT_PLAN.md#authority-and-current-position) · [Working window rule](docs/checkpoints-and-reports.md#moving-the-working-window)
- For the purpose in Barry’s own words, read the Foundation. To trace a particular choice, use the decision ID and its source. [Foundation](FOUNDATION.md) · [Decision ledger](DECISIONS.md)
- To see how work moves from an instruction to a reported result, follow the diagram. [Project flow](SYSTEM_ARCHITECTURE.md#project-flow)
- For a coding agent, start with the entry file for the tool in use. Both lead to the same rules for naming, reviewing records, reporting to Barry, and publishing checked work. [Codex instructions](AGENTS.md) · [Claude instructions](CLAUDE.md)

## Starting another project

Install the validation dependencies once in this framework checkout with Node.js 22.12 or newer and `npm ci --ignore-scripts`. PowerShell 7 uses those local packages during initialization and readiness to check the agent instructions, look up the active step and title in the roadmap, and parse the project’s Mermaid source. The target project shares this installation.

Copy the [starter](START_PROJECT.md) into the new project folder and supply the owner’s Foundation. Open an agent in that folder and ask it to initialize the project from the starter. The new project’s entries use the shared PowerShell script from this checkout. Run `pwsh -NoProfile -File tests/startup.ps1` here for the focused startup checks. [Startup and adoption](CURRENT_PLAN.md#starting-a-project-and-starting-work)
