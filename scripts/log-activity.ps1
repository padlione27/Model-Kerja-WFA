<#
.SYNOPSIS
    Mencatat aktivitas baru ke monitoring/ACTIVITY_LOG.jsonl dan memperbarui dashboard monitoring WFA.
.EXAMPLE
    .\scripts\log-activity.ps1 -Instruction dev -Phase D3 -PursuitGoal PG-DEV-02 -Activity "Penerapan CSRF middleware" -Verification PASS
#>
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("dev", "skripsi", "hotfix")]
    [string]$Instruction,

    [Parameter(Mandatory = $true)]
    [string]$Phase,

    [Parameter(Mandatory = $true)]
    [string]$PursuitGoal,

    [Parameter(Mandatory = $true)]
    [string]$Activity,

    [ValidateSet("PASS", "PARTIAL", "FAIL", "N/A")]
    [string]$Verification = "PASS",

    [string]$Agent = "AG",
    [string]$WfaVersion = "v3.1",
    [string]$Friction = "-",
    [string]$Proposal = "-"
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$LogPath = Join-Path $Root "monitoring\ACTIVITY_LOG.jsonl"
$StatusPath = Join-Path $Root "PROJECT_STATUS.md"

$activeMode = switch ($Instruction) {
    "dev" { "SOFTWARE_DEVELOPMENT" }
    "skripsi" { "RESEARCH_AND_THESIS" }
    "hotfix" { "SOFTWARE_DEVELOPMENT" }
}

$stackProfile = "custom"
if (Test-Path $StatusPath) {
    $statusRaw = Get-Content $StatusPath -Raw
    if ($statusRaw -match 'STACK_PROFILE:\*\*\s*`?([a-z0-9\-]+)`?') {
        $stackProfile = $Matches[1]
    }
}

$entry = [ordered]@{
    timestamp     = (Get-Date -Format "yyyy-MM-ddTHH:mm:sszzz")
    wfa_version   = $WfaVersion
    agent         = $Agent
    instruction   = $Instruction
    active_mode   = $activeMode
    phase         = $Phase
    pursuit_goal  = $PursuitGoal
    stack_profile = $stackProfile
    activity      = $Activity
    verification  = $Verification
    friction      = $Friction
    proposal      = $Proposal
}

$jsonLine = $entry | ConvertTo-Json -Compress
Add-Content -Path $LogPath -Value $jsonLine -Encoding UTF8

& (Join-Path $PSScriptRoot "review-monitoring.ps1")
