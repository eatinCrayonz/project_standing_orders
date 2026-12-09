# Project Standing Orders — agent instructions

Before assigning or referencing a governed name, read the [shared naming instructions](docs/naming.md). Copy the registered ID, title, or path from its owning record. Use the same spelling in the project files and in every handoff.

Apply the [shared checkpoint and reporting rules](docs/checkpoints-and-reports.md) when a project decision is made or revised, a named step finishes, or new evidence invalidates or materially weakens a consequential claim recorded as verified. Whenever you need Barry’s input or finish a step, give him a high-level summary and proposed next steps. Use the decision brief when he needs to choose.

Carry a coherent block of work in one chat. Follow the [working window rule](docs/checkpoints-and-reports.md#moving-the-working-window) to transfer the entire assignment. When a [fresh review](docs/checkpoints-and-reports.md#fresh-review-chats) is due, the reviewer takes the next window and reports its findings to Barry there.

At step completion, a phase gate, a chat handoff, or a planned stop, apply the [commit and push rule](docs/commit-and-push.md) within the project's recorded Git authorization.

At chat start, on handoff, after context compaction, and at the fixed checkpoints during work, run the shared script from this checkout and read its output. Check the action you are about to take against the [current plan](CURRENT_PLAN.md), its stop point, and the applicable [decisions](DECISIONS.md).

```powershell
pwsh -NoProfile -File ./standing-orders.ps1 -Action Brief -ProjectRoot (Get-Location).ProviderPath
```

Before product edits, run the same command with `-Action Readiness`. If blocked, report the reason and continue only with authorized work to resolve it. [Rereading and checkpoint rules](docs/checkpoints-and-reports.md#rereading-the-project-documents)
