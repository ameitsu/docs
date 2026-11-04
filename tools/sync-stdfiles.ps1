# ============================================================
#  站务文件同步检查
#
#  扫描 ../cyberpark/站务文件/ 下的 .txt 文件（【站务x号】格式）
#  对比 docs/stdfiles/ 里已转写的 md，报告状态。
#
#  本脚本【只检测、只报告】，不自动转写、不自动改文件。
#  转写需要理解内容，由 Clare 完成。
# ============================================================
chcp 65001 > $null
$ErrorActionPreference = 'Stop'
$OutputEncoding = [System.Text.Encoding]::UTF8

# ---------- 路径 ----------
$docsRoot   = Split-Path -Parent $PSScriptRoot
if (-not $docsRoot) { $docsRoot = $PSScriptRoot }
$repoRoot   = Split-Path -Parent $docsRoot
$stdSrcDir  = Join-Path $repoRoot 'cyberpark\站务文件'
$stdMdDir   = Join-Path $docsRoot 'docs\stdfiles'
$syncJson   = Join-Path $stdMdDir 'std-sync.json'

Write-Host ''
Write-Host '  ============================================' -ForegroundColor Cyan
Write-Host '     STDFILE SYNC CHECK' -ForegroundColor Cyan
Write-Host '  ============================================' -ForegroundColor Cyan
Write-Host ''

# ---------- 前置检查 ----------
if (-not (Test-Path $stdSrcDir)) {
    Write-Host '  [ERROR] 站务文件源目录不存在：' -ForegroundColor Red
    Write-Host "          $stdSrcDir" -ForegroundColor Red
    Write-Host ''
    Read-Host '  Press Enter to exit'
    exit 1
}

# ---------- 读取已有记录 ----------
$sync = @{}
if (Test-Path $syncJson) {
    try {
        $raw = Get-Content $syncJson -Raw -Encoding UTF8 | ConvertFrom-Json
        foreach ($p in $raw.PSObject.Properties) {
            if ($p.Name -ne '_comment') { $sync[$p.Name] = $p.Value }
        }
    } catch {
        Write-Host '  [WARN] std-sync.json 解析失败，按空记录处理' -ForegroundColor Yellow
    }
}

# ---------- 扫描源文件 ----------
$srcFiles = Get-ChildItem $stdSrcDir -Filter '*.txt' -File

$found     = @()   # 已转写
$needNew   = @()   # 新文件，待转写
$needUpd   = @()   # 源文件变了，待更新
$skipped   = @()   # 不公开
$noNumber  = @()   # 没有编号标记

foreach ($f in $srcFiles) {
    # 只读前几行找编号
    $head = Get-Content $f.FullName -Encoding UTF8 -TotalCount 5 -ErrorAction SilentlyContinue
    $tag  = $null
    foreach ($ln in $head) {
        if ($ln -match '【站务\s*(\d+)\s*号([^】]*)】') {
            $tag = @{
                Num      = [int]$matches[1]
                Extra    = $matches[2].Trim()
                Raw      = $matches[0]
            }
            break
        }
    }
    if (-not $tag) { $noNumber += $f.Name; continue }

    # 不公开的跳过
    if ($tag.Extra -match '不公开') { $skipped += [PSCustomObject]@{ Num = $tag.Num; File = $f.Name }; continue }

    $num    = $tag.Num
    $hash   = (Get-FileHash $f.FullName -Algorithm MD5).Hash

    if ($sync.ContainsKey([string]$num)) {
        $rec = $sync[[string]$num]
        $mdPath = Join-Path $stdMdDir $rec.md
        if (-not (Test-Path $mdPath)) {
            $needNew += [PSCustomObject]@{ Num = $num; File = $f.Name; Md = $rec.md; Note = 'md 缺失' }
        } elseif ($rec.srcHash -and $rec.srcHash -ne $hash) {
            $needUpd += [PSCustomObject]@{ Num = $num; File = $f.Name; Md = $rec.md }
        } else {
            $found += [PSCustomObject]@{ Num = $num; File = $f.Name; Md = $rec.md }
        }
    } else {
        $needNew += [PSCustomObject]@{ Num = $num; File = $f.Name; Md = $null; Note = '未转写' }
    }
}

# ---------- 输出 ----------
Write-Host ('  源文件 .txt       : ' + $srcFiles.Count) -ForegroundColor Gray
Write-Host ('  已转写且最新      : ' + $found.Count)   -ForegroundColor Green
Write-Host ('  待转写（新）      : ' + $needNew.Count) -ForegroundColor Yellow
Write-Host ('  待更新（源已改）  : ' + $needUpd.Count) -ForegroundColor Magenta
Write-Host ('  跳过（不公开）    : ' + $skipped.Count) -ForegroundColor DarkGray
Write-Host ''

$any = $false

if ($needNew.Count -gt 0) {
    $any = $true
    Write-Host '  --------------------------------------------' -ForegroundColor Yellow
    Write-Host '   需要【新转写】的文件：' -ForegroundColor Yellow
    Write-Host '  --------------------------------------------' -ForegroundColor Yellow
    foreach ($x in $needNew) {
        Write-Host ("   站务{0}号   {1}" -f $x.Num, $x.File) -ForegroundColor White
        Write-Host ("              → 请转写为 std-{0:D2}-<英文名>.md" -f $x.Num) -ForegroundColor DarkGray
    }
    Write-Host ''
}

if ($needUpd.Count -gt 0) {
    $any = $true
    Write-Host '  --------------------------------------------' -ForegroundColor Magenta
    Write-Host '   源文件已改动，需要【更新】的：' -ForegroundColor Magenta
    Write-Host '  --------------------------------------------' -ForegroundColor Magenta
    foreach ($x in $needUpd) {
        Write-Host ("   站务{0}号   {1}  →  {2}" -f $x.Num, $x.File, $x.Md) -ForegroundColor White
    }
    Write-Host ''
}

if ($noNumber.Count -gt 0) {
    Write-Host '  --------------------------------------------' -ForegroundColor DarkGray
    Write-Host '   没有【站务x号】标记，已忽略：' -ForegroundColor DarkGray
    foreach ($n in $noNumber) { Write-Host ("     " + $n) -ForegroundColor DarkGray }
    Write-Host ''
}

if ($skipped.Count -gt 0) {
    Write-Host '  --------------------------------------------' -ForegroundColor DarkGray
    Write-Host '   不公开，已跳过：' -ForegroundColor DarkGray
    foreach ($s in $skipped) { Write-Host ("     站务{0}号   {1}" -f $s.Num, $s.File) -ForegroundColor DarkGray }
    Write-Host ''
}

if (-not $any) {
    Write-Host '  ✓ 全部站务文件都已转写且是最新的。' -ForegroundColor Green
    Write-Host ''
}

if ($found.Count -gt 0) {
    Write-Host '  --------------------------------------------' -ForegroundColor DarkGray
    Write-Host '   已同步：' -ForegroundColor DarkGray
    foreach ($f in ($found | Sort-Object Num)) {
        Write-Host ("     站务{0}号   {1}  →  {2}" -f $f.Num, $f.File, $f.Md) -ForegroundColor DarkGray
    }
    Write-Host ''
}

Read-Host '  Press Enter to exit'
