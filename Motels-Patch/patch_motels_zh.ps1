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

function Find-CStringOffset([byte[]]$Buf, [byte[]]$Needle) {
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

$target = Resolve-Target $TargetPath "Motels.dll" @(
    ".\Motels.dll",
    ".\mods\Motels.dll",
    "E:\Game\VODKA\mods\Motels.dll",
    "C:\VODKA\mods\Motels.dll",
    "D:\VODKA\mods\Motels.dll"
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

# Auto-refresh backup when user drops in a newer upstream Motels.dll
$curBytes = [System.IO.File]::ReadAllBytes($target)
$probe = $latin1.GetBytes("Unlock Room")
$hasEn = (Find-CStringOffset $curBytes $probe) -ge 0

if (-not (Test-Path $bak)) {
    Copy-Item $target $bak -Force
    Write-Host "[备份] 已备份原版到: $bak" -ForegroundColor Cyan
} elseif ($hasEn) {
    Copy-Item $target $bak -Force
    Write-Host "[更新备份] 检测到上游新版原文件，已刷新备份: $bak" -ForegroundColor Cyan
}

$bytes = [System.IO.File]::ReadAllBytes($bak)

$patches = @(
    @{ Orig = "Unlock Room";         Zh = "开房门" },
    @{ Orig = "Rent Room (`$%d)";    Zh = "租房 (`$%d)" },
    @{ Orig = "Rent Room (Free)";    Zh = "租房 (免费)" },
    @{ Orig = "Not Enough Money";    Zh = "余额不足" },
    @{ Orig = "Payment Unavailable"; Zh = "暂无法支付" },
    @{ Orig = "Payment Unclear";     Zh = "支付异常" }
)

$applied = 0
foreach ($p in $patches) {
    $origBytes = $latin1.GetBytes($p.Orig)
    $off = Find-CStringOffset $bytes $origBytes
    if ($off -lt 0) {
        throw ("未找到原版文本 '{0}'，请确认目标文件为原版 Leonida Motels 的 Motels.dll。" -f $p.Orig)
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
Write-Host "[成功] Leonida Motels 已完成跨版本简体中文汉化（共 $applied 条）！" -ForegroundColor Green
Write-Host "       文件: $target"
Write-Host "       SHA-256: $newSha"
