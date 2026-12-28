# No Honor（取消善恶值）简体中文补丁

本目录不分发上游原版 `.luau` 脚本，仅提供轻量文本替换补丁，适配官方任意 `v1.1.x+` 版本（不会因上游更新导致脚本降级）。

## 使用方法
1. 从官方仓库 [noburuboer/gta6-no-honor](https://github.com/noburuboer/gta6-no-honor/releases) 下载并安装最新版原版 `scripts/no_honor.luau`。
2. 下载本仓库（保留根目录的 `apply_luau_patch.ps1` 和本目录），双击 `run_patch_no_honor.bat`，或把你的 `no_honor.luau` 直接拖到 `run_patch_no_honor.bat` 图标上。
3. 脚本会自动创建 `.en.bak` 备份并原地应用 20 条简体中文菜单与提示文本；如后续官方升级，先覆盖官方新版再双击一次即可。

## 还原英文原版
```powershell
powershell -ExecutionPolicy Bypass -File ..\apply_luau_patch.ps1 -MapPath .\no_honor_zh.json -TargetPath "你的\no_honor.luau" -Restore
```
