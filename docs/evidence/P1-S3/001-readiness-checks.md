# P1-S3 — Revise startup checks

Run `pwsh -NoProfile -File tests/startup.ps1` from the prepared framework checkout. The Windows fixture creates disposable projects and invokes the public PowerShell commands in separate processes.

| Check | Before the fix | After the fix |
|---|---|---|
| Agent entries | Readiness accepted an omitted decision trigger. The earlier review also observed missing naming, reporting and pre-edit instructions passing. | Removing each of the three fixed triggers, naming instruction, owner report, or pre-edit instruction from either entry is refused by readiness and repeat setup. A changed briefing command is refused. A Claude-specific addition and reworded report instruction pass and survive repeat setup byte-for-byte. |
| Current step | A well-shaped ID absent from the roadmap passed. | An absent ID, a different title, a duplicate registration, and a registration appearing only inside a code sample are refused. |
| Project diagram | Readiness accepted broken Mermaid inside the expected Markdown fence and in a linked HTML diagram. | The actual parser rejects the malformed diagrams. The valid linked diagram passes with its project script left inert. |

The original four startup cases passed before revision. With the new regression groups and the old implementation, five of nine groups passed. The revised suite passed all nine groups, including a negated reporting instruction and an unclosed diagram fence. Both already-initialized named pilot checkouts also passed the revised readiness command with their existing entries and project-specific assignments. [Initial gate evidence](../P1-G/003-startup-review.md)

**Limits.** The entry validator checks explicit instructions and their shared command. Semantic consistency across arbitrary prose still needs review. Successful parsing establishes Mermaid syntax. For a linked non-Mermaid visual the check recognizes its HTML or SVG structure. A person or agent must still check what the visual shows. [Mermaid syntax validation](https://mermaid.js.org/config/usage.html#syntax-validation-without-rendering)

**Documentation review.** README and starter document the shared installation. Architecture and diagram show the stronger checks, and the naming instructions give the accepted registration forms. Both agent entries invoke that same framework. The Foundation continues to express the owner’s purpose. The ledger distinguishes Barry’s revision scope from the delegated parser choice.
