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

if (-not (Test-Path $bak)) {
    Copy-Item $target $bak -Force
    Write-Host "[备份] 已备份原版到: $bak" -ForegroundColor Cyan
}

$bytes = [System.IO.File]::ReadAllBytes($bak)
$expectedSha = "1A5703112472D065D840DA705432EA20C1FDD7B044048E4D94935F515B248032"
$actualSha = (Get-FileHash $bak -Algorithm SHA256).Hash
if ($actualSha -ne $expectedSha) {
    Write-Host "[警告] 文件 SHA-256 与 Motels v0.7.2 原版不完全一致，将按偏移校验安全检查..." -ForegroundColor Yellow
}

$patches = @(
    @{ Off = 0x5bc9f; Orig = "Unlock Room";         Zh = "开房门" },
    @{ Off = 0x5bcab; Orig = "Rent Room (`$%d)";    Zh = "租房 (`$%d)" },
    @{ Off = 0x5bcbb; Orig = "Rent Room (Free)";    Zh = "租房 (免费)" },
    @{ Off = 0x5bd1f; Orig = "Not Enough Money";    Zh = "余额不足" },
    @{ Off = 0x5bd55; Orig = "Payment Unavailable"; Zh = "暂无法支付" },
    @{ Off = 0x5bda5; Orig = "Payment Unclear";     Zh = "支付异常" }
)

$latin1 = [System.Text.Encoding]::GetEncoding("ISO-8859-1")
$utf8 = New-Object System.Text.UTF8Encoding($false)

foreach ($p in $patches) {
    $origBytes = $latin1.GetBytes($p.Orig)
    $off = $p.Off
    if ($off + $origBytes.Length -ge $bytes.Length) {
        throw "文件长度不匹配，可能不是 Leonida Motels v0.7.2。"
    }
    for ($i = 0; $i -lt $origBytes.Length; $i++) {
        if ($bytes[$off + $i] -ne $origBytes[$i]) {
            throw ("偏移 0x{0:X} 处文本不匹配（期望 '{1}'），已中止以防损坏文件！" -f $off, $p.Orig)
        }
    }
    if ($bytes[$off + $origBytes.Length] -ne 0) {
        throw ("偏移 0x{0:X} 处缺少结束符，已中止！" -f $off)
    }
    $zhBytes = $utf8.GetBytes($p.Zh)
    if ($zhBytes.Length -gt $origBytes.Length) {
        throw ("中文 '{0}' 字节数({1})超过原位上限({2})！" -f $p.Zh, $zhBytes.Length, $origBytes.Length)
    }
    [Array]::Copy($zhBytes, 0, $bytes, $off, $zhBytes.Length)
    for ($i = $zhBytes.Length; $i -le $origBytes.Length; $i++) {
        $bytes[$off + $i] = 0
    }
}

[System.IO.File]::WriteAllBytes($target, $bytes)
$newSha = (Get-FileHash $target -Algorithm SHA256).Hash
Write-Host "[成功] Leonida Motels v0.7.2 已完成简体中文汉化（共 $($patches.Count) 条）！" -ForegroundColor Green
Write-Host "       文件: $target"
Write-Host "       SHA-256: $newSha"