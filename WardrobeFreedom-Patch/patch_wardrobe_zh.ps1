param(
    [string]$TargetPath = "",
    [switch]$Restore
)

$ErrorActionPreference = "Stop"

function Resolve-Target([string]$PathArg, [string]$DefaultName, [string[]]$Candidates) {
    if ($PathArg -and (Test-Path $PathArg)) { return (Resolve-Path $PathArg).Path }
    foreach ($c in $Candidates) {
        if (Test-Path $c) { return (Resolve-Path $c).Path }
    }
    $inputPath = Read-Host "请输入 $DefaultName 的完整路径（可直接把文件拖进窗口后回车）"
    $inputPath = $inputPath.Trim('"').Trim()
    if (-not (Test-Path $inputPath)) { throw "未找到文件: $inputPath" }
    return (Resolve-Path $inputPath).Path
}

function Find-CStringOffset([byte[]]$Buf, [byte[]]$Needle, [int]$HintOff) {
    # Fast path: check hint offset first
    if ($HintOff -ge 0 -and ($HintOff + $Needle.Length) -lt $Buf.Length -and $Buf[$HintOff + $Needle.Length] -eq 0) {
        $match = $true
        for ($i = 0; $i -lt $Needle.Length; $i++) {
            if ($Buf[$HintOff + $i] -ne $Needle[$i]) { $match = $false; break }
        }
        if ($match) { return $HintOff }
    }
    # Fallback: scan full binary for unique NUL-terminated C string
    $hits = @()
    $limit = $Buf.Length - $Needle.Length - 1
    for ($pos = 0; $pos -le $limit; $pos++) {
        if ($Buf[$pos] -ne $Needle[0] -or $Buf[$pos + $Needle.Length] -ne 0) { continue }
        $ok = $true
        for ($j = 1; $j -lt $Needle.Length; $j++) {
            if ($Buf[$pos + $j] -ne $Needle[$j]) { $ok = $false; break }
        }
        if ($ok) { $hits += $pos }
    }
    if ($hits.Count -eq 1) { return $hits[0] }
    if ($hits.Count -gt 1) { throw "在二进制中找到多处匹配（$($hits.Count) 处），为安全起见中止写入。" }
    return -1
}

$target = Resolve-Target $TargetPath "WardrobeFreedom.asi" @(
    ".\WardrobeFreedom.asi",
    ".\plugins\WardrobeFreedom.asi",
    "E:\Game\VODKA\plugins\WardrobeFreedom.asi",
    "C:\VODKA\plugins\WardrobeFreedom.asi",
    "D:\VODKA\plugins\WardrobeFreedom.asi"
)

$bak = "$target.en.bak"

if ($Restore) {
    if (-not (Test-Path $bak)) { throw "未找到备份文件: $bak" }
    Copy-Item $bak $target -Force
    Write-Host "[完成] 已从备份还原英文原版: $target" -ForegroundColor Green
    exit 0
}

$latin1 = [System.Text.Encoding]::GetEncoding("ISO-8859-1")
$utf8 = New-Object System.Text.UTF8Encoding($false)

# If user updated WardrobeFreedom.asi to a newer upstream binary, refresh backup automatically
$curBytes = [System.IO.File]::ReadAllBytes($target)
$probe = $latin1.GetBytes("Toggle upper / R3: Toggle lower")
$hasEn = (Find-CStringOffset $curBytes $probe 0x2d2f8) -ge 0

if (-not (Test-Path $bak)) {
    Copy-Item $target $bak -Force
    Write-Host "[备份] 已备份原版到: $bak" -ForegroundColor Cyan
} elseif ($hasEn) {
    Copy-Item $target $bak -Force
    Write-Host "[更新备份] 检测到上游新版原文件，已刷新备份: $bak" -ForegroundColor Cyan
}

$bytes = [System.IO.File]::ReadAllBytes($bak)

$patches = @(
    @{ Hint = 0x2d2f8; Orig = "Toggle upper / R3: Toggle lower";    Zh = "脱穿上衣 / C: 脱穿下装" },
    @{ Hint = 0x2d318; Orig = "U: Toggle upper / O: Toggle lower"; Zh = "U: 脱穿上衣 / O: 脱穿下装" }
)

$applied = 0
foreach ($p in $patches) {
    $origBytes = $latin1.GetBytes($p.Orig)
    $off = Find-CStringOffset $bytes $origBytes $p.Hint
    if ($off -lt 0) {
        throw ("未找到原版文本 '{0}'，请确认目标文件为原版 WardrobeFreedom.asi。" -f $p.Orig)
    }
    $zhBytes = $utf8.GetBytes($p.Zh)
    if ($zhBytes.Length -gt $origBytes.Length) {
        throw ("中文 '{0}' 字节数({1})超过原位上限({2})！" -f $p.Zh, $zhBytes.Length, $origBytes.Length)
    }
    [Array]::Copy($zhBytes, 0, $bytes, $off, $zhBytes.Length)
    for ($i = $zhBytes.Length; $i -le $origBytes.Length; $i++) {
        $bytes[$off + $i] = 0
    }
    $applied++
}

[System.IO.File]::WriteAllBytes($target, $bytes)
$newSha = (Get-FileHash $target -Algorithm SHA256).Hash
Write-Host "[成功] WardrobeFreedom 武器店/衣橱底栏已完成简体中文汉化（共 $applied 条）！" -ForegroundColor Green
Write-Host "       文件: $target"
Write-Host "       SHA-256: $newSha"
