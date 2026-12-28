# WardrobeFreedom（自由衣橱 / 武器店底栏提示）简体中文补丁

用于原地汉化 `plugins/WardrobeFreedom.asi` 在商店/武器店右下角显示的 `Toggle upper / R3: Toggle lower` 等英文按键提示。采用特征字符串自动搜索（不依赖固定偏移），小版本更新亦可自动匹配。

## 使用方法
1. 先退出游戏，确认已安装原版 `plugins/WardrobeFreedom.asi`。
2. 双击 `run_patch_wardrobe.bat`，或将 `WardrobeFreedom.asi` 直接拖到 `run_patch_wardrobe.bat` 上。
3. 脚本会自动生成 `.en.bak` 原版备份并原地安全写入 UTF-8 简体中文提示。

## 还原英文原版
```powershell
powershell -ExecutionPolicy Bypass -File .\patch_wardrobe_zh.ps1 -TargetPath "你的\WardrobeFreedom.asi" -Restore
```
