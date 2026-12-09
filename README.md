# Project Standing Orders

The same project records serve two equally important purposes.

- **For Barry, understanding and control.** See what has been built, what evidence supports it, what is still uncertain, and which choices are yours to make while the alternatives are still open.
- **For the agent, recurring reminders of the assignment.** Reread the current project documents at fixed checkpoints, even in the same chat when the plan has stayed the same. Before taking the next action, check it against the agreed purpose, authorized work, and stop point.

## Using this checkout

During setup the agent opens the Markdown documents by hand. The planned PowerShell script will require the current text to be put back in front of the agent before a checkpoint can pass. The agent is responsible for applying what it read to its next action. [Rereading and checkpoint rules](docs/checkpoints-and-reports.md#rereading-the-project-documents)

- To pick up work, read the **current step, next authorized action, and stop point** together. They determine what can happen in this checkout. [Current plan](CURRENT_PLAN.md#authority-and-current-position)
- For the purpose in Barry’s own words, read the Foundation. To trace a particular choice, use the decision ID and its source. [Foundation](FOUNDATION.md) · [Decision ledger](DECISIONS.md)
- To see how work moves from an instruction to a reported result, follow the diagram. [Project flow](SYSTEM_ARCHITECTURE.md#project-flow)
- For a coding agent, start with the entry file for the tool in use. Both lead to the same rules for naming, reviewing records, reporting to Barry, and publishing checked work. [Codex instructions](AGENTS.md) · [Claude instructions](CLAUDE.md)

## Starting another project

The intended setup is one copy of `START_PROJECT.md` in a new project folder and a Foundation supplied by Barry. The first build phase will exercise that setup in disposable projects. The plan also describes how an existing project can adopt the rules while preserving its history. [Startup and adoption](CURRENT_PLAN.md#starting-a-project-and-starting-work)
