# ViceDealerships v1.0 一键简体中文汉化补丁

- **适用原版**：`ViceDealerships v1.0`（LibertyCity 闭源插件）
- **原版 `ViceDealerships.asi` SHA-256**：`940BEC3746DB2E671EFEB1CB68D04BD7C7C7D0D3122E462BF5E42E51E87C0454`
- **版权说明**：本目录**不包含** `ViceDealerships.asi` 文件，仅提供本地原地汉化脚本与已汉化的车行展台配置文件 `ViceDealerships_stands.ini`。

## 汉化内容
- 32 条车行菜单、车行目录、价格提示、购买确认、余额不足、改装店登记提示（经 VISE DirectWrite 叠层渲染中文）；
- `ViceDealerships_stands.ini` 中的车行地图图标与展台名称（`车行 #1..#15`、`展车牌`、`车行目录`）。

## 使用方法
1. 确保已关闭游戏与 VODKA 启动器；
2. 双击 `run_patch_vicedealerships.bat`（或将 `ViceDealerships.asi` 拖到 `.bat` 上），脚本自动备份原版并原地汉化；
3. 将同目录的 `ViceDealerships_stands.ini` 覆盖到 VODKA 的 `mods\ViceDealerships_stands.ini`（可选，用于汉化地图车行图标名）。
4. 如需还原英文原版，运行：`powershell -ExecutionPolicy Bypass -File patch_vicedealerships_zh.ps1 -Restore`。
