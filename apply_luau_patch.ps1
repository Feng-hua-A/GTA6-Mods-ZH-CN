param(
    [Parameter(Mandatory = $true)]
    [string]$MapPath,
    [string]$TargetPath = "",
    [switch]$Restore
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $MapPath)) {
    throw "未找到汉化字典文件: $MapPath"
}

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$map = [System.IO.File]::ReadAllText((Resolve-Path $MapPath).Path, $utf8NoBom) | ConvertFrom-Json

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

$target = Resolve-Target $TargetPath $map.target_name $map.candidates
$bak = "$target.en.bak"

if ($Restore) {
    if (-not (Test-Path $bak)) { throw "未找到备份文件: $bak" }
    Copy-Item $bak $target -Force
    Write-Host "[完成] 已从备份还原原版: $target" -ForegroundColor Green
    exit 0
}

# Read current target; if no backup exists yet, back it up.
# If backup already exists, check if user updated target with a newer English upstream file:
# when current target has no Chinese chars from this patch (or user replaced it), refresh backup.
$curText = [System.IO.File]::ReadAllText($target, $utf8NoBom)
$alreadyPatched = $false
if ($map.marker -and $curText.Contains($map.marker)) {
    $alreadyPatched = $true
}

if (-not (Test-Path $bak)) {
    Copy-Item $target $bak -Force
    Write-Host "[备份] 已备份原版到: $bak" -ForegroundColor Cyan
} elseif (-not $alreadyPatched) {
    Copy-Item $target $bak -Force
    Write-Host "[更新备份] 检测到上游新版原文件，已刷新备份: $bak" -ForegroundColor Cyan
} else {
    Write-Host "[信息] 检测到已打过补丁，将基于原版备份重新应用最新字典..." -ForegroundColor Yellow
}

$text = [System.IO.File]::ReadAllText($bak, $utf8NoBom)
# Normalize to LF during matching, then preserve original EOL style
$useCrLf = $text.Contains("`r`n")
$norm = $text.Replace("`r`n", "`n")

$applied = 0
$skipped = 0
$total = $map.replacements.Count

foreach ($rule in $map.replacements) {
    $orig = [string]$rule.orig
    $zh = [string]$rule.zh
    if ($norm.Contains($orig)) {
        $norm = $norm.Replace($orig, $zh)
        $applied++
    } else {
        $skipped++
    }
}

if ($applied -eq 0) {
    throw "未命中任何可替换词条（0/$total），可能目标文件不是 $($map.mod_name) 或上游已完全重构。已中止写入。"
}

if ($useCrLf) {
    $norm = $norm.Replace("`n", "`r`n")
}

[System.IO.File]::WriteAllText($target, $norm, $utf8NoBom)

Write-Host "[成功] $($map.mod_name) 简体中文补丁已应用！" -ForegroundColor Green
Write-Host "       目标文件: $target"
Write-Host "       命中词条: $applied / $total（跳过 $skipped 条，通常为上游版本微调）"
Write-Host "       如需还原英文原版，请带 -Restore 参数运行或将 .en.bak 改回原名。"
