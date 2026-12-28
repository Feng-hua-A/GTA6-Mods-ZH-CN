# Leonida Films（列奥尼达影业）简体中文补丁

本目录不分发上游原版 `.luau` 脚本，仅提供轻量文本替换补丁，包含 266 条简体中文手机 App、通告与通知汉化规则。

## 使用方法
1. 从原作者处下载并安装原版 `scripts/leonida_films.luau`。
2. 下载本仓库（保留根目录的 `apply_luau_patch.ps1` 和本目录），双击 `run_patch_leonida_films.bat`，或将 `leonida_films.luau` 拖到 `.bat` 上。
3. 脚本会自动备份 `.en.bak` 并原地汉化，跳过上游新版未匹配行而不破坏脚本运行。

## 还原英文原版
```powershell
powershell -ExecutionPolicy Bypass -File ..\apply_luau_patch.ps1 -MapPath .\leonida_films_zh.json -TargetPath "你的\leonida_films.luau" -Restore
```
