# Documentation checkpoints and owner reports

## Rereading the project documents

At chat start, on handoff, and after context compaction, read the current Foundation, plan, applicable decisions, and governing work order from the project checkout. Check the branch, current commit, and unfinished changes against the plan. Return to the sources at the fixed checkpoints below, even during the same chat and even when the files have stayed the same. Before continuing, check the next action against the project's purpose, current assignment, and stop point.

During manual setup the agent opens the files directly. In a configured project, run the briefing command in its agent entry file to bring the current text into the working agent’s context. A list of paths or a previous chat summary leaves the reread outstanding. The script emits the text and identifies its source versions. Whether the agent applied it is visible in what the agent does next. Automated step closure is a later roadmap item.

## Moving the working window

Keep one working chat at a time for the project. Use it for a coherent group of authorized steps or a bounded part of a long investigation. Aim for **at most one context compaction per chat**. Hand off earlier at a natural stopping point or a boundary in the plan. After the first observed compaction, reread the records and choose a safe handoff point before a second is likely. If a second occurs, record the reason for the exception if known and transfer at the next safe point. Where the host gives no reliable context reading, use the planned boundaries.

Before transfer, bring `CURRENT_PLAN.md` up to date. The plan and its linked evidence and handoff brief must let a fresh agent recover what was checked, what is still open, any local-only changes, any decision Barry owes, the next authorized action, and where to stop. The incoming chat takes over the whole assignment, including the conversation with Barry. The outgoing chat's work ends at transfer. Barry can continue in the successor even if the earlier conversation is unavailable.

## Fixed documentation triggers

| When this happens | What the agent does immediately |
|---|---|
| A project decision is made or revised | Record the choice, its scope, who made it, and its source in `DECISIONS.md`. Link a revised choice to the entry it supersedes. Review the documents even if the step is still open. |
| A named plan step completes | Record the result, evidence and limitations, next authorized action, and stop point in `CURRENT_PLAN.md`. Reconcile the step’s decisions against the ledger before closing the step. |
| New evidence invalidates or materially weakens a consequential claim previously recorded as verified | Correct the claim in the document that owns it. Identify the earlier claim, the new evidence, and what can now be supported. Mark any dependent check, step, or planned action that needs rechecking before anyone relies on it again. Preserve the earlier evidence with the work. |

At each trigger reread all seven root documents, review the living diagram, and read affected supporting material. For each item record `updated` with a change reference, `reviewed — still accurate` with a specific reason, or `blocked` with the missing fact, owner, and resolution condition. One review may cover simultaneous events if it identifies each one.

For example, if a check recorded as a live integration test used a local fixture, update the claim to “The local fixture passed. Live behavior is unverified.” Correct it as soon as that evidence is discovered, even between steps. If Barry received the earlier result and could act on it, send him the correction. A correction belongs in the decision ledger only if someone also makes or revises a decision.

## Fresh review chats

When a fresh review is the next authorized assignment, make the reviewer the next working chat. The outgoing agent prepares the assignment and evidence and hands it over in the same tool and checkout using the registered title, model, and reasoning effort. The reviewer assesses the work independently and leaves the product under review untouched. Barry handles any outside consultation.

Give the reviewer Barry’s original instructions, the relevant Foundation constraints and authorized scope, the actual changes including uncommitted work, and the raw check results. Have the reviewer form its assessment from this evidence before showing it the author’s conclusions.

The review assignment includes recording the findings with the evidence, updating the live plan, and giving Barry the high-level summary and proposed next steps in the current working chat. Surface any disagreement, missing proof, scope issue, or decision he needs to make. Barry decides the gate outcome. If the handoff is queued or interrupted, keep its reservation and status with the handoff brief. Check that record before retrying so the same review is resumed once. If a host limitation requires Barry to act, explain the specific blocker and supply what he needs.

## Owner reports

Send Barry a short update in the conversation **every time you ask for his input and every time you finish a work step**. If you finish a step and need his input at the same time, one message covers both.

- **Summary** — State the outcome or present situation, why it matters, and any uncertainty that affects the next action. Use the step’s registered ID and title when available. Link to detailed evidence when useful.
- **Input needed** — When asking for a fact or observation, say exactly what you need. When Barry must decide, state the choice, the viable options and their consequences, and your recommendation with its reason.
- **Proposed next steps** — Put the next concrete action first. Say what can proceed under existing authorization while Barry considers a question and what depends on his answer. When the work is finished, say that no further action is needed.

Send the report at each step boundary even when Barry has authorized several routine steps together. Continue with the next already-authorized action. Pause where his input is needed to proceed.
