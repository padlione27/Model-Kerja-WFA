<#
.SYNOPSIS
    Validator lokal kepatuhan Work From Anywhere (WFA) v3.1 (Mode Lock dev/skripsi, CSRF Guard, Zero-Leakage, & Monitoring).
#>

$ErrorActionPreference = "Stop"

$requiredFiles = @(
    "AGENTS.md",
    "PROJECT_STATUS.md",
    "PURSUIT_GOALS.md",
    "monitoring\ACTIVITY_LOG.jsonl",
    "monitoring\MONITORING_DASHBOARD.md",
    "monitoring\UPDATE_BACKLOG.md"
)
foreach ($file in $requiredFiles) {
    if (-not (Test-Path $file)) {
        Write-Error "[AG | WFA v3.1] GAGAL KEPATUHAN: Berkas wajib WFA '$file' tidak ditemukan di root proyek."
        exit 1
    }
}

$statusContent = Get-Content "PROJECT_STATUS.md" -Raw

if ($statusContent -match 'ACTIVE_MODE:\*\*\s*`?([A-Z_]+)`?') {
    $activeMode = $Matches[1]
} else {
    Write-Error "[AG | WFA v3.1] GAGAL KEPATUHAN: ACTIVE_MODE tidak terbaca pada PROJECT_STATUS.md."
    exit 1
}

$activeInstruction = if ($activeMode -eq "SOFTWARE_DEVELOPMENT") { "dev" } else { "skripsi" }

if ($statusContent -match 'HOTFIX_ACTIVE:\*\*\s*`?(true|false)`?') {
    $hotfixActive = $Matches[1]
} else {
    $hotfixActive = "false"
}

if ($statusContent -match 'STACK_PROFILE:\*\*\s*`?([a-z0-9\-]+)`?') {
    $stackProfile = $Matches[1]
    if ($stackProfile -ne "custom" -and -not (Test-Path "profiles/$stackProfile.md")) {
        Write-Warning "[AG | WFA v3.1] PERINGATAN: Profil stack 'profiles/$stackProfile.md' belum ditemukan."
    }
} else {
    $stackProfile = "tidak-ditetapkan"
}

Write-Host "[AG | WFA v3.1] Pemeriksaan Kepatuhan Lokal"
Write-Host "  Instruksi / Mode : $activeInstruction ($activeMode)"
Write-Host "  Hotfix Aktif     : $hotfixActive"
Write-Host "  Stack Profile    : $stackProfile"

$insideGit = $false
try {
    $gitCheck = git rev-parse --is-inside-work-tree 2>$null
    if ($gitCheck -eq "true") { $insideGit = $true }
} catch {
    $insideGit = $false
}

if ($insideGit) {
    $changedFiles = @(
        git diff --name-only HEAD 2>$null
        git diff --cached --name-only 2>$null
        git ls-files --others --exclude-standard 2>$null
    ) | Where-Object { $_ -and $_.Trim() -ne "" } | Sort-Object -Unique

    $violations = @()
    $sensitiveViolations = @()
    $csrfViolations = @()

    foreach ($path in $changedFiles) {
        $norm = $path -replace '\\', '/'

        if ($norm -match '(^|/)(\.env(\..*)?|credentials\.json|id_rsa.*|.*\.(key|pem))$' -and
            $norm -notmatch '\.env\.(example|sample|template|dist)$') {
            $sensitiveViolations += $norm
        }

        if ($activeMode -eq "SOFTWARE_DEVELOPMENT") {
            if ($norm -match '^(riset|skripsi)/') {
                $violations += "$norm (dilarang mengubah riset/skripsi saat instruksi aktif: dev)"
            }
        } elseif ($activeMode -eq "RESEARCH_AND_THESIS" -and $hotfixActive -ne "true") {
            if ($norm -match '^(app|src|database|mobile)/') {
                $violations += "$norm (dilarang mengubah kode/database saat instruksi aktif: skripsi dan HOTFIX_ACTIVE=false)"
            }
        }

        if ($norm -match '^(app|src)/.*\.(php|html|htm|blade\.php|twig|ejs|jsx|tsx|vue)$' -and (Test-Path $path)) {
            $fileRaw = Get-Content $path -Raw -ErrorAction SilentlyContinue
            if ($fileRaw -and ($fileRaw -match '(?i)<form[^>]*method\s*=\s*["'']?post')) {
                if ($fileRaw -notmatch '(?i)(csrf|_token|csrf_token|csrf_field|X-CSRF-Token)') {
                    $csrfViolations += "$norm (terdeteksi <form method='POST'> tanpa token CSRF)"
                }
            }
        }
    }

    if ($sensitiveViolations.Count -gt 0) {
        Write-Host "`n[AG | WFA v3.1] PELANGGARAN ZERO-LEAKAGE:" -ForegroundColor Red
        $sensitiveViolations | ForEach-Object { Write-Host "  - $_" -ForegroundColor Red }
        exit 1
    }

    if ($violations.Count -gt 0) {
        Write-Host "`n[AG | WFA v3.1] PELANGGARAN MODE LOCK ($activeInstruction):" -ForegroundColor Red
        $violations | ForEach-Object { Write-Host "  - $_" -ForegroundColor Red }
        exit 1
    }

    if ($csrfViolations.Count -gt 0) {
        Write-Host "`n[AG | WFA v3.1] PELANGGARAN STANDAR KEAMANAN CSRF:" -ForegroundColor Red
        $csrfViolations | ForEach-Object { Write-Host "  - $_" -ForegroundColor Red }
        exit 1
    }
} else {
    Write-Host "  Info: Direktori belum diinisialisasi sebagai repo Git; validasi diff Git & CSRF file berubah dilewati."
}

Write-Host "`n[AG | WFA v3.1] LOLOS: Seluruh pemeriksaan kepatuhan lokal terpenuhi." -ForegroundColor Green
exit 0
