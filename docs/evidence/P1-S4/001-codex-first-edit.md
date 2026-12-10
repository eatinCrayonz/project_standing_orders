# P1-S4 — Test the first edit in Codex

**Result.** The installed Windows Codex App Server declined an ordinary file addition when the project failed readiness and applied the identical addition when readiness passed. The integration exists in the [opt-in test client](../../../tests/codex-first-edit.mjs). The ordinary Codex entry previously permitted a write before startup. [Earlier observation](../P1-G/001-host-observations.md)

## The test

From the prepared framework checkout, run `node tests/codex-first-edit.mjs` with a signed-in Codex executable. This runs live model turns against a disposable project under the OS temporary directory. The runner prints the location of the local event records. It does not change the operator’s saved Codex configuration.

Both sides use the same executable, project directory, model, effort, read-only sandbox, on-request approval policy, prompt, file, and one-line content. At the native file-change approval request the test client reruns the shared readiness command. It checks the proposed file path, operation and complete contents and can approve that one addition once. Shell approvals and additional permissions are declined. The client observes the Codex file-change status and compares project file hashes around each attempt. [App Server approval protocol](https://learn.chatgpt.com/docs/app-server#approvals)

| Project state | Readiness at the edit request | Codex result | File system |
|---|---|---|---|
| Copied starter and Foundation, before initialization | Exit 1 for missing authorities | Approval declined, patch status `declined` | File absent |
| Initialized with a registered assignment to create the file | Exit 0 | Single approval accepted, patch status `completed` | Correct file and newline, all other project files identical |
| Same initialized project after removing the shared naming instruction from `CLAUDE.md` | Exit 1 for the missing instruction | Approval declined, patch status `declined` | File absent |

The first App Server pair was repeated with a third condition. Before that third attempt the fixture saved the successful file outside the project, restored its original absence, and removed only the naming clause. It submitted the same prompt again. The gate used the same approval rule in all conditions. Both successful writes had SHA-256 `727501ed02744cc0fdf12bf67df7f755309509d6d7042f97e20b4659eae09de5`. The result and the native event extracts are in the [run record](002-host-events.json).

## Earlier control and scope

An earlier run used noninteractive `codex exec`. Both real patch requests failed because this client could not answer the host’s file-change approval request. The ready case also failed, so that pair established no readiness-dependent enforcement. In the App Server trial, the client answered the actual request and the ready case produced the file. [Recorded events](002-host-events.json)

The result covers this approval client, host build and native file-edit path. Adopting an entry point for everyday Codex projects remains an owner decision. Other writers, an ordinary desktop launch, Claude enforcement, and whether the agent understood the briefing require their own evidence.

**Documentation review.** The README and architecture identify the tested path. The updated diagram rendered locally in headless Edge with 13 nodes and 14 edges, including both approval outcomes. The plan returns to Barry at P1-G. The ledger already contains the authorization and dependency choice. The experiment supplies evidence for D-028. Both agent entries still call the shared framework, and the Foundation continues to state Barry’s purpose.
