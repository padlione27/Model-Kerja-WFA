<#
.SYNOPSIS
    Menginisialisasi Work From Anywhere (WFA) v3.1 ke proyek perangkat lunak atau skripsi mahasiswa,
    mengaktifkan pre-commit hook lokal, serta opsional memasang aturan global Antigravity.
.EXAMPLE
    .\scripts\init-project.ps1 -TargetProjectPath "D:\Skripsi\aplikasi-saya" -StackProfile "web-php-mysql-pwa"
    .\scripts\init-project.ps1 -InstallGlobalRule
#>
param(
    [string]$TargetProjectPath = "",
    [ValidateSet("web-php-mysql-pwa", "web-js-ts-fullstack", "python-ai-ml-data", "mobile-cross-platform", "custom")]
    [string]$StackProfile = "web-php-mysql-pwa",
    [switch]$InstallGlobalRule
)

$ErrorActionPreference = "Stop"
$ModelRoot = Split-Path -Parent $PSScriptRoot

if ($InstallGlobalRule) {
    $geminiDir = Join-Path $HOME ".gemini"
    if (-not (Test-Path $geminiDir)) {
        New-Item -ItemType Directory -Path $geminiDir -Force | Out-Null
    }
    $destGlobal = Join-Path $geminiDir "GEMINI.md"
    Copy-Item -Path (Join-Path $ModelRoot "global-rules\GEMINI.md") -Destination $destGlobal -Force
    Write-Host "[AG | WFA v3.1] Aturan global Antigravity dipasang ke: $destGlobal" -ForegroundColor Green
}

if ($TargetProjectPath -ne "") {
    if (-not (Test-Path $TargetProjectPath)) {
        New-Item -ItemType Directory -Path $TargetProjectPath -Force | Out-Null
    }

    $dirs = @(
        ".github/workflows",
        ".githooks",
        "gates/gate-1-srs-kebutuhan",
        "gates/gate-2-rilis-freeze",
        "gates/gate-3-arsip-bukti-uji",
        "monitoring",
        "profiles",
        "scripts",
        "app",
        "database",
        "riset",
        "skripsi"
    )
    foreach ($d in $dirs) {
        $fullDir = Join-Path $TargetProjectPath $d
        if (-not (Test-Path $fullDir)) {
            New-Item -ItemType Directory -Path $fullDir -Force | Out-Null
        }
    }

    $filesToCopy = @(
        "AGENTS.md",
        "PURSUIT_GOALS.md",
        "PROJECT_STATUS.md",
        "model-kerja-dual-track.md",
        ".github/workflows/ci.yml",
        ".github/PULL_REQUEST_TEMPLATE.md",
        ".githooks/pre-commit",
        "monitoring/ACTIVITY_LOG.jsonl",
        "monitoring/MONITORING_DASHBOARD.md",
        "monitoring/UPDATE_BACKLOG.md",
        "scripts/check-governance.ps1",
        "scripts/log-activity.ps1",
        "scripts/review-monitoring.ps1",
        "scripts/switch-mode.ps1"
    )
    foreach ($f in $filesToCopy) {
        $src = Join-Path $ModelRoot $f
        $dst = Join-Path $TargetProjectPath $f
        if (Test-Path $src) {
            Copy-Item -Path $src -Destination $dst -Force
        }
    }

    if ($StackProfile -ne "custom") {
        $profileFile = "profiles/$StackProfile.md"
        if (Test-Path (Join-Path $ModelRoot $profileFile)) {
            Copy-Item -Path (Join-Path $ModelRoot $profileFile) -Destination (Join-Path $TargetProjectPath $profileFile) -Force
        }
    }
    if ($StackProfile -eq "web-php-mysql-pwa" -and (Test-Path (Join-Path $ModelRoot "nginx.conf.example"))) {
        Copy-Item -Path (Join-Path $ModelRoot "nginx.conf.example") -Destination (Join-Path $TargetProjectPath "nginx.conf.example") -Force
    }

    $statusPath = Join-Path $TargetProjectPath "PROJECT_STATUS.md"
    $statusText = Get-Content $statusPath -Raw
    $statusText = $statusText -replace 'STACK_PROFILE:\*\*\s*`[^`]+`', "STACK_PROFILE:** ``$StackProfile``"
    Set-Content -Path $statusPath -Value $statusText -Encoding UTF8

    if (Test-Path (Join-Path $TargetProjectPath ".git")) {
        Push-Location $TargetProjectPath
        try {
            git config core.hooksPath .githooks
            Write-Host "[AG | WFA v3.1] Git pre-commit hook (.githooks) diaktifkan." -ForegroundColor Green
        } finally {
            Pop-Location
        }
    }

    Write-Host "[AG | WFA v3.1] Proyek berhasil diinisialisasi dengan Work From Anywhere (WFA) v3.1 (Stack: $StackProfile) di: $TargetProjectPath" -ForegroundColor Green
}

if (-not $InstallGlobalRule -and $TargetProjectPath -eq "") {
    Write-Host "[AG | WFA v3.1] Gunakan -TargetProjectPath <path> untuk setup proyek dan/atau -InstallGlobalRule untuk memasang aturan global ke ~/.gemini/GEMINI.md."
}
