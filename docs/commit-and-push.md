# When to commit and push

During project setup, record in `CURRENT_PLAN.md` which work the owner authorizes for local commits. For pushes, record the authorized GitHub repository, destination branch, and cadence. A standing instruction covers every checkpoint within its scope. The owner can also authorize local commits only or request an individual push. Preserve an existing project's Git policy when adopting the framework.

## Checkpoints

| Event | Default action within the recorded authorization |
|---|---|
| A named plan step or phase gate completes | Once its acceptance criteria and documentation review pass, commit the work and its records together, then push to the authorized branch. A documentation-only step qualifies. |
| A decision is made or a verified claim needs correction during unfinished work | Update the owning document immediately. Include the change in the next completed Git checkpoint. An explicit request can move a documentation commit or push earlier. |
| A chat hands off or work stops | Check whether each due commit reached the remote, even if the working tree is clean. Finish any authorized pending push. Identify unfinished edits and their checkout in the handoff. |

## How to verify a checkpoint

1. Inspect the checkout, branch, working-tree changes, and staged diff. Stage only the authorized changes. Preserve unrelated work, including hunks already staged by someone else. Review the exact patch to be committed and the checks that cover it.
2. Use the registered work ID in the commit message and describe the actual change. Capture the resulting commit ID. If the checkpoint has no new changes, check whether an existing commit is due for publication. For a local-only checkpoint, report the branch, commit if one exists, and checks here. Continue below for an authorized push.
3. Confirm the actual push destination and destination branch. Review the outgoing commits, including earlier local commits that the push would publish. Keep credentials, private evidence, and unrelated changes outside the published history. Use a normal push to the authorized branch and follow the project's branch protections.
4. Read the branch directly from the approved destination, for example with `git ls-remote --exit-code --refs <push-url> refs/heads/<branch>`. Compare its full commit ID with the intended commit. If another contributor has advanced the branch, fetch its current tip and verify that it contains the intended commit.
5. Include the checks, repository, branch, and verified GitHub commit link in the [owner report](checkpoints-and-reports.md#owner-reports). If the push is rejected or its outcome is uncertain, keep the local commit and report the push as pending with the specific reason. On retry, read the remote first and reuse the same commit. Any history rewrite requires separate authorization.
