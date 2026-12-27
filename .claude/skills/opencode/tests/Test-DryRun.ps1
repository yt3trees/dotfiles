#requires -Version 7.2
$ErrorActionPreference = 'Stop'
$runner = Join-Path (Split-Path -Parent $PSScriptRoot) 'scripts/Invoke-OpenCode.ps1'
$exe = (Get-Command pwsh -CommandType Application | Select-Object -First 1).Source
$dir = Join-Path ([IO.Path]::GetTempPath()) ('opencode-test-' + [guid]::NewGuid())
New-Item -ItemType Directory -Path $dir | Out-Null
function Invoke-FixtureGit([string[]]$ArgsList) {
    & git -C $dir @ArgsList | Out-Null
    if ($LASTEXITCODE) { throw 'git fixture failed' }
}
function Invoke-RunnerDry([string[]]$ExtraArgs,[bool]$Expected) {
    $old=$ErrorActionPreference
    try {
        $ErrorActionPreference='Continue'
        $output = & $exe -NoProfile -File $runner @ExtraArgs -DryRun 2>&1
        $actual=($LASTEXITCODE -eq 0)
    } finally { $ErrorActionPreference=$old }
    if ($actual -ne $Expected) { throw "Unexpected validation result (expected=$Expected): $output" }
    if ($Expected) {
        return (($output -join "`n") | ConvertFrom-Json)
    }
    return $null
}
function Check([object[]]$Tasks,[bool]$Expected,[int]$MaxParallel = 2) {
    $f=Join-Path $dir 'tasks.json'
    @{tasks=$Tasks} | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath $f -Encoding utf8
    $config = Join-Path $dir 'worker.json'
    $result = Invoke-RunnerDry @('-Repo',$dir,'-TasksFile',$f,'-ConfigFile',$config,'-MaxParallel',"$MaxParallel") $Expected
    if ($Expected) {
        if ($result.workspaceMode -ne 'direct') { throw 'Expected direct workspace mode' }
        if ($result.costScope -ne 'session') { throw 'Expected session costScope' }
        if ($result.maxWorkersPerParent -ne 5) { throw 'Expected maxWorkersPerParent=5' }
        if ($result.model -cne ('openrouter/' + ((Get-Content -Raw $config | ConvertFrom-Json).model))) { throw 'Wrong model' }
    }
}
try {
    Invoke-FixtureGit @('init')
    'hello' | Set-Content (Join-Path $dir 'README.md')
    Invoke-FixtureGit @('add','README.md')
    Invoke-FixtureGit @('-c','user.name=Fixture','-c','user.email=fixture@example.invalid','commit','-m','fixture')
    $a=@{id='a';prompt='read';acceptance='summary';paths=@()}
    $b=@{id='b';prompt='edit';acceptance='valid';paths=@('docs')}
    $c=@{id='c';prompt='edit';acceptance='valid';paths=@('docs/change.md')}
    # Verify default config resolution with the real bundled config, from another repo.
    $defaultTasks=Join-Path $dir 'default-tasks.json'
    @{tasks=@($a)} | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath $defaultTasks -Encoding utf8
    $defaultResult = Invoke-RunnerDry @('-Repo',$dir,'-TasksFile',$defaultTasks) $true
    $bundleConfig = Join-Path (Split-Path -Parent $PSScriptRoot) 'worker.json'
    if ($defaultResult.model -cne ('openrouter/' + (Get-Content -Raw $bundleConfig | ConvertFrom-Json).model)) { throw 'Unexpected bundled model' }
    if ($defaultResult.effort -cne 'high') { throw 'Expected bundled default effort=high' }
    # Offline test intentionally uses synthetic IDs; no API calls for DryRun.
    $cfgPath = Join-Path $dir 'worker.json'
    '{"model":"example/worker-one"}' | Set-Content $cfgPath -Encoding utf8
    Check @($a,$b) $true
    '{"model":"example/worker-two"}' | Set-Content $cfgPath -Encoding utf8
    Check @($a,$b) $true
    '{"model":"openrouter/example/worker-two"}' | Set-Content $cfgPath -Encoding utf8
    Check @($a,$b) $false
    '{"model":"example/worker-two"}' | Set-Content $cfgPath -Encoding utf8
    Check @($b,$c) $true
    Check @($a,$b) $true 5
    Check @($a,$b) $false 6
    Check @($a,$a) $false
    Check @(@{id='secret';prompt='read';acceptance='none';paths=@('../outside')}) $false
    Check @(@{id='protected';prompt='edit';acceptance='none';paths=@('.git/config')}) $false
    'dirty' | Add-Content (Join-Path $dir 'README.md')
    Check @($a) $true
    'untracked' | Set-Content (Join-Path $dir 'new-file.txt')
    Check @(@{id='wide';prompt='any'}) $true
    Check @($a) $true

    # Single-task mode (-Prompt, -PromptFile, -ReadOnly, -Paths, -ParentId, -Effort)
    $singleRo = Invoke-RunnerDry @('-Repo',$dir,'-ConfigFile',$cfgPath,'-TaskId','inspect-1','-Prompt','Inspect code','-ReadOnly','-ParentId','claude-1') $true
    if ($singleRo.tasks.Count -ne 1 -or $singleRo.tasks[0].id -ne 'inspect-1' -or $singleRo.tasks[0].paths.Count -ne 0) { throw 'Single ReadOnly task mismatch' }
    if ($singleRo.parentId -ne 'claude-1') { throw 'Expected parentId=claude-1' }
    if ($singleRo.effort -cne 'high') { throw 'Expected fallback default effort=high when omitted in worker.json' }

    $singleEffort = Invoke-RunnerDry @('-Repo',$dir,'-ConfigFile',$cfgPath,'-Prompt','Quick check','-ReadOnly','-Effort','low') $true
    if ($singleEffort.effort -cne 'low') { throw 'Expected -Effort override to low' }

    '{"model":"example/worker-two","effort":"medium"}' | Set-Content $cfgPath -Encoding utf8
    $cfgEffort = Invoke-RunnerDry @('-Repo',$dir,'-ConfigFile',$cfgPath,'-Prompt','Check','-ReadOnly') $true
    if ($cfgEffort.effort -cne 'medium') { throw 'Expected worker.json effort=medium' }

    '{"model":"example/worker-two","effort":"ultra"}' | Set-Content $cfgPath -Encoding utf8
    [void](Invoke-RunnerDry @('-Repo',$dir,'-ConfigFile',$cfgPath,'-Prompt','Check','-ReadOnly') $false)
    '{"model":"example/worker-two"}' | Set-Content $cfgPath -Encoding utf8

    $singlePaths = Invoke-RunnerDry @('-Repo',$dir,'-ConfigFile',$cfgPath,'-Prompt','Update docs','-Paths','docs,tests') $true
    if ($singlePaths.tasks.Count -ne 1 -or $singlePaths.tasks[0].paths.Count -ne 2) { throw 'Single Paths task mismatch' }

    [void](Invoke-RunnerDry @('-Repo',$dir,'-ConfigFile',$cfgPath,'-Prompt','Conflict','-ReadOnly','-Paths','docs') $false)
    [void](Invoke-RunnerDry @('-Repo',$dir,'-ConfigFile',$cfgPath,'-Prompt','Bad parent','-ParentId','../bad') $false)

    $promptFile = Join-Path $dir 'prompt.txt'
    'Detailed multi-line prompt' | Set-Content -LiteralPath $promptFile -Encoding utf8
    $singleFile = Invoke-RunnerDry @('-Repo',$dir,'-ConfigFile',$cfgPath,'-TaskId','from-file','-PromptFile',$promptFile) $true
    if ($singleFile.tasks[0].id -ne 'from-file' -or $singleFile.tasks[0].paths[0] -ne '*') { throw 'PromptFile task mismatch' }

    # ResumeDir resolution (result.json and events.jsonl)
    $resumeFromResult = Join-Path $dir 'prev-result'
    New-Item -ItemType Directory -Path (Join-Path $resumeFromResult 'profile') -Force | Out-Null
    '{"sessionId":"ses_from_result_123"}' | Set-Content -LiteralPath (Join-Path $resumeFromResult 'result.json') -Encoding utf8
    $res1 = Invoke-RunnerDry @('-Repo',$dir,'-ConfigFile',$cfgPath,'-TaskId','followup-1','-ResumeDir',$resumeFromResult,'-Prompt','Fix test') $true
    if ($res1.tasks[0].sessionId -ne 'ses_from_result_123') { throw 'Expected sessionId from result.json' }

    $resumeFromEvents = Join-Path $dir 'prev-events'
    New-Item -ItemType Directory -Path (Join-Path $resumeFromEvents 'profile') -Force | Out-Null
    '{"type":"step_finish","sessionID":"ses_from_events_456","part":{"id":"p1","cost":0.001,"tokens":{"input":10,"output":5,"cache":{"read":0,"write":0}}}}' | Set-Content -LiteralPath (Join-Path $resumeFromEvents 'events.jsonl') -Encoding utf8
    $res2 = Invoke-RunnerDry @('-Repo',$dir,'-ConfigFile',$cfgPath,'-TaskId','followup-2','-ResumeDir',$resumeFromEvents,'-Prompt','Add doc') $true
    if ($res2.tasks[0].sessionId -ne 'ses_from_events_456') { throw 'Expected sessionId from events.jsonl' }

    [void](Invoke-RunnerDry @('-Repo',$dir,'-ConfigFile',$cfgPath,'-Prompt','No resume dir','-SessionId','ses_only_123') $false)

    Remove-Item -LiteralPath (Join-Path $dir '.git') -Recurse -Force
    Check @($a) $true
    Write-Host 'PASS: model switch, invalid model prefix, dry run, maxParallel 5 cap, single-task mode, PromptFile, ResumeDir, ParentId, read-only, overlapping scopes, duplicate IDs, traversal, protected paths, dirty workspace, untracked files, optional scope, no Git.'
} finally { Remove-Item -LiteralPath $dir -Recurse -Force }
