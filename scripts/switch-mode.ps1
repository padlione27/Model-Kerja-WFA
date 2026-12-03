<#
.SYNOPSIS
    Mengubah mode kerja Work From Anywhere (WFA) menggunakan instruksi singkat 'dev' atau 'skripsi'.
.EXAMPLE
    .\scripts\switch-mode.ps1 -Instruction dev -Phase D1 -PursuitGoals "PG-DEV-01, PG-DEV-02"
    .\scripts\switch-mode.ps1 -Instruction skripsi -Phase R3 -PursuitGoals "PG-RES-02"
#>
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("dev", "skripsi")]
    [string]$Instruction,

    [string]$Phase = "",
    [string]$PursuitGoals = "",
    [switch]$Hotfix,
    [switch]$ForceGateOverride,
    [string]$Reason = "Transisi mode resmi WFA"
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$StatusPath = Join-Path $Root "PROJECT_STATUS.md"

if (-not (Test-Path $StatusPath)) {
    Write-Error "PROJECT_STATUS.md tidak ditemukan."
    exit 1
}

$content = Get-Content $StatusPath -Raw
$targetMode = if ($Instruction -eq "dev") { "SOFTWARE_DEVELOPMENT" } else { "RESEARCH_AND_THESIS" }
$defaultPhase = if ($Instruction -eq "dev") { "D1 — Analisis & Desain Perangkat Lunak" } else { "R1 — Identifikasi Masalah & Kajian Pustaka" }
$defaultGoals = if ($Instruction -eq "dev") { "PG-DEV-01, PG-DEV-02" } else { "PG-RES-01, PG-SYNC-01" }

$newPhase = if ($Phase -ne "") { $Phase } else { $defaultPhase }
$newGoals = if ($PursuitGoals -ne "") { $PursuitGoals } else { $defaultGoals }
$hotfixVal = if ($Hotfix) { "true" } else { "false" }

$currentMode = "UNKNOWN"
if ($content -match 'ACTIVE_MODE:\*\*\s*`?([A-Z_]+)`?') {
    $currentMode = $Matches[1]
}

if ($currentMode -ne $targetMode -and -not $ForceGateOverride -and -not $Hotfix) {
    $gateSection = if ($Instruction -eq "dev") { "GATE 1" } else { "GATE 2" }
    if ($content -match "(?s)### $gateSection.*?(?=### |\z)") {
        $gateText = $Matches[0]
        if ($gateText -match '\[\s\]') {
            Write-Warning "[AG | WFA v3.1] Peringatan: Masih ada butir checklist belum selesai pada $gateSection di PROJECT_STATUS.md."
            Write-Warning "Selesaikan checklist gate terlebih dahulu, atau gunakan -ForceGateOverride / -Hotfix jika ada persetujuan eksplisit Owner."
            exit 1
        }
    }
}

$today = Get-Date -Format "yyyy-MM-dd"
$content = $content -replace 'ACTIVE_MODE:\*\*\s*`[^`]+`', "ACTIVE_MODE:** ``$targetMode``"
$content = $content -replace 'ACTIVE_INSTRUCTION:\*\*\s*`[^`]+`', "ACTIVE_INSTRUCTION:** ``$Instruction``"
$content = $content -replace 'ACTIVE_PHASE:\*\*\s*`[^`]+`', "ACTIVE_PHASE:** ``$newPhase``"
$content = $content -replace 'ACTIVE_PURSUIT_GOALS:\*\*\s*`[^`]+`', "ACTIVE_PURSUIT_GOALS:** ``$newGoals``"
$content = $content -replace 'HOTFIX_ACTIVE:\*\*\s*`[^`]+`', "HOTFIX_ACTIVE:** ``$hotfixVal``"
$content = $content -replace 'TERAKHIR_DIPERBARUI:\*\*\s*`[^`]+`', "TERAKHIR_DIPERBARUI:** ``$today``"

$logRow = "| ``$today`` | ``$currentMode`` | ``$targetMode`` (``$Instruction``) | $Reason | Owner / Mahasiswa |"
$content = $content.TrimEnd() + "`n" + $logRow + "`n"

Set-Content -Path $StatusPath -Value $content -Encoding UTF8

& (Join-Path $PSScriptRoot "log-activity.ps1") `
    -Instruction $(if ($Hotfix) { "hotfix" } else { $Instruction }) `
    -Phase $newPhase `
    -PursuitGoal $newGoals `
    -Activity "Perpindahan mode dari $currentMode ke $targetMode ($Instruction) - $Reason" `
    -Verification "PASS"

Write-Host "[AG | WFA v3.1] Mode berhasil diubah ke '$Instruction' ($targetMode)." -ForegroundColor Green
