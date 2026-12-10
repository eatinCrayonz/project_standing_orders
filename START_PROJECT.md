# Start a project with Project Standing Orders

Copy this file into the new project folder. Open that folder in the coding agent and ask **Initialize this project from START_PROJECT.md.** Supply the owner’s Foundation in `FOUNDATION.md` or identify the exact owner-authored text to put there.

## Confirm the target and the assignment

Work from the copied starter’s folder. Confirm its absolute path, the actual filenames and existing work, and the Git state. Read the Foundation in full. If the Foundation is missing or unclear in a way that changes the purpose or first deliverable, report what the owner needs to supply before product work. Preserve existing records and take competing authorities to the owner.

Resolve the shared framework as the `project_standing_orders` folder beside the target. If it lives elsewhere, use the absolute framework path supplied by the owner. Read the framework’s `docs/naming.md`, `docs/checkpoints-and-reports.md`, and `docs/commit-and-push.md` before assigning names or writing records. Keep the registered root filenames. Use the owner’s project display name and the registered `snake_case` folder key.

The framework checkout needs PowerShell 7, Node.js 22.12 or newer, and its locked validation dependencies. Run `npm ci --ignore-scripts` once in that framework checkout when preparing it for use.

## Create and check the records

Run the following in PowerShell 7 from the new project folder. Use the facts supplied by the owner or directly grounded in the Foundation and the owner’s instructions. Supply `firstStepTitle`, `nextAction`, and `stopPoint` together when the owner has authorized that step. Otherwise leave those three keys out. Describe the available product checks and any known gaps in `checks`.

```powershell
$project = (Get-Location).ProviderPath
$framework = Join-Path (Split-Path -Parent $project) 'project_standing_orders'
# If the framework is elsewhere, use the confirmed absolute framework path here.
$entry = Join-Path $framework 'standing-orders.ps1'
if (!(Test-Path -LiteralPath $entry -PathType Leaf)) {
    throw "Standing orders script missing at $entry. Confirm the framework path."
}

$facts = @{
    displayName = '<owner’s project display name>'
    objective = '<objective grounded in the Foundation>'
    approver = '<project owner>'
    checks = '<available checks and known gaps>'
    # Include the next three keys only for an authorized first assignment.
    # firstStepTitle = '<owner-authorized assignment title>'
    # nextAction = '<authorized action from the owner>'
    # stopPoint = '<where to stop for review or input>'
} | ConvertTo-Json -Compress

& $entry -Action Initialize -ProjectRoot $project -ProjectFactsJson $facts
if ($LASTEXITCODE -ne 0) { throw 'Resolve the reported startup block before continuing.' }
& $entry -Action Brief -ProjectRoot $project
if ($LASTEXITCODE -ne 0) { throw 'Resolve the reported briefing block before continuing.' }
```

Check the seven authorities and project flow against the supplied facts. The owner’s Foundation is preserved. Record the actual setup, validation and known gaps, and report what comes next. Ask the owner about any decision that remains open, including Git initialization, commits, or publication if needed. For an existing project with competing authorities, establish the real current assignment and adoption scope with the owner before continuing.

## Begin authorized work

Read the briefing output in full. Declare the work mode, write boundary, acceptance evidence, next review point, and stop. Before product edits, run `& $entry -Action Readiness -ProjectRoot $project`. If using a saved briefing, pass its fingerprint as `-ExpectedFingerprint` so the command checks it against the current records. A failed check means product edits wait while the reported issue is resolved. A pass leaves the agent responsible for following the owner’s actual authorization.

Use `AGENTS.md` or `CLAUDE.md` in later chats. The project’s live plan owns the ongoing work assignment. The starter is for setup and can be kept for reference.
