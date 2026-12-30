# EasyLRC 一键启动包（EasyLRC_dabao）

> 给 Windows 用户的 **EasyLRC 免配置运行整合包**：内置便携 Python 运行时和 `一键启动.bat`，不用自己安装 Python、不用敲命令启动本地服务器，双击即可进入歌词打轴界面。
>
> **核心编辑器来源**：本仓库的歌词编辑核心来自开源项目 [landeyucc/EasyLRC](https://github.com/landeyucc/EasyLRC)（MIT License）。我主要做运行环境整合、一键启动脚本和打包分发，并非 EasyLRC 原项目的原创作者。

**许可证**：[MIT](LICENSE)　|　**运行平台**：Windows　|　**运行方式**：内置便携 Python，一键本地启动

- 仓库地址：[https://github.com/NaCl-bilibili/EasyLRC_dabao](https://github.com/NaCl-bilibili/EasyLRC_dabao)
- 配套小工具：[LRC 歌词修复工具](https://github.com/NaCl-bilibili/LRC-fix)（先修异常编码与时间格式，再导入 EasyLRC 打轴）
- B 站 UP 主主页：[NaCl-bilibili 的 B 站空间](https://space.bilibili.com/3546716798191943)

<!-- 演示视频发布后，建议把下一行改为具体 BV 链接，例如：https://www.bilibili.com/video/BVxxxxxxxx -->
- 演示视频：可在 [B 站 UP 主主页](https://space.bilibili.com/3546716798191943) 查看本工具组合的 60 秒实测演示。

## 效果预览

<!-- 本地预览时请保持 EasyLRC_demo.png 与本 README.md 在同一目录；上传到 EasyLRC_dabao 仓库根目录后会自动引用仓库里的同名图片 -->
![EasyLRC 界面预览](EasyLRC_demo.png)

> 上图为 EasyLRC 编辑器界面示意。一键启动包启动的是同一个本地 Web 界面，并额外提供 `一键启动.bat` 与内置 Python 运行时。

## 下载地址

推荐直接下载打好包的 Release 压缩包，已包含 `EasyLRC/` 目录结构、内置 Python 和启动脚本。

| 方式 | 链接 | 适用场景 |
| --- | --- | --- |
| 加速下载（推荐国内用户优先试） | [EasyLRC.zip（gh-proxy 加速）](https://gh-proxy.org/https://github.com/NaCl-bilibili/EasyLRC_dabao/releases/download/new/EasyLRC.zip) | 直连 GitHub Release 慢或超时时 |
| GitHub 原始直链 | [EasyLRC.zip（GitHub 直链）](https://github.com/NaCl-bilibili/EasyLRC_dabao/releases/download/new/EasyLRC.zip) | 能正常访问 GitHub 时最推荐 |
| Release 发布页 | [v0.1.0 / tag: new](https://github.com/NaCl-bilibili/EasyLRC_dabao/releases/tag/new) | 查看版本说明、历史资产 |

如果你想直接拉源码仓库：仓库根目录同样包含 `一键启动.bat` 和 `runtime/`，完整克隆或下载仓库 ZIP 后也可直接运行脚本。

### 文件校验（可选）

当前 `v0.1.0`（tag `new`）Release 资产 `EasyLRC.zip` 的大小为 `12,467,352` 字节，SHA-256 为：

```text
ad686b286369a557aea8cfac734e8f5288bae438170b7b29f218da454b8cbc4c
```

在 Windows PowerShell 或 CMD 中校验：

```bat
certutil -hashfile EasyLRC.zip SHA256
```

> 后续如果更新 Release 中的同名文件，请同步更新上面的哈希值。

## 快速开始

1. **完整解压压缩包**：不要直接在压缩软件窗口里双击 `一键启动.bat`，先把 `EasyLRC.zip` 完整解压到一个英文或普通路径目录（例如 `D:\Tools\`）。
2. 进入解压后的 `EasyLRC` 文件夹。
3. 双击 **`一键启动.bat`**。
4. 脚本会自动打开浏览器访问本地地址（默认优先 `http://localhost:8765`）。首次启动 Windows 可能弹出防火墙提示；脚本绑定的是本机回环地址 `127.0.0.1`，不对外开放局域网访问。
5. 使用完成后，**关闭标题为 `EasyLRC Server - close this window to stop` 的命令行窗口**即可停止本地服务（只关浏览器标签页不会停止后台服务）。

### 文件夹结构（Release 压缩包）

```text
EasyLRC/
├─ 一键启动.bat                 # 双击启动入口
├─ index.html                   # EasyLRC 页面入口（上游项目）
├─ css/  js/  lang/  icon/      # 前端页面资源
├─ runtime/
│  └─ python/                   # 内置便携 Python 运行时（含 python.exe 与标准库）
├─ test_lrc/                    # 上游附带的测试歌词样本
├─ LICENSE                      # EasyLRC 上游 MIT 许可证
├─ README_CN.md                 # 上游中文功能说明
└─ README.md                    # 本文件：一键整合包说明
```

## 为什么导入 LRC 会出现“括号混进歌词正文”？

EasyLRC 的导入解析对标准行级标签有自己的识别格式。像下面这类常见“脏 LRC”直接导入时，可能无法被当成时间标签，而是整行保留在歌词正文里、状态显示为 `[未标记]`：

```text
【00:12:34】晚风吹过街角的霓虹
[00:16:5]雨落在旧车站的钟
[00:20.500]你笑着说别回头
```

推荐工作流：

1. 先用 [LRC 歌词修复工具](https://github.com/NaCl-bilibili/LRC-fix) 批量转换成 UTF-8 无 BOM 和标准 `[mm:ss.cc]`。
2. 下载修复后的 `.lrc`（或 ZIP 解压后的文件）。
3. 在 EasyLRC 中上传音频，点击 **导入 LRC** 选择修好的文件。
4. 逐行 / 逐字打轴、预览并导出。

## 主要功能与快捷键

歌词编辑、逐字卡拉 OK 标签、双语歌词、元数据与音频校验能力均继承自 EasyLRC。常用快捷键如下（鼠标悬停在按钮上也可查看提示）：

| 功能 | 快捷键 |
| --- | --- |
| 打标签 / 标记当前时间 | `Space`（空格） |
| 播放 / 暂停 | `Alt + Enter` |
| 快退 / 快进 2 秒 | `B` / `N` |
| 打开文件 | `Alt + O` |
| 切换左侧面板 | `Alt + M` |
| 当前歌词左移 / 右移 200ms | `←` / `→` |
| 逐行模式：上一行 / 下一行 | `Alt + B` / `Alt + N` 或 `↑` / `↓` |
| 逐字模式：退字（撤销标记）/ 进字 | `Alt + B` / `Alt + N` 或 `↑` / `↓` |

更完整的语法说明、双语与非标准逐字 LRC 示例，可查看本仓库保留的上游文档：[README_CN.md](README_CN.md)。

## 一键启动原理

`一键启动.bat` 只做三件透明、可检查的事（右键用记事本即可查看源码）：

1. **寻找 Python**：优先使用脚本同目录下 `runtime\python\python.exe`；若不存在，再尝试系统 `python` 或 `py`。因此建议保留完整目录一起分发。
2. **选择空闲端口**：在 `8765` 到 `8775` 之间用 `netstat` 寻找未被占用的端口，避免多个实例端口冲突。
3. **启动本地静态服务器并打开浏览器**：调用 `python -m http.server <端口> --bind 127.0.0.1` 在新窗口运行，2 秒后打开 `http://localhost:<端口>`。启动器窗口在 8 秒后自动关闭，服务窗口继续驻留。

## 常见问题（FAQ）

### 1. 为什么“内置 Python 本地启动”不等于“断网 100% 可用”？

启动脚本和本地 HTTP 服务本身完全离线可用，也不需要从 pip 安装任何第三方 Python 库。不过上游 EasyLRC 的 `index.html` 引用了外部 CDN 资源（包括 `code.jquery.com` 的 jQuery / jQuery UI、`cdnjs.cloudflare.com` 的 Font Awesome / lodash，以及外部字体样式）。如果完全断网或 CDN 被网络策略拦截，可能出现图标缺失或按钮交互异常。

相对地，配套的 [LRC 歌词修复工具](https://github.com/NaCl-bilibili/LRC-fix) 是零外部依赖的单文件网页，真正完全离线可用。

### 2. 浏览器没有自动打开，或者 localhost 打不开怎么办？

看保留的 `EasyLRC Server` 窗口标题或启动器最初显示的端口号，手动在浏览器输入 `http://127.0.0.1:8765`（若 8765 被占用，脚本会自动往后选端口，最高到 8775）。

### 3. Windows 安全提示或杀毒软件拦截？

本包使用 `.bat` 纯文本脚本和官方嵌入式 Python 运行时，未加壳、未编译成不透明的 EXE。遇到 SmartScreen 提示时，可先右键 `一键启动.bat` → **编辑**，核对里面的命令；确认来源无误后再运行。如果企业电脑策略禁止运行 bat，也可以自己在目录内运行 `runtime\python\python.exe -m http.server 8765 --bind 127.0.0.1` 代替。

### 4. 时间校验或打轴后差了一点点？

- “音频数据校验时间”是在已标时间附近搜索音频峰值做辅助微调，适合作为参考，建议之后进入**歌词同步预览**试听确认；结果页旁边提供**撤销校验时间**。
- 个别时间戳在 EasyLRC 内部因浮点运算可能出现约 `0.01` 秒的显示截断差异（例如 `12.34` 附近显示为 `12.33`），对听感基本无影响，也可用“时间调整”统一微调毫秒偏移。
- 英文单词处理模式下，界面按整词标记；如需行级歌词文本，切回**逐行处理**再导出即可输出干净的行级 LRC。

## 许可证与版权归属

本仓库遵循 **MIT License**（见根目录 [LICENSE](LICENSE)，与 EasyLRC 上游保持一致）。

- **EasyLRC 原始代码与界面**：版权归上游作者 **@landeyucc** 及贡献者所有，原项目地址 [https://github.com/landeyucc/EasyLRC](https://github.com/landeyucc/EasyLRC)。上游项目灵感源自 [yiyizym/lrc_editor](https://github.com/yiyizym/lrc_editor)。
- **一键启动脚本与整合维护**：[@NaCl-bilibili](https://github.com/NaCl-bilibili)，在 MIT 许可条款下自由使用与再分发（请保留 LICENSE 中的版权与许可声明）。
- **内置 Python 运行时**：遵循 Python 软件基金会许可证（PSF License），许可原文已随运行时保留在 `runtime/python/LICENSE.txt`，不受上方 MIT 声明覆盖。

感谢上游作者 [@landeyucc](https://github.com/landeyucc)、Coldsea Team 以及所有提交问题与建议的贡献者。
