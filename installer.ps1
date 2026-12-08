param([ValidateSet('install','restore')][string]$Mode = 'install')
$ErrorActionPreference = 'Stop'
$here    = Split-Path -Parent $MyInvocation.MyCommand.Path
$payload = Join-Path $here 'files'
$backupName = '_backup_original_ID'

function Write-Info($m)  { Write-Host $m -ForegroundColor Cyan }
function Write-Ok($m)    { Write-Host $m -ForegroundColor Green }
function Write-Warn2($m) { Write-Host $m -ForegroundColor Yellow }

function Pick-Folder($desc) {
    Add-Type -AssemblyName System.Windows.Forms
    $d = New-Object System.Windows.Forms.FolderBrowserDialog
    $d.Description = $desc
    $d.ShowNewFolderButton = $false
    if ($d.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) { return $d.SelectedPath }
    return $null
}

function Find-GameCandidates {
    $libs = New-Object System.Collections.Generic.List[string]
    $steam = $null
    try { $steam = (Get-ItemProperty 'HKCU:\Software\Valve\Steam' -ErrorAction Stop).SteamPath } catch {}
    if ($steam) {
        $steam = $steam -replace '/', '\'
        $libs.Add($steam)
        $vdf = Join-Path $steam 'steamapps\libraryfolders.vdf'
        if (Test-Path $vdf) {
            foreach ($line in Get-Content $vdf) {
                if ($line -match '"path"\s+"([^"]+)"') { $libs.Add(($Matches[1] -replace '\\\\', '\')) }
            }
        }
    }
    $libs.Add('C:\Program Files (x86)\Steam')
    $libs.Add('C:\Program Files\Steam')
    # Tambahkan drive tambahan hanya jika drive tersebut tersedia.
    foreach ($drive in 'D','E','F','G') {
        if (Test-Path -LiteralPath ($drive + ':\')) {
            $libs.Add($drive + ':\SteamLibrary')
            $libs.Add($drive + ':\Steam')
        }
    }
    $found = @()
    foreach ($l in ($libs | Select-Object -Unique)) {
        # Lewati path library yang tidak tersedia sebelum memanggil Join-Path.
        if (-not (Test-Path -LiteralPath $l)) { continue }
        $common = Join-Path $l 'steamapps\common'
        if (Test-Path -LiteralPath $common) {
            $found += Get-ChildItem $common -Directory -ErrorAction SilentlyContinue |
                      Where-Object { $_.Name -like '*Coffee Talk*' } |
                      ForEach-Object { $_.FullName }
        }
    }
    return $found
}

function Find-LocFolder($root) {
    $hits = Get-ChildItem -Path $root -Recurse -Filter 'uiLocalization.csv' -File -ErrorAction SilentlyContinue |
            Where-Object { $_.FullName -notmatch [regex]::Escape($backupName) }
    if (-not $hits) { return $null }
    $best = $hits | Where-Object { Test-Path (Join-Path $_.DirectoryName 'Day101.csv') } | Select-Object -First 1
    if (-not $best) { $best = $hits | Select-Object -First 1 }
    return $best.DirectoryName
}

Write-Host ''
Write-Info '=== Coffee Talk Tokyo - Installer Bahasa Indonesia ==='
Write-Host ''

if (-not (Test-Path $payload)) { throw "Folder 'files' tidak ditemukan di samping installer." }
$payloadFiles = Get-ChildItem $payload -File
if ($payloadFiles.Count -lt 5) { throw "Isi folder 'files' tidak lengkap." }

# 1. cari folder game
$game = $null
$cands = @(Find-GameCandidates)
$tokyo = @($cands | Where-Object { $_ -like '*Tokyo*' })
if ($tokyo.Count -ge 1) { $game = $tokyo[0] }
elseif ($cands.Count -eq 1) { $game = $cands[0] }
elseif ($cands.Count -gt 1) {
    Write-Warn2 'Ditemukan beberapa folder Coffee Talk:'
    for ($i = 0; $i -lt $cands.Count; $i++) { Write-Host ("  [{0}] {1}" -f ($i + 1), $cands[$i]) }
    $n = Read-Host 'Pilih nomor folder Coffee Talk Tokyo'
    $idx = [int]$n - 1
    if ($idx -ge 0 -and $idx -lt $cands.Count) { $game = $cands[$idx] }
}

if ($game) {
    Write-Ok ("Folder game terdeteksi: " + $game)
} else {
    Write-Warn2 'Folder game tidak terdeteksi otomatis. Silakan pilih folder instalasi Coffee Talk Tokyo.'
    $game = Pick-Folder 'Pilih folder game Coffee Talk Tokyo (yang berisi file .exe)'
    if (-not $game) { Write-Warn2 'Dibatalkan.'; exit 1 }
}

# 2. cari folder lokalisasi (tempat uiLocalization.csv berada)
Write-Info 'Mencari folder lokalisasi di dalam game...'
$target = Find-LocFolder $game
if (-not $target) {
    Write-Warn2 'uiLocalization.csv tidak ditemukan di dalam folder game tersebut.'
    $manual = Pick-Folder 'Pilih folder yang berisi uiLocalization.csv / Day101.csv (jika ada)'
    if (-not $manual) { Write-Warn2 'Dibatalkan.'; exit 1 }
    $target = Find-LocFolder $manual
    if (-not $target) { $target = $manual }
}
Write-Ok ("Folder lokalisasi: " + $target)
$backup = Join-Path $target $backupName

if ($Mode -eq 'restore') {
    if (-not (Test-Path $backup)) { Write-Warn2 'Backup tidak ditemukan. Tidak ada yang bisa dipulihkan.'; exit 1 }
    Get-ChildItem $backup -File | ForEach-Object { Copy-Item $_.FullName -Destination $target -Force }
    Write-Ok 'Selesai! File asli sudah dipulihkan.'
    exit 0
}

# 3. backup file asli (hanya sekali, supaya backup asli tidak tertimpa)
if (-not (Test-Path $backup)) {
    New-Item -ItemType Directory -Path $backup | Out-Null
    $n = 0
    foreach ($f in $payloadFiles) {
        $orig = Join-Path $target $f.Name
        if (Test-Path $orig) { Copy-Item $orig -Destination $backup -Force; $n++ }
    }
    Write-Ok ("Backup file asli dibuat ($n file) di: " + $backup)
} else {
    Write-Warn2 'Backup sudah ada sebelumnya, tidak ditimpa.'
}

# 4. salin terjemahan
$count = 0
foreach ($f in $payloadFiles) {
    Copy-Item $f.FullName -Destination $target -Force
    $count++
}
Write-Ok ("Selesai! $count file berhasil dipasang.")
Write-Host ''
Write-Info 'Buka game, masuk ke Options/Settings > Language, lalu pilih "Indonesian".'
Write-Host ''
