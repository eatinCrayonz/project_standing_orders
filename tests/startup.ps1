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
