# GTA 6 热门模组简体中文汉化补丁集（GTA6-Mods-ZH-CN）

面向 **GTA 6（Xbox Series v1.0.2.1 / VODKA / VISE）** 的社区模组**纯轻量简体中文补丁集**。

**为什么改成“纯补丁”模式**：上游模组更新极快，直接囤积修改后的整包 `.luau` / `.dll` / `.asi` 很容易滞后并覆盖新版功能。本仓库**不再分发任何上游模组原文件**——你只需永远从原作者处下载最新原版，再运行对应补丁脚本，即可在本地自动备份 `.en.bak` 并跨版本安全汉化。

> **VISF 独立汉化仓库（GPL-3.0 完整源码 + 预编译 `visf.dll`）**
> - 如果你在找 **VISF（VI Sex Framework / VISF-VISE-Port v1.2.0）** 的全量简体中文版（含 Esc 设置页、手机短信/Pester/Fappages、右下角互动与键位图标对齐修复、微软雅黑字体与按字换行），请前往独立仓库：**[Feng-hua-A/VISF-VISE-Port-ZH-CN](https://github.com/Feng-hua-A/VISF-VISE-Port-ZH-CN)**（可在 [Releases](https://github.com/Feng-hua-A/VISF-VISE-Port-ZH-CN/releases) 直接下载 `visf.dll`）。

---

## 一、一键简体中文补丁列表（上游尚无官方中文）

全部补丁均**原地增量替换**、自动备份 `.en.bak`、支持重复运行（上游升级后重跑一遍即可）及 `-Restore` 一键还原：

| 模组英文原名 | 中文俗称 / 功能 | 补丁目录 | 目标文件（VODKA 默认路径） | 补丁方式 | 原版出处 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Help Me!** | 911 报警/急救/消防 + 拖车 | [HelpMe-Patch/](./HelpMe-Patch/) | `scripts/helpme.luau` | JSON 规则补丁（29 条） | [keiranross/HelpMe](https://github.com/keiranross/HelpMe) |
| **No Honor** | 取消善恶值（锁定专业型） | [NoHonor-Patch/](./NoHonor-Patch/) | `scripts/no_honor.luau` | JSON 规则补丁（20 条） | [noburuboer/gta6-no-honor](https://github.com/noburuboer/gta6-no-honor) |
| **Leonida Films** | 列奥尼达影业（成人生涯） | [LeonidaFilms-Patch/](./LeonidaFilms-Patch/) | `scripts/leonida_films.luau` | JSON 规则补丁（266 条） | LibertyCity / kziox |
| **Leonida Motels** | 列奥尼达汽车旅馆（13 间房） | [Motels-Patch/](./Motels-Patch/) | `mods/Motels.dll` | 原地安全二进制补丁（6 条） | [sjackp/leonida-motels](https://github.com/sjackp/leonida-motels) |
| **ViceDealerships** | 罪恶城车行（展台买车/目录） | [ViceDealerships-Patch/](./ViceDealerships-Patch/) | `plugins/ViceDealerships.asi` + `mods/ViceDealerships_stands.ini` | 原地安全二进制补丁（32 条）+ 中文展车配置 | LibertyCity |
| **WardrobeFreedom** | 自由衣橱（武器店/商店底栏提示） | [WardrobeFreedom-Patch/](./WardrobeFreedom-Patch/) | `plugins/WardrobeFreedom.asi` | 特征搜索二进制补丁（2 条） | LibertyCity |

---

## 二、已合并进官方版 / 自带官方中文（直接下官方最新原版即可）

以下模组**不再在本仓库维护过时副本**——官方最新版本已原生内置中文（其中前 3 项已由本仓库作者提交 PR 合入上游主线）：

| 模组名称 | 官方中文收录情况 | 开启方式 / 官方地址 |
| :--- | :--- | :--- |
| **VISE Menu** | 已合入官方主线（[PR #519](https://github.com/letilav0/VISE/pull/519)，`v1.1.0+` / 现 `v1.2.0` 原生内置 3,325 条简中） | 直接安装 [letilav0/VISE](https://github.com/letilav0/VISE/releases)，自动跟随游戏语言或菜单选简体中文 |
| **ModMee Character Editor** | 已合入官方正式版（[PR #155](https://github.com/Modmee/modmee-character-editor/pull/155)，`v0.43.4+` / 现 `v0.43.6` 原生内置 3,633 条简中） | 直接安装 [Modmee/modmee-character-editor](https://github.com/Modmee/modmee-character-editor/releases)，无需额外覆盖 `zh-CN.tsv` |
| **Vice Living（罪恶城生活）** | 已合入官方正式版（[PR #31](https://github.com/pictoe/vice-living/pull/31)，`v1.24+` 原生内置 1,385 条手机 + 大世界 `lang/zh-CN.txt`） | 直接安装 [pictoe/vice-living](https://github.com/pictoe/vice-living/releases)，自动跟随中文 Windows（也可在手机房产置业底部切换语言） |
| **Native Quit（暂停菜单直接退出）** | 官方自带简体中文（现 `v0.5.1`） | 安装 [0xAuro/NativeQuit](https://github.com/0xAuro/NativeQuit/releases)，在 `plugins/NativeQuit.ini` 中设 `language = zh` 或 `auto` |
| **Enhanced Gore（增强血腥/断肢）** | 官方自带繁体中文（现 `v1.5.0`；简体中文 [PR #3](https://github.com/ChuangHoward902/gta6-enhanced-gore/pull/3) 已提交待合入） | 安装 [ChuangHoward902/gta6-enhanced-gore](https://github.com/ChuangHoward902/gta6-enhanced-gore/releases)，`EnhancedGore.ini` 中设 `language=zh-TW`；若出现乱码/模糊请确认 `vise.ini` 中 `frame_gen_compat = auto` |
| **GameSub Overlay（警用通讯/电台/歌词实时字幕）** | 官方自带简体中文界面与双语字幕 | 直接安装 [jimokulou2-ops/gamesub-overlay](https://github.com/jimokulou2-ops/gamesub-overlay/releases) |

---

## 三、通用使用方法

1. 点击本仓库右上角 **Code -> Download ZIP** 并解压到任意文件夹（**请保留根目录的 `apply_luau_patch.ps1` 与各 `*-Patch` 子目录在同一目录结构下**）。
2. 先从原作者页面下载并安装对应模组的最新英文原版，确认游戏已退出。
3. 进入对应的 `*-Patch` 文件夹，双击 `run_patch_*.bat`（或直接把目标 `.luau` / `.dll` / `.asi` 文件拖到 `.bat` 图标上）：
   - 脚本会自动搜索常见 VODKA 目录；如未找到，按提示把文件拖进黑框回车即可。
   - 首次运行会自动保存 `.en.bak` 原版备份；日后原作者发布新版本时，先用官方新版覆盖原文件，再重新双击一次 `.bat` 即可自动刷新备份并应用汉化。
   - 还原原版：带 `-Restore` 参数运行对应 `.ps1`，或直接把 `.en.bak` 改回原文件名。

---

## 版权与协议

- 本仓库仅包含原创中文翻译映射表、说明文档与开源补丁脚本，采用 [MIT License](./LICENSE)，**不包含任何上游模组的源码或二进制文件**。
- 所有原版模组的著作权归各自原作者所有，请务必前往对应官方地址获取原版。
- 欢迎通过 Issue / PR 反馈上游新版本未命中词条或新增模组补丁需求。
