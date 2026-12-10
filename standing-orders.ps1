#Requires -Version 7.0
[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidateSet('Initialize', 'Brief', 'Readiness')][string]$Action,
    [Parameter(Mandatory)][string]$ProjectRoot,
    [string]$ProjectFactsJson,
    [string]$ExpectedProjectKey,
    [string]$ExpectedFingerprint
)

$ErrorActionPreference = 'Stop'

function Get-Directory([string]$Path) {
    if (![IO.Path]::IsPathFullyQualified($Path)) { throw "Supply an absolute directory path: $Path" }
    $item = Get-Item -LiteralPath $Path -Force
    if ($item -isnot [IO.DirectoryInfo]) { throw "Expected a filesystem directory: $Path" }
    for ($ancestor = $item; $ancestor; $ancestor = $ancestor.Parent) {
        if ($ancestor.Attributes -band [IO.FileAttributes]::ReparsePoint) {
            throw "Use a physical project path without a junction or symbolic link: $($ancestor.FullName)"
        }
    }
    $item.FullName
}

function Get-RootEntries($Names) {
    $entries = [Collections.Generic.Dictionary[string, IO.FileInfo]]::new([StringComparer]::Ordinal)
    $actualEntries = Get-ChildItem -LiteralPath $root -Force
    foreach ($name in $Names) {
        $role = $name -replace '[_\- ]', ''
        foreach ($entry in $actualEntries) {
            if (($entry.Name -replace '[_\- ]', '') -ine $role) { continue }
            if ($entry.Name -cne $name) { throw "Conflicting filename '$($entry.Name)'. The registered path is '$name'. Resolve the conflict before writing." }
            if ($entry -isnot [IO.FileInfo] -or ($entry.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                throw "'$name' must be a regular file in this project."
            }
            $entries.Add($name, $entry)
        }
    }
    ,$entries
}

function Get-GitState {
    $git = Get-Command git -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
    if (!$git) { return 'Git unavailable. Baseline requires a manual check before publication.' }
    $top = & $git.Source -C $root rev-parse --show-toplevel 2>$null
    if ($LASTEXITCODE -ne 0) {
        if (Test-Path -LiteralPath (Join-Path $root '.git')) { throw 'The local .git entry could not be inspected. Resolve Git state before setup.' }
        return 'No Git worktree detected.'
    }
    if ([IO.Path]::GetFullPath($top) -ine $root) { throw "The target is inside a different Git worktree at '$top'. Confirm the actual project root." }
    $status = @(& $git.Source -C $root status --short --branch)
    if ($LASTEXITCODE -ne 0) { throw 'Git status failed. Inspect the worktree before setup.' }
    "$($status[0].TrimStart('# ')); $($status.Count - 1) status entries."
}

function Get-ProjectFacts {
    if ([string]::IsNullOrWhiteSpace($ProjectFactsJson)) { throw 'Supply confirmed project facts with -ProjectFactsJson as described in START_PROJECT.md.' }
    $facts = ConvertFrom-Json -InputObject $ProjectFactsJson -AsHashtable
    if ($facts -isnot [Collections.IDictionary]) { throw 'Project facts must be a JSON object.' }
    $required = 'displayName', 'objective', 'approver', 'checks'
    $assignment = 'firstStepTitle', 'nextAction', 'stopPoint'
    foreach ($field in $facts.Keys) {
        if ($field -cnotin ($required + $assignment)) { throw "Unknown project fact '$field'." }
        if ($facts[$field] -isnot [string] -or $facts[$field] -match '[\x00-\x1F]' -or [string]::IsNullOrWhiteSpace($facts[$field])) {
            throw "The project fact '$field' must be nonempty, single-line text."
        }
    }
    foreach ($field in $required) {
        if (!$facts.Contains($field)) { throw "Supply the project fact '$field'." }
    }
    $assignmentCount = @($assignment | Where-Object { $facts.Contains($_) }).Count
    if ($assignmentCount -notin (0, $assignment.Count)) { throw 'Supply firstStepTitle, nextAction, and stopPoint together, based on explicit owner authorization.' }
    ,$facts
}

function New-ProjectRecords($Facts, [string]$Key, [string]$GitState) {
    $name = $Facts.displayName
    $title = $Facts.firstStepTitle
    $next = $Facts.nextAction
    $stop = $Facts.stopPoint
    $step = 'None'
    $roadmap = 'No work item has been authorized. Ask the owner to define the first assignment.'
    if ($title) {
        $step = "P0-S1 — $title"
        $roadmap = "- **P0-S1** — **$title**. $next"
    } else {
        $next = 'Await owner authorization.'
        $stop = 'Stop before product work.'
    }
    $scriptPath = $PSCommandPath.Replace("'", "''")
    $fence = '```'
    $tick = '`'
    $diagramName = [Net.WebUtility]::HtmlEncode($name).Replace('#', '&#35;')
    $entry = @"
# $name — agent instructions

At chat start, on handoff, and after a project decision or revision, a completed named step, or evidence that materially weakens a verified claim, run the shared briefing command. Read the returned current text, including the Foundation, plan, decisions, diagram, and any active work order. Check the next action against the plan and stop point.

${fence}powershell
& '$scriptPath' -Action Brief -ProjectRoot (Get-Location).ProviderPath -ExpectedProjectKey '$Key'
$fence

Run from the current project checkout root. Before product edits, run the same command with ${tick}-Action Readiness${tick}. On a block, report the reason and proceed only with authorized work to resolve it. Declare your work mode, write boundary, acceptance evidence, next review point, and stop before material work.

Read the shared rules printed in the briefing. Apply ${tick}docs/naming.md${tick} before assigning or referencing governed names. At each fixed trigger, reread all seven authorities, review the diagram and affected records, and record their dispositions. Give the owner a high-level summary and proposed next steps at every completed step or request for input. Use the decision brief when the owner must choose. Open an authorized fresh review in this tool and return its findings. Apply ${tick}docs/commit-and-push.md${tick} within the project's recorded Git authority.
"@
    $planObjective = $Facts.objective.Replace('|', '&#124;')
    $planApprover = $Facts.approver.Replace('|', '&#124;')
    $planChecks = $Facts.checks.Replace('|', '&#124;')
    $planName = $name.Replace('|', '&#124;')
    [ordered]@{
        'AGENTS.md' = $entry
        'CLAUDE.md' = $entry
        'README.md' = @"
# $name

$($Facts.objective)

The [Foundation](FOUNDATION.md) gives the owner's purpose and constraints. The [current plan](CURRENT_PLAN.md#authority-and-current-position) gives the active assignment, checks, and stop point. The [project flow](SYSTEM_ARCHITECTURE.md#project-flow) shows startup and the intended path into approved work. The [decision ledger](DECISIONS.md) tracks project choices.

Follow the [Codex entry](AGENTS.md) or [Claude entry](CLAUDE.md) to brief the agent before work. Initial setup establishes the project records. Usable product capabilities and validation belong here as the project verifies them.
"@
        'SYSTEM_ARCHITECTURE.md' = @"
# $name — system architecture

## Current implementation

The project starts with the owner's [Foundation](FOUNDATION.md) and the shared PowerShell entry point. The [current plan](CURRENT_PLAN.md#authority-and-current-position) governs work and tracks product implementation and checks as they are recorded.

$($Facts.objective)

## Project flow

$name uses this startup flow. Extend the diagram with the product's implemented components as they are verified.

${fence}mermaid
flowchart TD
    foundation["$diagramName Foundation"] --> startup["Initialize project records"]
    startup --> briefing["Read the current records"]
    briefing --> ready{"Readiness and owner scope confirmed?"}
    ready -->|Yes| work["Perform the authorized work"]
    ready -->|Block| report["Report the blocker to the owner"]
    work -->|Documentation trigger| briefing
$fence
"@
        'CURRENT_PLAN.md' = @"
# $name — current plan

## Authority and current position

| Field | Current position |
|---|---|
| Project display name | $planName |
| Project key | ${tick}$Key${tick} |
| Objective | $planObjective |
| Approver | $planApprover |
| Current phase | P0 — Initial project work |
| Current step | $($step.Replace('|', '&#124;')) |
| Current result | Initial project authorities set up. Record baseline product checks before relying on their results. |
| Next authorized action | $($next.Replace('|', '&#124;')) |
| Stop point | $($stop.Replace('|', '&#124;')) |
| Checks | $planChecks |
| Environment | Windows and PowerShell 7 for standing orders. Record applicable product environments with their checks. |
| Evidence | ${tick}docs/evidence/<work-id>/${tick} |
| Archive | The owner will specify an archive when the project requires one. |
| Git baseline | $($GitState.Replace('|', '&#124;')) |
| Git publication | Await explicit owner authorization for initialization, commits, and pushes. Record destination, branch, and cadence here when given. |

## Initial work

$roadmap

Track readiness and checks with the active work. Report the results and proposed next steps at each checkpoint and seek the owner's decision at the stop point.
"@
        'DECISIONS.md' = @"
# $name — decisions

Record actual project choices with their authority, rationale, scope, and source. See the [current plan](CURRENT_PLAN.md#authority-and-current-position) for the current assignment. This ledger starts empty.
"@
    }
}

function Initialize-Project {
    $names = @($settings.authorities)
    $entries = Get-RootEntries ($names + $settings.starter)
    if (!$entries.ContainsKey('FOUNDATION.md') -or [string]::IsNullOrWhiteSpace([IO.File]::ReadAllText($entries['FOUNDATION.md'].FullName))) {
        throw 'Ask the owner for the nonempty FOUNDATION.md before setup or product coding.'
    }
    if (!$entries.ContainsKey($settings.starter)) { throw "Copy $($settings.starter) into '$root' before initialization." }
    $key = Split-Path -Leaf $root
    if ($key -cnotmatch '^[a-z][a-z0-9]*(?:_[a-z0-9]+)*$') { throw "Choose a registered snake_case project key for the target folder: '$key'." }
    $gitState = Get-GitState
    $missing = @($names | Where-Object { !$entries.ContainsKey($_) })
    if (!$missing) {
        $null = Get-Briefing -ValidateStartup
        Write-Output "Project authorities already present. Preserved existing files in '$root'. Git: $gitState"
        return
    }
    $facts = Get-ProjectFacts
    # An interrupted write sequence can resume if the existing generated records still match.
    # The Git observation can change as generated files appear, so use the existing plan's baseline on retry.
    if ($entries.ContainsKey('CURRENT_PLAN.md')) {
        $savedBaseline = Get-PlanField ([IO.File]::ReadAllText($entries['CURRENT_PLAN.md'].FullName)) 'Git baseline'
        if ($savedBaseline) { $gitState = $savedBaseline.Replace('&#124;', '|') }
    }
    $records = New-ProjectRecords $facts $key $gitState
    foreach ($name in $records.Keys) {
        if ($entries.ContainsKey($name) -and [IO.File]::ReadAllText($entries[$name].FullName) -cne $records[$name]) {
            throw "Existing authority '$name' differs from the proposed startup record. Ask the owner to resolve it before creating more records."
        }
    }
    # Validate the proposed set before creating any missing file. A rejected retry leaves the target intact.
    $candidate = [ordered]@{ 'FOUNDATION.md' = [IO.File]::ReadAllText($entries['FOUNDATION.md'].FullName) }
    foreach ($name in $records.Keys) { $candidate[$name] = $records[$name] }
    $null = Get-Briefing -Docs $candidate -ValidateStartup
    foreach ($name in $missing) {
        $path = Join-Path $root $name
        $temporaryPath = Join-Path $root ('.standing-orders-' + [guid]::NewGuid() + '.tmp')
        try {
            [IO.File]::WriteAllText($temporaryPath, $records[$name])
            [IO.File]::Move($temporaryPath, $path)
        } finally { [IO.File]::Delete($temporaryPath) }
    }
    Write-Output "Initialized '$root'. Git baseline: $gitState"
    Write-Output 'Run Brief to read the current assignment. Run Readiness before product edits.'
}

function Get-PlanField([string]$Plan, [string]$Field) {
    $pattern = '(?m)^\| ' + [regex]::Escape($Field) + ' \| ([^\r\n|]+) \|\r?$'
    $matches = [regex]::Matches($Plan, $pattern)
    if ($matches.Count -eq 1) { $matches[0].Groups[1].Value.Trim() }
}

function Add-ProjectSupport($Docs, [string]$RelativePath) {
    $parent = $root
    $parts = $RelativePath.Split('/')
    for ($index = 0; $index -lt $parts.Count; $index++) {
        $part = $parts[$index]
        $children = @(Get-ChildItem -LiteralPath $parent -Force | Where-Object { $_.Name -ieq $part })
        if (!$children) { return }
        if ($children.Count -ne 1 -or $children[0].Name -cne $part -or ($children[0].Attributes -band [IO.FileAttributes]::ReparsePoint)) {
            throw "Resolve the path spelling or link for '$RelativePath' before continuing."
        }
        if ($index -lt ($parts.Count - 1) -and $children[0] -isnot [IO.DirectoryInfo]) {
            throw "Expected a directory for '$part' in '$RelativePath'."
        }
        $parent = $children[0].FullName
    }
    if ($children[0] -isnot [IO.FileInfo]) { throw "'$RelativePath' must be a regular file." }
    $Docs[$RelativePath] = [IO.File]::ReadAllText($parent)
    if ([string]::IsNullOrWhiteSpace($Docs[$RelativePath])) { throw "Update the empty '$RelativePath' before continuing." }
}

function Get-Briefing($Docs, [switch]$ValidateStartup) {
    if ($null -eq $Docs) {
        $entries = Get-RootEntries $settings.authorities
        $missing = @($settings.authorities | Where-Object { !$entries.ContainsKey($_) })
        if ($missing) { throw "Missing authorities: $($missing -join ', '). Start with $($settings.starter)." }
        $Docs = [ordered]@{}
        foreach ($name in $settings.authorities) {
            $Docs[$name] = [IO.File]::ReadAllText($entries[$name].FullName)
            if ([string]::IsNullOrWhiteSpace($Docs[$name])) { throw "Update the empty '$name' before continuing." }
        }
    }
    $plan = $docs['CURRENT_PLAN.md']
    if ($ExpectedProjectKey) {
        $key = Get-PlanField $plan 'Project key'
        if (!$key -or $key.Trim('`') -cne $ExpectedProjectKey) {
            throw "The current checkout's project key does not match '$ExpectedProjectKey'. Run the command from the intended project root."
        }
    }
    $step = Get-PlanField $plan 'Current step'
    $next = Get-PlanField $plan 'Next authorized action'
    $stop = Get-PlanField $plan 'Stop point'
    if (!$step -or !$next -or !$stop) { throw 'CURRENT_PLAN.md needs one Current step, Next authorized action, and Stop point field.' }
    if ($step -cne 'None') {
        if ($step -cnotmatch '^(?<id>P(?:0|[1-9][0-9]*)-(?:S[1-9][0-9]*|G)) — \S.*$') { throw "CURRENT_PLAN.md has an invalid current step: '$step'." }
        Add-ProjectSupport $docs "$($settings.workOrders)/$($Matches.id).md"
    }
    $architecture = $docs['SYSTEM_ARCHITECTURE.md']
    $flow = [regex]::Match($architecture, '(?ms)^' + [regex]::Escape($settings.flowHeading) + '[ \t]*\r?\n(?<body>.*?)(?=^#{1,2} |\z)')
    if (!$flow.Success) { throw "SYSTEM_ARCHITECTURE.md needs the exact heading '$($settings.flowHeading)'." }
    $flowBody = $flow.Groups['body'].Value
    if ($flowBody -cmatch '\]\(docs/project-flow\.html\)') {
        Add-ProjectSupport $docs $settings.flowPath
        if (!$docs.Contains($settings.flowPath)) { throw "Missing living diagram '$($settings.flowPath)'." }
    } elseif ($flowBody -cnotmatch '(?ms)^```mermaid\s*\r?\n.+?^```') {
        throw "SYSTEM_ARCHITECTURE.md needs a fenced Mermaid diagram or a link to '$($settings.flowPath)' in the project flow section."
    }
    if ($ValidateStartup) {
        $node = Get-Command node -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
        if (!$node -or !(Test-Path -LiteralPath (Join-Path $PSScriptRoot 'node_modules/mermaid/package.json'))) {
            throw "Startup validation needs Node.js 22.12+ and the locked dependencies. Run 'npm ci --ignore-scripts' in '$PSScriptRoot'."
        }
        $keyField = Get-PlanField $plan 'Project key'
        $payload = @{
            root = $root; script = $PSCommandPath; key = ([string]$keyField).Trim('`')
            entries = @{ 'AGENTS.md' = $docs['AGENTS.md']; 'CLAUDE.md' = $docs['CLAUDE.md'] }
            plan = $plan; step = $step; architecture = $architecture; heading = $settings.flowHeading.Substring(3)
            flowPath = $settings.flowPath; html = $docs[$settings.flowPath]
        } | ConvertTo-Json -Compress -Depth 3
        $diagnostic = $payload | & $node.Source (Join-Path $PSScriptRoot 'scripts/validate-startup.mjs') 2>&1 | Out-String
        if ($LASTEXITCODE -ne 0) { throw $diagnostic.Trim() }
    }
    [pscustomobject]@{ Docs = $docs; Step = $step; Next = $next; Stop = $stop }
}

try {
    $root = Get-Directory $ProjectRoot
    $settingsText = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'standing-orders.json') -Raw
    $settings = $settingsText | ConvertFrom-Json
    $rules = [ordered]@{}
    foreach ($path in $settings.rules) { $rules[$path] = [IO.File]::ReadAllText((Join-Path $PSScriptRoot $path)) }

    if ($Action -eq 'Initialize') {
        if ($root -ieq $PSScriptRoot) { throw 'Initialize a target project, separate from this framework checkout.' }
        $keyBytes = [Text.Encoding]::UTF8.GetBytes($root.ToUpperInvariant())
        $lockName = 'standing-orders-' + [Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($keyBytes))
        $lock = [Threading.Mutex]::new($false, $lockName)
        try {
            try { $held = $lock.WaitOne([TimeSpan]::FromSeconds(15)) } catch [Threading.AbandonedMutexException] { $held = $true }
            if (!$held) { throw 'Another setup is in progress. Retry after it exits.' }
            Initialize-Project
        } finally {
            if ($held) { $lock.ReleaseMutex() }
            $lock.Dispose()
        }
        exit 0
    }

    $briefing = Get-Briefing -ValidateStartup:($Action -eq 'Readiness')
    $implementation = @($PSCommandPath, (Join-Path $PSScriptRoot 'scripts/validate-startup.mjs'), (Join-Path $PSScriptRoot 'package-lock.json'))
    $fingerprintInput = @($root, $PSScriptRoot, (Get-FileHash -LiteralPath $implementation).Hash, $settingsText, $rules, $briefing.Docs) | ConvertTo-Json -Depth 6 -Compress
    $fingerprint = [Convert]::ToHexString([Security.Cryptography.SHA256]::HashData([Text.Encoding]::UTF8.GetBytes($fingerprintInput)))
    if ($ExpectedFingerprint -and $ExpectedFingerprint -cne $fingerprint) { throw 'The current briefing changed. Run Brief again before relying on an earlier read.' }
    if ($Action -eq 'Readiness' -and $briefing.Step -ceq 'None') { throw 'CURRENT_PLAN.md has no authorized step. Ask the approver before product edits.' }

    Write-Output "Project: $root"
    Write-Output "Framework: $PSScriptRoot"
    Write-Output "Current step: $($briefing.Step)"
    Write-Output "Next authorized action: $($briefing.Next)"
    Write-Output "Stop point: $($briefing.Stop)"
    Write-Output "Briefing fingerprint: $fingerprint"
    foreach ($collection in @($briefing.Docs, $rules)) {
        foreach ($path in $collection.Keys) {
            Write-Output "`n--- $path ---"
            Write-Output $collection[$path]
        }
    }
    if ($Action -eq 'Readiness') { Write-Output "`nReadiness checks passed. Check the owner-approved scope and stop point before editing." }
    exit 0
} catch {
    [Console]::Error.WriteLine("Standing orders blocked: $($_.Exception.Message)")
    exit 1
}
