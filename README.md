<h1 align="center">星空键道6</h1>

> 作者：**吅吅大山** | [键道官网][904] | [在线试用][930] | [键道6查码工具][917] | [键道文档][900]

> 社区：[星空输入法QQ群][903] | [星空键道QQ群][928] | [加入TG群][929]

> [键魂][221] - 键道初学者用的「键道」虚拟键位软件。学完规则不用记忆键位就能立即上手体验「键道」打字的乐趣！

> 选中查字 & 屏幕悬浮键位表辅助工具：[键道 for Quicker][218]

---

#### 目录说明：

| 路径                                 |         作用         |
| :----------------------------------- | :------------------: |
| [/docs](./docs)                         |       文档目录       |
| [/extend-dicts](./extend-dicts)         |       扩展词典       |
| [/rime](./rime)                         | 主码表文件夹[主码表] |
| [/scripts](./scripts)                   |    各系统脚本工具    |
| [/INSTALL_NIXOS.md](./INSTALL_NIXOS.md) |    NixOS 安装指南    |
| [/README.md](./README.md)               |     项目说明文件     |

---

#### 安装教程：

* 前往下载 **[KeyTao 键道 App](https://github.com/xkinput/keytao-app/releases)**，可自动完成键道方案的安装与更新，支持 Windows / macOS / Linux / Android / iOS。
* 手动安装：克隆本仓库后，macOS / Linux 运行 `bash scripts/install.sh`，Windows 右键 `scripts/install.ps1` →「使用 PowerShell 运行」
* Linux 如果遇到fcitx/ibus问题可查看[安装 fcitx/rime 教程][linux安装键道6]
* **Nix/NixOS 安装方式 🆕：**
  详见：**[Nix 安装指南](./INSTALL_NIXOS.md)** | [配置示例](./docs/nixos-config-example.md)

  使用 Nix Flakes 一键安装，支持 Home Manager 模块自动管理配置文件。

  > **macOS 用户注意**：使用 Nix 安装前需先手动安装鼠须管（见下方 Mac 安装方式）。
  >
* iOS 安装方式：

  - **[元书输入法][106]**：至 App Store 搜索「元书输入法」下载，进入「输入方案 → 下载方案」，填写以下稳定链接即可自动获取最新 iOS 码表包：

    ```
    填写一条下载链接即可
    - 默认 Gitee：https://keytao.vercel.app/api/install/ios-latest
    - 默认 Gitee：https://keytao.rea.ink/api/install/ios-latest
    - 指定 GitHub：https://keytao.vercel.app/api/install/ios-latest?source=github
    - 指定 GitHub：https://keytao.rea.ink/api/install/ios-latest?source=github

    *国内建议优先使用* keytao.rea.ink 域名的链接
    ```

    下载后切换目录到键道即可自动部署

#### 输入法主题：

方案发行包（`keytao-v*.zip`）全平台通用且不再携带主题包，如需下载各系统输入法主题，请前往 [theme Release](https://github.com/xkinput/KeyTao/releases/tag/theme)：

* [weasel（小狼毫）](https://github.com/xkinput/KeyTao/releases/download/theme/weasel.zip) / [squirrel（鼠须管）](https://github.com/xkinput/KeyTao/releases/download/theme/squirrel.zip) / [元书（iOS）](https://github.com/xkinput/KeyTao/releases/download/theme/yuanshu.zip) / [trime（同文）](https://github.com/xkinput/KeyTao/releases/download/theme/trime.zip)

#### 并击功能：

> 并击功能说明：在并击模式下，可实现字词100%左右互击，也能更方便的处理某些别手键位。目前并击功能已集成于本项目的Windows键道6之内，其他平台的用户请自行提取配置文件。如您在使用过程中有任何疑问，可在本项目留言咨询，或加入官方群讨论。

> 并击功能教学视频：https://www.bilibili.com/video/av68282400/

#### 扩展说明：

1. 扩展控制文件为 keytao.extended.dict.yaml / keytao-dz.extended.dict.yaml
2. 文件中有详细说明。

在支持词库快捷操作的 KeyTao App 中，主方案、单字和语句流均可使用以下操作。

* 输入 `ozz`，在「添加自造词」候选上按空格或回车，打开加词窗口。
* 输入编码并选中要修改的码表候选，按 `Ctrl+Shift+E` 打开该编码的词条编辑窗口。

---

#### 开发与验证：

##### 验证 Schema 配置

运行以下脚本可在本地对方案做完整验证（Lua 语法 + Rime 编译）：

```bash
bash scripts/validate.sh
```

验证内容：

1. **Lua 语法检查** — 用 `luac -p` 检查 `rime/lua/*.lua` 所有文件
2. **方案编译** — 用 `rime_deployer --build` 编译 `rime/` 目录，任何 schema 错误都会报出

CI 会在每次 Release 发布前自动运行此脚本，编译失败则阻止发布。

##### Nix 开发环境

使用 `nix develop` 可一键获得 `rime_deployer` 和 `luac`：

```bash
nix develop          # 进入开发 shell，自动配置 RIME_SHARED
bash scripts/validate.sh
```

非 Nix 环境（如 Ubuntu）需手动安装依赖：

```bash
sudo apt install librime-bin librime-data lua5.4
```

---

---

### 星空系列其他 Rime 方案：

| [Morler][214]   | [歌颂][216]                 |
| --------------- | --------------------------- |
| [星空两笔][213] | [星空一笔 OR 星空一道][217] |

---

### 键道6第三方维护版本：

| RIME        |      小小      |
| ----------- | :------------: |
| [Qshu][204] | [thxnder][206] |
| [主页][204] |  [主页][205]  |

---

### 扩展词库：

| 正體字碼表      | 二分词库 |    诗词引导    |
| --------------- | :------: | :------------: |
| [岳飞丫飞][207] | 吅吅大山 | [thxnder][206] |
| [主页][207]     |          |  [主页][206]  |

---

### 键道可以运行在以下平台中：

| Windows                |          Linux           |                Apple 装置                |        Android         |
| ---------------------- | :----------------------: | :--------------------------------------: | :--------------------: |
| [Windows(KeyTao)][109] |   [Linux(KeyTao)][109]   | [Mac(KeyTao)][109] / [iOS(KeyTao)][109]  | [Android(KeyTao)][109] |
| [Windows(weasel)][101] | [Linux(ibus-rime)][104]  |           [Mac(squirrel)][102]           | [Android(trime)][105]  |
| [Windows(小小)][203]   | [Linux(fcitx-rime)][103] |             [iOS(元书)][106]             |  [Android(小小)][203]  |
| [Windows(多多)][108]   |    [Linux(小小)][203]    |   [iOS(iRime)][920] / [iOS(落格)][107]   |                        |

> 键道的跨平台使用离不开以上优秀的输入平台

[linux安装键道6]: https://github.com/xkinput/KeyTao/wiki/Linux%E5%AE%89%E8%A3%85rime%E9%94%AE%E9%81%936%E6%95%99%E7%A8%8B
[101]: https://github.com/rime/weasel
[102]: https://github.com/rime/squirrel
[103]: https://github.com/fcitx/fcitx-rime
[104]: https://github.com/rime/ibus-rime
[105]: https://github.com/osfans/trime
[106]: https://apps.apple.com/cn/app/%E5%85%83%E4%B9%A6%E8%BE%93%E5%85%A5%E6%B3%95/id6744464701
[107]: https://im.logcg.com/
[920]: https://github.com/jimmy54/iRime
[108]: https://chinput.com/portal.php
[109]: https://github.com/xkinput/keytao-app
[203]: https://github.com/dgod/yong
[204]: https://github.com/xkinput/KeyTao
[205]: https://xkinput.github.io/xxxk-help
[206]: https://github.com/tswwe
[207]: https://github.com/lyserenity/xkjd6_tc
[213]: https://gitee.com/morler/rime_xklb
[214]: https://gitee.com/morler
[216]: https://gitee.com/dzyht
[217]: https://gitee.com/dzyht/rime_xkybd
[218]: https://getquicker.net/Sharedaction?code=05ec6884-ae9f-44ed-5f89-08d9b92d74db
[219]: https://telegra.ph/iRime-%E5%A6%82%E4%BD%95%E5%AF%BC%E5%85%A5%E8%BE%93%E5%85%A5%E6%96%B9%E6%A1%88---%E4%BB%A5%E9%94%AE%E9%81%93%E4%B8%BA%E4%BE%8B-12-25
[221]: https://ispoto.github.io/KeySoul/
[900]: https://keytao-docs.vercel.app
[903]: https://qm.qq.com/q/PU65aZoNOg
[904]: https://keytao.vercel.app
[913]: https://hanhngiox.net/install/ios.html
[917]: https://keytao.vercel.app/phrases
[928]: https://qm.qq.com/q/uNFITZVL4A
[929]: https://t.me/xkinput
[930]: https://keytao.vercel.app/practice
