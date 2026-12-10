# Run with pwsh -NoProfile -File tests/startup.ps1.
$ErrorActionPreference = 'Stop'
$framework = Split-Path -Parent $PSScriptRoot
$starter = Join-Path $framework 'START_PROJECT.md'
$script = Join-Path $framework 'standing-orders.ps1'
$pwsh = (Get-Process -Id $PID).Path
$sandbox = Join-Path ([IO.Path]::GetTempPath()) ('standing-orders-test-' + [guid]::NewGuid())
$null = New-Item -ItemType Directory -Path $sandbox
$authorities = 'AGENTS.md', 'CLAUDE.md', 'FOUNDATION.md', 'README.md', 'SYSTEM_ARCHITECTURE.md', 'CURRENT_PLAN.md', 'DECISIONS.md'
$foundation = "# Aurora Catalog`n`nPreserve the fixture's observation dates in an offline catalog. A date is either sourced or marked unknown.`n"
$facts = @{
    displayName = 'Aurora Catalog'
    objective = 'Catalog observation dates offline and mark missing dates unknown.'
    approver = 'Fixture Owner'
    firstStepTitle = 'Inspect sample records'
    nextAction = 'Inspect three supplied observation records.'
    stopPoint = 'Stop after accounting for all three sample records.'
    checks = 'Compare the catalog dates with the three source records.'
} | ConvertTo-Json -Compress

function New-Fixture($name, [switch]$withFoundation) {
    $project = Join-Path $sandbox $name
    $null = New-Item -ItemType Directory -Path $project
    if (Test-Path -LiteralPath $starter) { Copy-Item -LiteralPath $starter -Destination $project }
    if ($withFoundation) { [IO.File]::WriteAllText((Join-Path $project 'FOUNDATION.md'), $foundation) }
    $project
}

function Invoke-Startup($action, $project) {
    if (!(Test-Path -LiteralPath $script -PathType Leaf)) { throw 'Missing shared entry point standing-orders.ps1.' }
    $arguments = @('-NoProfile', '-File', $script, '-Action', $action, '-ProjectRoot', $project)
    if ($action -eq 'Initialize') { $arguments += @('-ProjectFactsJson', $facts) }
    $output = & $pwsh @arguments 2>&1 | Out-String
    @{ Exit = $LASTEXITCODE; Output = $output.Replace("`r`n", "`n").Trim() }
}

function Assert-Check($condition, $message) {
    if (!$condition) { throw $message }
}

function New-ReadyProject($name) {
    $project = New-Fixture $name -withFoundation
    $result = Invoke-Startup Initialize $project
    Assert-Check ($result.Exit -eq 0) $result.Output
    $project
}

function Assert-Rejected($project, $action, $reason) {
    $result = Invoke-Startup $action $project
    Assert-Check ($result.Exit -ne 0) "$action unexpectedly accepted the damaged $reason."
    Assert-Check ($result.Output.Contains($reason)) "$action failed without identifying $reason. $($result.Output)"
}

$cases = [ordered]@{
    'empty folder with one copied starter and owner Foundation' = {
        $project = New-Fixture aurora_catalog -withFoundation
        Assert-Check (Test-Path -LiteralPath (Join-Path $project 'START_PROJECT.md')) 'Missing copyable START_PROJECT.md.'
        $before = (Get-FileHash -LiteralPath (Join-Path $project 'FOUNDATION.md')).Hash
        $result = Invoke-Startup Initialize $project
        Assert-Check ($result.Exit -eq 0) $result.Output
        $entries = (Get-ChildItem -LiteralPath $project -Force).Name
        foreach ($name in $authorities) { Assert-Check ($entries -ccontains $name) "Missing $name." }
        Assert-Check ($entries -cnotcontains '.git') 'Startup created a Git repository without authority.'
        Assert-Check ((Get-FileHash -LiteralPath (Join-Path $project 'FOUNDATION.md')).Hash -eq $before) 'The owner Foundation changed.'
        $architecture = Get-Content -LiteralPath (Join-Path $project 'SYSTEM_ARCHITECTURE.md') -Raw
        Assert-Check ($architecture -match '(?m)^## Project flow$' -and $architecture.Contains('Aurora Catalog')) 'Missing project-specific diagram.'
        $readiness = Invoke-Startup Readiness $project
        Assert-Check ($readiness.Exit -eq 0 -and $readiness.Output.Contains($foundation.Trim()) -and $readiness.Output.Contains('--- DECISIONS.md ---')) 'A first-call readiness pass must deliver the current authorities.'
        $brief = Invoke-Startup Brief $project
        Assert-Check ($brief.Exit -eq 0 -and $brief.Output.Contains($foundation.Trim()) -and $brief.Output.Contains('Inspect three supplied observation records.')) 'Brief did not deliver the current Foundation and assignment text.'

        $copy = Join-Path $sandbox 'other_checkout'
        Copy-Item -LiteralPath $project -Destination $copy -Recurse
        $copyPlan = Join-Path $copy 'CURRENT_PLAN.md'
        $copyText = [IO.File]::ReadAllText($copyPlan).Replace('Inspect three supplied observation records.', 'Inspect the second checkout records.')
        [IO.File]::WriteAllText($copyPlan, $copyText)
        $entry = [IO.File]::ReadAllText((Join-Path $copy 'AGENTS.md'))
        $command = [regex]::Match($entry, '(?m)^& .+$').Value
        Push-Location -LiteralPath $copy
        try {
            $copyBrief = & ([scriptblock]::Create($command)) | Out-String
            Assert-Check ($LASTEXITCODE -eq 0 -and $copyBrief.Contains('Inspect the second checkout records.') -and !$copyBrief.Contains('Inspect three supplied observation records.')) 'The agent entry read the original checkout instead of this copy.'
        } finally { Pop-Location }
    }
    'missing Foundation leaves startup blocked without writing' = {
        $project = New-Fixture missing_foundation
        $before = (Get-ChildItem -LiteralPath $project -Force).Name -join '|'
        $result = Invoke-Startup Initialize $project
        Assert-Check ($result.Exit -ne 0 -and $result.Output.Contains('FOUNDATION.md')) "Missing-Foundation block expected. $($result.Output)"
        Assert-Check (((Get-ChildItem -LiteralPath $project -Force).Name -join '|') -ceq $before) 'Startup wrote files while blocked.'
    }
    'conflicting same-role filename leaves startup blocked without writing' = {
        $conflicts = 'current_plan.md', 'CURRENT-PLAN.md'
        foreach ($name in $conflicts) {
            $project = New-Fixture ('conflict_' + [array]::IndexOf($conflicts, $name)) -withFoundation
            [IO.File]::WriteAllText((Join-Path $project $name), 'Unresolved authority')
            $before = (Get-ChildItem -LiteralPath $project -Force).Name -join '|'
            $result = Invoke-Startup Initialize $project
            Assert-Check ($result.Exit -ne 0 -and $result.Output.Contains($name) -and $result.Output.Contains('CURRENT_PLAN.md')) "Both spellings must be reported. $($result.Output)"
            Assert-Check (((Get-ChildItem -LiteralPath $project -Force).Name -join '|') -ceq $before) 'Startup wrote beside a conflicting authority.'
            Assert-Check ((Get-Content -LiteralPath (Join-Path $project $name) -Raw) -ceq 'Unresolved authority') 'Startup changed the conflicting file.'
        }
    }
    'premature edit is blocked at the script readiness boundary' = {
        $project = New-Fixture premature_edit -withFoundation
        $result = Invoke-Startup Readiness $project
        Assert-Check ($result.Exit -ne 0 -and $result.Output.Contains('CURRENT_PLAN.md')) "Pre-edit readiness should fail and identify the missing plan. $($result.Output)"
    }
    'both entries retain the shared instructions through readiness and repeat setup' = {
        $project = New-ReadyProject entry_checks
        foreach ($name in 'AGENTS.md', 'CLAUDE.md') {
            $path = Join-Path $project $name
            $source = [IO.File]::ReadAllText($path)
            $removals = 'a project decision or revision, ', 'a completed named step, ', 'or evidence that materially weakens a verified claim, ',
                'Apply `docs/naming.md` before assigning or referencing governed names. ',
                'Give the owner a high-level summary and proposed next steps at every completed step or request for input. ',
                'Before product edits, run the same command with `-Action Readiness`. '
            foreach ($part in $removals) {
                Assert-Check ($source.Contains($part)) "Fixture no longer exercises $part"
                [IO.File]::WriteAllText($path, $source.Replace($part, ''))
                Assert-Rejected $project Readiness $name
                Assert-Rejected $project Initialize $name
            }
            $wrongCommand = $source.Replace('-Action Brief -ProjectRoot', '-Action Initialize -ProjectRoot')
            [IO.File]::WriteAllText($path, $wrongCommand)
            Assert-Rejected $project Readiness $name
            [IO.File]::WriteAllText($path, $source.Replace('Give the owner', 'Do not give the owner'))
            Assert-Rejected $project Readiness $name
            [IO.File]::WriteAllText($path, $source)
        }
    }
    'vendor wording is preserved on repeat setup' = {
        $project = New-ReadyProject vendor_wording
        $path = Join-Path $project 'CLAUDE.md'
        $source = [IO.File]::ReadAllText($path).Replace('Give the owner a high-level summary and proposed next steps', 'Send the owner a brief overview and recommended next actions')
        $source += "`nUse Claude's planning mode when it helps clarify the assignment.`n"
        [IO.File]::WriteAllText($path, $source)
        foreach ($action in 'Readiness','Initialize') {
            $result = Invoke-Startup $action $project
            Assert-Check ($result.Exit -eq 0) $result.Output
        }
        Assert-Check ([IO.File]::ReadAllText($path) -ceq $source) 'Repeat initialization rewrote the customized entry.'
    }
    'active ID and exact title need one real roadmap registration' = {
        $project = New-ReadyProject registered_step
        $path = Join-Path $project 'CURRENT_PLAN.md'
        $source = [IO.File]::ReadAllText($path)
        $registered = '- **P0-S1** — **Inspect sample records**.'
        foreach ($change in @(
            $source.Replace('Current step | P0-S1', 'Current step | P0-S91'),
            $source.Replace('Current step | P0-S1 — Inspect sample records', 'Current step | P0-S1 — Change the catalog'),
            ($source + "`n$registered Duplicate.`n"),
            $source.Replace($registered, ('```text' + "`n" + $registered + "`n" + '```' + "`n"))
        )) {
            [IO.File]::WriteAllText($path, $change)
            Assert-Rejected $project Readiness 'CURRENT_PLAN.md'
            Assert-Rejected $project Initialize 'CURRENT_PLAN.md'
        }
    }
    'Mermaid syntax is checked inside the flow section' = {
        $project = New-ReadyProject diagram_syntax
        $path = Join-Path $project 'SYSTEM_ARCHITECTURE.md'
        $source = [IO.File]::ReadAllText($path)
        $bad = $source.Replace('flowchart TD', "flowchart TD`n    A[unfinished --> B")
        [IO.File]::WriteAllText($path, $bad)
        Assert-Rejected $project Readiness 'SYSTEM_ARCHITECTURE.md'
        Assert-Rejected $project Initialize 'SYSTEM_ARCHITECTURE.md'
        [IO.File]::WriteAllText($path, $source.Substring(0, $source.LastIndexOf('```')))
        Assert-Rejected $project Readiness 'SYSTEM_ARCHITECTURE.md'
    }
    'a linked project diagram is checked without running project scripts' = {
        $project = New-ReadyProject linked_diagram
        $dir = New-Item -ItemType Directory -Path (Join-Path $project 'docs')
        $path = Join-Path $dir.FullName 'project-flow.html'
        [IO.File]::WriteAllText((Join-Path $project 'SYSTEM_ARCHITECTURE.md'), "# Architecture`n`n## Project flow`n`n[Flow](docs/project-flow.html)`n")
        [IO.File]::WriteAllText($path, '<pre class="mermaid">flowchart TD' + "`n" + ' A[open --&gt; B</pre>')
        Assert-Rejected $project Readiness 'docs/project-flow.html'
        [IO.File]::WriteAllText($path, '<pre class="mermaid">flowchart TD' + "`n" + ' A --&gt; B</pre><script>throw Error("Project scripts must stay inert")</script>')
        $result = Invoke-Startup Readiness $project
        Assert-Check ($result.Exit -eq 0) $result.Output
    }
}

$failed = 0
try {
    foreach ($case in $cases.GetEnumerator()) {
        try {
            & $case.Value
            Write-Output "PASS $($case.Key)"
        } catch {
            $failed++
            Write-Output "FAIL $($case.Key) -- $($_.Exception.Message)"
        }
    }
} finally {
    $resolved = (Resolve-Path -LiteralPath $sandbox).Path
    $parent = [IO.Path]::GetFullPath([IO.Path]::GetTempPath()).TrimEnd([IO.Path]::DirectorySeparatorChar)
    if ((Split-Path -Parent $resolved) -ceq $parent -and (Split-Path -Leaf $resolved) -cmatch '^standing-orders-test-[a-f0-9-]{36}$') {
        Remove-Item -LiteralPath $resolved -Recurse -Force
    }
}
Write-Output "$($cases.Count - $failed)/$($cases.Count) passed."
if ($failed) { exit 1 }
