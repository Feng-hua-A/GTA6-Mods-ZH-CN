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

$target = Resolve-Target $TargetPath "ViceDealerships.asi" @(
    ".\ViceDealerships.asi",
    ".\plugins\ViceDealerships.asi",
    "E:\Game\VODKA\plugins\ViceDealerships.asi",
    "C:\VODKA\plugins\ViceDealerships.asi",
    "D:\VODKA\plugins\ViceDealerships.asi"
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
$expectedSha = "940BEC3746DB2E671EFEB1CB68D04BD7C7C7D0D3122E462BF5E42E51E87C0454"
$actualSha = (Get-FileHash $bak -Algorithm SHA256).Hash
if ($actualSha -ne $expectedSha) {
    Write-Host "[警告] 文件 SHA-256 与 ViceDealerships v1.0 原版不完全一致，将按偏移校验安全检查..." -ForegroundColor Yellow
}

$patches = @(
    @{ Off = 0x23088; Orig = "Dealership";                                                                           Zh = "车行"; Exact = $false },
    @{ Off = 0x236d0; Orig = "Not enough funds in BuckMe account! Required: `$";                                     Zh = "BuckMe 账户余额不足!购车需要支付: `$"; Exact = $true },
    @{ Off = 0x23730; Orig = ")! Register at Pay 'n' Spray!";                                                        Zh = ")!请去喷漆改装店登记"; Exact = $true },
    @{ Off = 0x23750; Orig = " purchased (-`$";                                                                      Zh = " 已购买 (-`$"; Exact = $true },
    @{ Off = 0x23798; Orig = " (see ViceHook.log).";                                                                 Zh = "(详见ViceHook.log)"; Exact = $true },
    @{ Off = 0x237b0; Orig = "Failed to spawn ";                                                                     Zh = "生成失败： "; Exact = $true },
    @{ Off = 0x23880; Orig = "DEALERSHIP: ";                                                                         Zh = " 汽车行: "; Exact = $true },
    @{ Off = 0x238b8; Orig = "DEALERSHIP CATALOG (PREVIEW / [F6])";                                                  Zh = "车行目录（预览 / [F6]）"; Exact = $false },
    @{ Off = 0x238dc; Orig = "All";                                                                                  Zh = "全"; Exact = $false },
    @{ Off = 0x238e0; Orig = "< %s | Filter: %s (%d) >";                                                             Zh = "< %s | 筛选: %s (%d) >"; Exact = $false },
    @{ Off = 0x23928; Orig = "< Category: %s (%d vehicles) >";                                                       Zh = "< 分类: %s（%d 辆）>"; Exact = $false },
    @{ Off = 0x23970; Orig = "Buy %s %s?";                                                                           Zh = "买%s %s?"; Exact = $false },
    @{ Off = 0x23990; Orig = "Buy %s?";                                                                              Zh = "买%s?"; Exact = $false },
    @{ Off = 0x239a8; Orig = "DEALERSHIP";                                                                           Zh = "车行"; Exact = $false },
    @{ Off = 0x239d0; Orig = "Top Speed";                                                                            Zh = "极速"; Exact = $false },
    @{ Off = 0x239e8; Orig = "Accel.";                                                                               Zh = "加速"; Exact = $false },
    @{ Off = 0x239f0; Orig = "Handling";                                                                             Zh = "操控"; Exact = $false },
    @{ Off = 0x23a60; Orig = "Note: Register at Pay 'n' Spray (not included) - or it won't show in Scooter Bros!";   Zh = "提示：需去喷漆店登记（费用另计），否则不显示在手机里！"; Exact = $false },
    @{ Off = 0x23abc; Orig = "BUY";                                                                                  Zh = "买"; Exact = $false },
    @{ Off = 0x23adc; Orig = "CANCEL";                                                                               Zh = "取消"; Exact = $false },
    @{ Off = 0x23b00; Orig = "VEHICLE PURCHASED";                                                                    Zh = "车辆已购买"; Exact = $false },
    @{ Off = 0x23b58; Orig = "Ready at the parking lot  -  Register at Pay 'n' Spray!";                              Zh = "已送达停车场 - 请前往喷漆店登记！"; Exact = $false },
    @{ Off = 0x23bc0; Orig = "Press [E] to open the Dealership Catalog";                                             Zh = "按 [E] 打开车行目录"; Exact = $false },
    @{ Off = 0x23c00; Orig = "[Left/Right]";                                                                         Zh = "[左/右]"; Exact = $false },
    @{ Off = 0x23c38; Orig = "No vehicles in this selection.";                                                       Zh = "当前分类暂无车辆。"; Exact = $false },
    @{ Off = 0x23c98; Orig = "Select a vehicle and press [ENTER] to buy.";                                           Zh = "选择车辆后按 [ENTER] 购买。"; Exact = $false },
    @{ Off = 0x23d18; Orig = "[Up/Down] Select   |   [ENTER] Buy   |   [ESC] Close";                                 Zh = "[上/下] 选择 | [ENTER] 购买 | [ESC] 关闭"; Exact = $false },
    @{ Off = 0x23d70; Orig = "Press [E] -> Buy %s (`$%d)";                                                           Zh = "按 [E] 购买 %s (`$%d)"; Exact = $false },
    @{ Off = 0x23dc0; Orig = "Press [E] to open the Dealership Menu";                                                Zh = "按 [E] 打开车行菜单"; Exact = $false },
    @{ Off = 0x23e00; Orig = "[E / ENTER]  BUY";                                                                     Zh = "[E/ENTER] 购买"; Exact = $false },
    @{ Off = 0x23e30; Orig = "[ESC]  CANCEL";                                                                        Zh = "[ESC] 取消"; Exact = $false },
    @{ Off = 0x23e80; Orig = "[Up/Down] Select  |  [ENTER] Buy  |  [ESC] Close";                                     Zh = "[上/下] 选择 | [ENTER] 购买 | [ESC] 关闭"; Exact = $false }
)

$latin1 = [System.Text.Encoding]::GetEncoding("ISO-8859-1")
$utf8 = New-Object System.Text.UTF8Encoding($false)

foreach ($p in $patches) {
    $origBytes = $latin1.GetBytes($p.Orig)
    $off = $p.Off
    if ($off + $origBytes.Length -ge $bytes.Length) {
        throw "文件长度不匹配，可能不是 ViceDealerships v1.0。"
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
    if ($p.Exact -and $zhBytes.Length -ne $origBytes.Length) {
        throw ("定长片段 '{0}' 字节数({1})必须严格等于原长度({2})！" -f $p.Zh, $zhBytes.Length, $origBytes.Length)
    }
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
Write-Host "[成功] ViceDealerships v1.0 已完成简体中文汉化（共 $($patches.Count) 条）！" -ForegroundColor Green
Write-Host "       文件: $target"
Write-Host "       SHA-256: $newSha"