# Leonida Motels v0.7.2 一键简体中文汉化补丁

- **适用原版**：`Leonida Motels v0.7.2`（[sjackp/leonida-motels](https://github.com/sjackp/leonida-motels)）
- **原版 `Motels.dll` SHA-256**：`1A5703112472D065D840DA705432EA20C1FDD7B044048E4D94935F515B248032`
- **版权说明**：因原作者声明 `All rights reserved`，本目录**不包含** `Motels.dll` 文件，仅提供本地一键补丁脚本。

## 汉化内容（6 条全部插件提示）
- `Rent Room ($%d)` → `租房 ($%d)`
- `Rent Room (Free)` → `租房 (免费)`
- `Unlock Room` → `开房门`
- `Not Enough Money` → `余额不足`
- `Payment Unavailable` → `暂无法支付`
- `Payment Unclear` → `支付异常`

*(注：房内睡觉与衣柜使用 GTA 6 原生界面，中文版游戏原本即为中文。)*

## 使用方法
1. 确保已关闭游戏与 VODKA 启动器；
2. 双击 `run_patch_motels.bat`（或将 `Motels.dll` 直接拖到 `.bat` 图标上）；
3. 脚本会自动在同目录生成 `Motels.dll.en.bak` 备份并完成汉化；
4. 如需还原英文原版，运行：`powershell -ExecutionPolicy Bypass -File patch_motels_zh.ps1 -Restore`。
