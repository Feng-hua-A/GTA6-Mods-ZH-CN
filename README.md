# GTA 6 热门模组简体中文汉化合集（GTA6-Mods-ZH-CN）

面向 **GTA 6（Xbox Series v1.0.2.1 / VODKA / VISE）** 的常用社区模组简体中文汉化补丁与配置指南，持续随上游版本维护。

> 🔥 **VISF 独立汉化仓库（GPL-3.0 完整源码 + 编译好的 `visf.dll`）**：
> - 如果你在找 **VISF（VI Sex Framework / VISF-VISE-Port v1.2.0）** 的全量简体中文版（含 Esc 设置页、右下角互动提示、搭讪对话、场景控制面板、微软雅黑字体与中文按字换行修复），请前往独立仓库：**[Feng-hua-A/VISF-VISE-Port-ZH-CN](https://github.com/Feng-hua-A/VISF-VISE-Port-ZH-CN)**（可直接到其 [Releases](https://github.com/Feng-hua-A/VISF-VISE-Port-ZH-CN/releases) 下载 `visf.dll`）。

---

## 📦 汉化模组索引（支持按中/英文名检索）

| 模组英文原名 | 中文俗称 / 功能 | 适配版本 | 目录 / 获取方式 | 覆盖位置（VODKA 默认路径） | 原版出处与协议 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **VISF-VISE-Port** | VISF 亲密互动框架 | v1.2.0 | [独立仓库 VISF-VISE-Port-ZH-CN](https://github.com/Feng-hua-A/VISF-VISE-Port-ZH-CN) | `mods/visf.dll` | [froudump/VISF-VISE-Port](https://git.gtahub.st/froudump/VISF-VISE-Port)（GPL-3.0） |
| **Help Me!** | 911 报警/消防/急救 + 拖车服务 | v1.1.0 | [HelpMe/](./HelpMe/) | `scripts/helpme.luau` | [keiranross/HelpMe](https://github.com/keiranross/HelpMe) |
| **No Honor** | 取消善恶值（锁定专业罪犯档案） | v1.1.0 | [NoHonor/](./NoHonor/) | `scripts/no_honor.luau` | [noburuboer/gta6-no-honor](https://github.com/noburuboer/gta6-no-honor) |
| **Leonida Films** | 莱奥尼达影业（成人生涯模组） | v1.4 | [LeonidaFilms/](./LeonidaFilms/) | `scripts/leonida_films.luau` | LibertyCity / kziox |
| **Vice Living** | 罪恶城生活（买房/手机应用） | v1.21 | [ViceLiving/](./ViceLiving/) | `scripts/vice_living_phone.luau` | [pictoe/vice-living](https://github.com/pictoe/vice-living) |
| **ModMee Character Editor** | ModMee 捏人 / 实时身材 / 换装（补全 F5/F8） | v0.43.1 | [ModMee/](./ModMee/) | `plugins/modmee_language.zh-CN.tsv` | ModMee（官方多语言扩展） |
| **VISE Menu** | VISE 菜单简体中文完整包 | v1.0.1 | [VISE/](./VISE/) | `plugins/locales/zh-CN.json` | VISE（官方多语言扩展） |
| **Leonida Motels** | 莱奥尼达汽车旅馆（13 间可租房间） | v0.7.2 | [Motels-Patch/](./Motels-Patch/)（一键补丁脚本） | 运行脚本原地汉化 `mods/Motels.dll` | [sjackp/leonida-motels](https://github.com/sjackp/leonida-motels)（闭源，仅提供补丁） |
| **ViceDealerships** | 罪恶城车行（展台买车/车行目录） | v1.0 | [ViceDealerships-Patch/](./ViceDealerships-Patch/)（一键补丁脚本） | 运行脚本原地汉化 `plugins/ViceDealerships.asi` + 覆盖 `mods/ViceDealerships_stands.ini` | LibertyCity（闭源，仅提供补丁） |

---

## ⚙️ 已内置官方中文、无需额外汉化包的模组

以下热门模组原作者已自带中文，只需在配置文件中开启即可：

1. **Native Quit（暂停菜单直接退出游戏）**：
   - 打开 `plugins/NativeQuit.ini`，设置 `language = zh`（或 `auto` 跟随游戏中文）。
2. **Enhanced Gore（增强血腥/断肢系统）**：
   - 打开 `plugins/EnhancedGore.ini`，设置 `language=zh-TW`。
   - **防乱码/防模糊提示**：确保 `vise.ini` 中 `frame_gen_compat = auto`（不要强锁 `safe`，否则会回退到模糊的低分外部叠层导致中文字体发虚或乱码）。
   - **防掉帧卡顿提示**：如开车或路过车流时出现约 200ms 间歇抽帧，可将 `EnhancedGore.ini` 中的 `vehicles_tear_limbs_off=0`。

---

## 🛠️ 安装方法

### 1. 脚本与语言包类（直接覆盖）
1. 先从原作者页面下载并正常安装对应版本的原版模组；
2. 前往本仓库 **Releases** 下载对应模组的汉化压缩包（或直接下载对应子目录内的文件）；
3. 按上表「覆盖位置」覆盖到你的 VODKA 目录（例如 `E:\Game\VODKA\`）中，建议提前备份原文件。

### 2. 闭源模组一键补丁（`Leonida Motels` / `ViceDealerships`）
为严格尊重闭源模组作者版权，本仓库**不分发**任何修改后的 `.dll` / `.asi` 二进制文件，仅提供开源的本地原地汉化脚本：
1. 从原作者处下载并安装原版 `Motels.dll` 或 `ViceDealerships.asi`；
2. 下载本仓库对应 `*-Patch` 目录中的脚本，双击 `.bat` 运行；
3. 脚本会自动校验原版文件、创建 `.en.bak` 原版备份，并在本地安全写入 UTF-8 简体中文提示文本（支持随时还原）。

---

## 📜 版权与鸣谢

- 本仓库仅包含中文翻译文本、汉化文档与开源补丁脚本（采用 [MIT License](./LICENSE)）。
- 所有原版模组的代码、资源及版权均归各自原作者所有，本仓库已标注对应上游地址与协议。
- 欢迎通过 Issue / PR 反馈漏翻、错翻或新版本适配需求！
