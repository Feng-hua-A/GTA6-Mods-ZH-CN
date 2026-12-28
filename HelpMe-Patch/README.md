# Help Me!（911 报警/急救/消防/拖车）简体中文补丁

本目录不分发上游原版 `.luau` 脚本，仅提供轻量文本替换补丁，适配官方 `v1.1.0+` 版本（不会覆盖上游新版逻辑）。

## 使用方法
1. 从官方仓库 [keiranross/HelpMe](https://github.com/keiranross/HelpMe/releases) 下载并安装最新版原版 `scripts/helpme.luau`。
2. 下载本仓库（保留根目录的 `apply_luau_patch.ps1` 和本目录），双击 `run_patch_helpme.bat`，或将 `helpme.luau` 直接拖到 `run_patch_helpme.bat` 上。
3. 脚本会自动备份 `.en.bak` 并原地汉化 29 处手机联系人、服务菜单与调度提示文本。

## 还原英文原版
```powershell
powershell -ExecutionPolicy Bypass -File ..\apply_luau_patch.ps1 -MapPath .\helpme_zh.json -TargetPath "你的\helpme.luau" -Restore
```
