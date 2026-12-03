<#
.SYNOPSIS
    Menganalisis monitoring/ACTIVITY_LOG.jsonl dan memperbarui monitoring/MONITORING_DASHBOARD.md.
.DESCRIPTION
    Menghitung statistik kepatuhan Pursuit Goals, distribusi mode dev/skripsi, tingkat kelulusan
    verifikasi, dan mendeteksi friksi berulang untuk bahan pembaruan WFA berikutnya.
#>

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$LogPath = Join-Path $Root "monitoring\ACTIVITY_LOG.jsonl"
$DashboardPath = Join-Path $Root "monitoring\MONITORING_DASHBOARD.md"

if (-not (Test-Path $LogPath)) {
    Write-Error "Berkas log '$LogPath' tidak ditemukan."
    exit 1
}

$entries = @()
foreach ($line in Get-Content $LogPath) {
    $trimmed = $line.Trim()
    if ($trimmed -ne "") {
        $entries += ($trimmed | ConvertFrom-Json)
    }
}

$total = $entries.Count
$devCount = @($entries | Where-Object { $_.instruction -eq "dev" -or $_.active_mode -eq "SOFTWARE_DEVELOPMENT" }).Count
$skripsiCount = @($entries | Where-Object { $_.instruction -eq "skripsi" -or $_.active_mode -eq "RESEARCH_AND_THESIS" }).Count
$pgCount = @($entries | Where-Object { $_.pursuit_goal -and $_.pursuit_goal -match "PG-" }).Count
$passCount = @($entries | Where-Object { $_.verification -eq "PASS" }).Count
$frictionItems = @($entries | Where-Object { $_.friction -and $_.friction -ne "-" -and $_.friction.Trim() -ne "" })

$pgPct = if ($total -gt 0) { [math]::Round(($pgCount / $total) * 100, 1) } else { 0 }
$passPct = if ($total -gt 0) { [math]::Round(($passCount / $total) * 100, 1) } else { 0 }
$now = Get-Date -Format "yyyy-MM-ddTHH:mm:sszzz"

$recent = @($entries | Select-Object -Last 15)
if ($recent.Count -gt 1) {
    [array]::Reverse($recent)
}

$rows = @()
foreach ($e in $recent) {
    $ver = if ($e.wfa_version) { $e.wfa_version } else { $e.yoi_version }
    $summaryClean = ($e.activity -replace '\|', '/').Trim()
    $rows += "| ``$($e.timestamp)`` | ``$ver`` | ``$($e.agent)`` | ``$($e.instruction)`` | ``$($e.phase)`` | ``$($e.pursuit_goal)`` | ``$($e.verification)`` | $summaryClean |"
}

$frictionSection = ""
if ($frictionItems.Count -gt 0) {
    $frictionSection = "`n## 3. Temuan Friksi & Usulan Pembaruan`n"
    foreach ($f in $frictionItems | Select-Object -Last 10) {
        $frictionSection += "- **[``$($f.timestamp)`` | ``$($f.instruction)``]** Friksi: $($f.friction) | Usulan: $($f.proposal)`n"
    }
} else {
    $frictionSection = "`n## 3. Catatan Pembaruan Berikutnya`nLihat antrean perbaikan dan temuan berulang pada [UPDATE_BACKLOG.md](UPDATE_BACKLOG.md).`n"
}

$dashboard = @"
# WFA MONITORING DASHBOARD — Work From Anywhere (WFA) v3.1

> **Sistem:** Work From Anywhere (WFA) v3.1 | **Terakhir Diperbarui:** ``$now``
> *(Diperbarui otomatis oleh ``scripts/log-activity.ps1`` dan ``scripts/review-monitoring.ps1``)*

## 1. Metrik Kepatuhan Global
- **Total Aktivitas Tercatat:** ``$total``
- **Aktivitas Mode ``dev`` (``SOFTWARE_DEVELOPMENT``):** ``$devCount``
- **Aktivitas Mode ``skripsi`` (``RESEARCH_AND_THESIS``):** ``$skripsiCount``
- **Keterlacakan ``Pursuit Goals`` (``PG-*`` terisi):** ``$pgCount / $total ($pgPct%)``
- **Tingkat Lolos Verifikasi (``PASS``):** ``$passCount / $total ($passPct%)``
- **Temuan Friksi / Masalah Tercatat:** ``$($frictionItems.Count)``

## 2. Log Aktivitas Terbaru (Maks. 15 Terakhir)

| Waktu | Versi | Agen | Instruksi | Fase | Goal | Verifikasi | Ringkasan Aktivitas |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
$($rows -join "`n")
$frictionSection
"@

Set-Content -Path $DashboardPath -Value $dashboard.TrimEnd() -Encoding UTF8
Write-Host "[AG | WFA v3.1] Monitoring dashboard diperbarui ($total aktivitas, PG: $pgPct%, PASS: $passPct%)." -ForegroundColor Green
