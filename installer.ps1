param([ValidateSet('install','restore')][string]$Mode = 'install')
$ErrorActionPreference = 'Stop'
$here       = Split-Path -Parent $MyInvocation.MyCommand.Path
$payload    = Join-Path $here 'files'
$backupName = '_backup_original_ID'

function Write-Info($m)  { Write-Host $m -ForegroundColor Cyan }
function Write-Ok($m)    { Write-Host $m -ForegroundColor Green }
function Write-Warn2($m) { Write-Host $m -ForegroundColor Yellow }
function Fail($m)        { Write-Host ''; Write-Host $m -ForegroundColor Red; exit 1 }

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
    foreach ($drive in 'D','E','F','G') {
        if (Test-Path -LiteralPath ($drive + ':\')) {
            $libs.Add($drive + ':\SteamLibrary')
            $libs.Add($drive + ':\Steam')
        }
    }
    $found = @()
    foreach ($l in ($libs | Select-Object -Unique)) {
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

if (-not (Test-Path $payload)) { Fail "Folder 'files' tidak ditemukan di samping installer. Ekstrak dulu seluruh zip." }
$payloadFiles = @(Get-ChildItem $payload -File)
if ($payloadFiles.Count -lt 5) { Fail "Isi folder 'files' tidak lengkap." }

# 0. pastikan game tidak sedang berjalan
$running = Get-Process -ErrorAction SilentlyContinue | Where-Object { $_.ProcessName -like '*Coffee*Talk*' }
if ($running) { Fail 'Game sedang berjalan. Tutup game lalu jalankan ulang installer.' }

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
    $idx = 0
    if ([int]::TryParse($n, [ref]$idx) -and $idx -ge 1 -and $idx -le $cands.Count) { $game = $cands[$idx - 1] }
}

if ($game) {
    Write-Ok ("Folder game terdeteksi: " + $game)
} else {
    Write-Warn2 'Folder game tidak terdeteksi otomatis. Silakan pilih folder instalasi Coffee Talk Tokyo.'
    $game = Pick-Folder 'Pilih folder game Coffee Talk Tokyo (yang berisi file .exe)'
    if (-not $game) { Write-Warn2 'Dibatalkan.'; exit 1 }
}

# 2. cari folder lokalisasi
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

# pastikan ini benar-benar folder lokalisasi Coffee Talk Tokyo
if (-not (Test-Path -LiteralPath (Join-Path $target 'Day101.csv'))) {
    Write-Warn2 'Day101.csv tidak ada di folder ini, mungkin ini bukan folder Coffee Talk Tokyo.'
    $a = Read-Host 'Tetap lanjutkan? (y/n)'
    if ($a -notmatch '^[yY]') { Write-Warn2 'Dibatalkan.'; exit 1 }
}
$backup = Join-Path $target $backupName

# ---------- RESTORE ----------
if ($Mode -eq 'restore') {
    if (-not (Test-Path $backup)) { Fail 'Backup tidak ditemukan. Tidak ada yang bisa dipulihkan.' }
    try {
        foreach ($f in $payloadFiles) {
            $b = Join-Path $backup $f.Name
            $t = Join-Path $target $f.Name
            if (Test-Path -LiteralPath $b) { Copy-Item -LiteralPath $b -Destination $t -Force }
            elseif (Test-Path -LiteralPath $t) { Remove-Item -LiteralPath $t -Force }  # file tambahan (mis. bendera)
        }
    } catch {
        Fail ("Gagal memulihkan file: " + $_.Exception.Message + "`nPastikan game ditutup.")
    }
    Write-Ok 'Selesai! File asli sudah dipulihkan.'
    exit 0
}

# ---------- INSTALL ----------
# 3. backup file asli (hanya sekali, supaya backup asli tidak tertimpa)
try {
    if (-not (Test-Path $backup)) {
        New-Item -ItemType Directory -Path $backup | Out-Null
        $n = 0
        foreach ($f in $payloadFiles) {
            $orig = Join-Path $target $f.Name
            if (Test-Path -LiteralPath $orig) { Copy-Item -LiteralPath $orig -Destination $backup -Force; $n++ }
        }
        Write-Ok ("Backup file asli dibuat ($n file) di: " + $backup)
    } else {
        Write-Warn2 'Backup sudah ada sebelumnya, tidak ditimpa.'
    }
} catch {
    Fail ("Gagal membuat backup: " + $_.Exception.Message + "`nJika game ada di Program Files, jalankan install.bat sebagai Administrator.")
}

# 4. salin terjemahan + verifikasi
$count = 0
try {
    foreach ($f in $payloadFiles) {
        $dest = Join-Path $target $f.Name
        Copy-Item -LiteralPath $f.FullName -Destination $dest -Force
        if ((Get-FileHash -LiteralPath $f.FullName).Hash -ne (Get-FileHash -LiteralPath $dest).Hash) {
            throw "Verifikasi gagal untuk $($f.Name)"
        }
        $count++
    }
} catch {
    Fail ("Gagal menyalin file: " + $_.Exception.Message + "`nPastikan game ditutup. Jika folder ada di Program Files, jalankan install.bat sebagai Administrator.")
}

Write-Ok ("Selesai! $count file berhasil dipasang dan diverifikasi.")
Write-Host ''
Write-Info 'Buka game, masuk ke Options/Settings > Language, lalu pilih "Indonesian".'
Write-Host ''