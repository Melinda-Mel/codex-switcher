# Codex-Switcher

**让 Codex 用上更多模型：双击一下，ChatGPT 和 glm / DeepSeek / MiniMax / Qwen / Claude 随便切。**
**One-click model switcher for Codex — switch between ChatGPT, Chinese LLMs (glm / DeepSeek / MiniMax / Qwen) and Claude.**

[简体中文](#中文) · [English](#english)

<img src="docs/images/cover.jpg" width="420" alt="Codex-Switcher 封面图：glm / Claude / DeepSeek / MiniMax / Qwen / ChatGPT 六家模型一键切换 / Cover art: switch between six models in one click">

<p align="center"><sub>封面图由 Codex 生成，送给社区自由使用</sub></p>

<img src="docs/images/switch-dialog.png" width="430" alt="双击桌面图标后的切换窗口：第一步选平台（ChatGPT、glm、DeepSeek、MiniMax、Qwen、Claude），第二步选型号 / Two-step switcher: pick a platform, then a model">

---

## 中文

ChatGPT 额度用完、任务没跑完？把 Codex 接到国产模型上接着干。这个工具帮你**一键搞定**，全程不碰你原来的 ChatGPT 通道、不动你的账号、key 只存你自己电脑里。

### ⬇️ 直接下载（不想碰命令行的，看这里）

**macOS 用户 → [点我下载安装包](https://github.com/Melinda-Mel/codex-switcher/raw/main/dist/codex-switcher-macos.zip)**（一个压缩包，解压即用）

下载后三步：

1. 双击解压，得到一个文件夹
2. 对着里面的 **`双击安装.command`** 点**右键 → 打开** → 弹窗里再点一次**打开**
   （第一次必须这样，macOS 对下载的脚本会先拦一下，之后就正常双击了）
3. 会弹出一个黑窗口，一步步问你：接哪几家、key 贴哪里。它会告诉你**去哪申请、去哪充值**，并**当场帮你验证 key** 是真有效、还是复制错了、还是余额不够

> 装完桌面上会多一个「Codex模型切换」图标，双击就能切。
> 包里也带了 `使用说明.txt`，以及一键卸载的 `uninstall.sh`（随时能还原）。

Windows 用户看下面「平台支持」一节。

### 🚀 一行命令安装（macOS / Linux）

习惯用终端的，打开「终端」（找不到就用搜索：Mac 按 `Command + 空格` 唤起搜索框，输入「终端」两个字），粘贴这一行，回车：

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/Melinda-Mel/codex-switcher/main/install.sh)"
```

然后跟着提示走就行——它会：

1. 先**自动备份**你现有的配置
2. 问你要接哪几家（可多选）
3. 每家给出 **key 在哪申请、在哪充值** 的明确指引
4. 你粘 key，它**当场验证**：有效✅ / key 复制错了❌ / 余额不足⚠️ 都告诉你原因
5. 自动装好切换命令 + 模型菜单 +（macOS）桌面双击切换器

> Windows 用户：下载仓库里的 `windows/` 文件夹，双击 `切换模型.bat` 即可，功能一样。

### 🎮 怎么用（三句话）

| 你想做的事 | 怎么做 |
|---|---|
| 用国产模型 / Claude | 双击「Codex模型切换」→ 选平台 → 选**推荐型号** → 点「立即重启 Codex」（或终端输 `cx ds fast` 等） |
| 切回 ChatGPT | 同样操作，选 ChatGPT（或终端输 `cx chatgpt`） |
| 看当前用谁 | 终端输 `cx now`；体检所有 key 输 `cx check` |

切换后**完全退出再重开 Codex**（macOS 按 `Cmd+Q`，不是关窗口）即可生效。

命令行速查（桌面双击版够用，这些是给习惯敲命令的人）：

<img src="docs/images/cli-usage.png" width="620" alt="命令行用法：cx chatgpt / cx glm fast|pro / cx ds fast|pro / cx mm fast|pro / cx qwen fast|pro / cx claude 1|2|3 / cx now / cx check">

<details>
<summary>点开复制命令</summary>

```bash
cx glm fast   # glm 快速档（省额度）
cx glm pro    # glm 旗舰档（最强）
cx ds fast    # DeepSeek 快速档
cx ds pro     # DeepSeek 旗舰档
cx mm fast    # MiniMax 快速档
cx mm pro     # MiniMax 旗舰档
cx qwen fast  # Qwen 快速档
cx qwen pro   # Qwen 旗舰档
cx claude 1   # Claude Sonnet 5.5（省额度）
cx claude 2   # Claude Opus 5.5（均衡）
cx claude 3   # Claude Fable 5.2（最强）
cx chatgpt    # 切回 ChatGPT（默认，原 cx gpt 也可用）
cx now        # 看当前通道
cx check      # 体检所有 key
```

</details>

### 🧩 支持哪些模型

每家只给你**两个推荐型号**，切换时二选一，不用纠结：

| 平台 | 推荐 ① 快速档（省额度） | 推荐 ② 旗舰档（最强） |
|---|---|---|
| **glm** | glm-5.3-flash（推荐） | glm-5.3（推荐） |
| **DeepSeek** | DeepSeek V4.1 Flash（推荐） | DeepSeek V4 Pro（推荐） |
| **MiniMax** | MiniMax M3.1 Flash（推荐） | MiniMax M3（推荐） |
| **Qwen** | qwen3-coder-flash（推荐） | qwen3-coder-plus（推荐） |
| **Claude**（第三方中转站 Kunavo） | Sonnet 5.5（推荐） | Opus 5.5（推荐） / Fable 5.2（推荐） |

不知道选哪个就闭眼选①，省钱够用；遇到难任务再换②。切换后在 Codex 的模型下拉框里还能看到该家其他型号（glm 还有 flashx / 5.2 / 5.1，Qwen 还有 3.8-flash / qwen4-max / coder-next），那些是备选，不算推荐。Claude 走第三方中转站，三个型号都是推荐；key 存 Mac 钥匙串，不写进配置文件。

> 小贴士：**Qwen = 阿里云百炼 = DashScope**（也叫通义千问），都是同一家，别在阿里云官网迷路。
> 型号以各家官方 2026 年 11 月在售列表为准：DeepSeek 的 `deepseek-v4-flash`、MiniMax 的 `M2.7` 已退役下线，已从目录移除。

### 🛡️ 安全说明

- **key 只写进你本机**的 `~/.codex/config.toml`，并把文件权限设为"仅本人可读"
- **绝不**收集、上传你的任何 key 或登录凭证
- 仓库里**没有任何内置 key**，你看到的每个 key 都是你自己输入的
- 全程只动你机器上的配置，**不碰你的 ChatGPT 账号登录状态**
- Claude 走第三方中转站（Kunavo），对话内容会经过对方服务器；敏感代码建议走官方通道。Claude 的 key 存 Mac 钥匙串，不写进配置文件
- 一键卸载：`bash uninstall.sh`，还原到安装前的状态

### 🖥️ 平台支持

| 系统 | 形态 |
|---|---|
| macOS（Apple Silicon / Intel） | ✅ 双击切换器 App + 终端命令 |
| Windows 10/11 | ✅ 双击 `切换模型.bat`（PowerShell 版） |
| Linux | ✅ `cx` 命令 |

**Windows 用户卸载（手动，三步）**：本工具没有 Windows 版一键卸载脚本，手动删即可，不影响你的其他配置：

1. 删掉模型目录：`%USERPROFILE%\.codex\catalogs\`
2. 用记事本打开 `%USERPROFILE%\.codex\config.toml`，删掉 `[model_providers.zai]`、`[model_providers.deepseek]`、`[model_providers.minimax]`、`[model_providers.dashscope]` 这几段，以及文件顶部单独的 `model =`、`model_provider =`、`model_catalog_json =` 三行
3. 删掉你下载的整个 `windows` 文件夹（或其中的 `切换模型.bat` / `切换模型.ps1`），重启 Codex 即恢复默认

> Claude 走第三方中转站、需你自备 API 并自行配置通道，详见 [docs/key-guide.md](docs/key-guide.md) 第 5 节；卸载时若你配过 Claude，把 `[model_providers.kunavo]` 那段也一并删掉。

### ❓ 遇到问题

先看 [docs/FAQ.md](docs/FAQ.md)（401 报错、切换后模型没变、下拉框不显示、连接超时等常见问题都有答案）。还没解决就提 [Issue](https://github.com/Melinda-Mel/codex-switcher/issues)。

### 📄 许可

MIT License，见 [LICENSE](LICENSE)。

---

## English

Out of ChatGPT quota with a task half-finished? Point Codex at a Chinese model and keep going. This tool does it in **one click** — it never touches your existing ChatGPT channel, never touches your account, and your API keys stay on your own machine.

### ⬇️ Download (no command line needed)

**macOS → [Download the installer](https://github.com/Melinda-Mel/codex-switcher/raw/main/dist/codex-switcher-macos.zip)** (one zip, unzip and go)

Three steps after downloading:

1. Double-click to unzip — you get a folder
2. **Right-click** the file named `双击安装.command` ("double-click to install") → **Open**, then click **Open** again in the dialog
   (macOS blocks downloaded scripts the first time — after that a normal double-click works)
3. A terminal window opens and walks you through it: which providers to connect, where to paste each key. It tells you **where to sign up and where to top up**, and **validates every key on the spot** — valid ✅ / typo in the key ❌ / insufficient balance ⚠️

> You'll get a "Codex模型切换" (Codex Model Switcher) icon on your Desktop — double-click it to switch.
> The zip also ships `使用说明.txt` (a Chinese readme) and `uninstall.sh` for a clean one-command removal.

Windows users: see **Platform support** below.

### 🚀 One-line install (macOS / Linux)

Open Terminal and paste:

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/Melinda-Mel/codex-switcher/main/install.sh)"
```

Then just follow the prompts. It will:

1. **Back up** your existing config first
2. Ask which providers you want (multi-select)
3. Give you clear instructions on **where to get a key and where to top up** for each one
4. Validate the key you paste, on the spot — valid ✅ / typo ❌ / insufficient balance ⚠️
5. Install the `cx` command, the model menu, and (on macOS) the desktop double-click switcher

> Windows users: grab the `windows/` folder from this repo and double-click `切换模型.bat` — same features.

### 🎮 How to use (three lines)

| What you want | What to do |
|---|---|
| Use a Chinese model / Claude | Double-click "Codex模型切换" → pick a provider → pick a **recommended model** → click "restart Codex now" (or run `cx ds fast`) |
| Switch back to ChatGPT | Same thing, pick ChatGPT (or run `cx chatgpt`) |
| See which one is active | `cx now` in Terminal; health-check every key with `cx check` |

**After switching, fully quit and relaunch Codex** (`Cmd+Q` on macOS — closing the window is not enough). The config is only read at startup.

CLI cheat sheet:

<img src="docs/images/cli-usage.png" width="620" alt="CLI usage: cx chatgpt / cx glm fast|pro / cx ds fast|pro / cx mm fast|pro / cx qwen fast|pro / cx claude 1|2|3 / cx now / cx check">

<details>
<summary>Click to copy the commands</summary>

```bash
cx glm fast   # glm fast tier
cx glm pro    # glm flagship tier
cx ds fast    # DeepSeek fast tier
cx ds pro     # DeepSeek flagship tier
cx mm fast    # MiniMax fast tier
cx mm pro     # MiniMax flagship tier
cx qwen fast  # Qwen fast tier
cx qwen pro   # Qwen flagship tier
cx claude 1   # Claude Sonnet 5.5 (cheap)
cx claude 2   # Claude Opus 5.5 (balanced)
cx claude 3   # Claude Fable 5.2 (strongest)
cx chatgpt    # back to ChatGPT (default; cx gpt also works)
cx now        # show the active channel
cx check      # health-check every key
```

</details>

### 🧩 Supported models

Each provider gives you just **two recommended models** — pick one when switching, no overthinking:

| Provider | Recommended ① fast (cheap) | Recommended ② flagship (strongest) |
|---|---|---|
| **glm** | glm-5.3-flash (recommended) | glm-5.3 (recommended) |
| **DeepSeek** | DeepSeek V4.1 Flash (recommended) | DeepSeek V4 Pro (recommended) |
| **MiniMax** | MiniMax M3.1 Flash (recommended) | MiniMax M3 (recommended) |
| **Qwen** | qwen3-coder-flash (recommended) | qwen3-coder-plus (recommended) |
| **Claude** (via Kunavo gateway) | Sonnet 5.5 (recommended) | Opus 5.5 (recommended) / Fable 5.2 (recommended) |

Not sure which to pick? Go with ① — cheap and good enough; switch to ② for hard tasks. More models (glm flashx/5.2/5.1, Qwen 3.8-flash/qwen4-max/coder-next) remain in Codex's dropdown as backups, not recommendations. Claude uses a third-party gateway with three recommended models; its key lives in the macOS Keychain, never in a config file.

> Tip: **Qwen = Alibaba Model Studio = DashScope** (also called 通义千问) — all the same service.
> Model IDs follow each provider's official Nov 2026 lineup: DeepSeek `deepseek-v4-flash` and MiniMax `M2.7` are retired and have been removed.

### 🛡️ Security

- Keys are written **only to your local** `~/.codex/config.toml`, with permissions tightened to owner-only
- Claude goes through a third-party gateway (Kunavo), so prompts pass through their servers — keep sensitive code on official channels. Claude's key is stored in the macOS Keychain, not in config files
- This tool **never** collects or uploads your keys or credentials
- The repo contains **no built-in keys whatsoever** — every key is one you typed yourself
- It only edits config on your machine and **never touches your ChatGPT account login**
- Uninstall anytime: `bash uninstall.sh` restores your pre-install state

### 🖥️ Platform support

| OS | What you get |
|---|---|
| macOS (Apple Silicon / Intel) | ✅ Desktop switcher app + CLI |
| Windows 10/11 | ✅ Double-click `切换模型.bat` (PowerShell) |
| Linux | ✅ `cx` command |

**Uninstalling on Windows (manual, 3 steps)**: there's no one-click uninstaller for Windows — just remove these by hand, nothing else is touched:

1. Delete the model catalogs folder: `%USERPROFILE%\.codex\catalogs\`
2. Open `%USERPROFILE%\.codex\config.toml` in Notepad, delete the `[model_providers.zai]`, `[model_providers.deepseek]`, `[model_providers.minimax]`, `[model_providers.dashscope]` sections, plus the top-level `model =`, `model_provider =`, `model_catalog_json =` lines
3. Delete the whole `windows` folder you downloaded (or just `切换模型.bat` / `切换模型.ps1`), then restart Codex to go back to default

> Claude uses a third-party gateway and requires your own API and provider setup — see [docs/key-guide.md](docs/key-guide.md) section 5. If you set up Claude, delete the `[model_providers.kunavo]` section too when uninstalling.

### ❓ Troubleshooting

Start with [docs/FAQ.md](docs/FAQ.md) — it covers 401 errors, "switched but the model didn't change", models missing from the dropdown, connection timeouts, and more. Still stuck? Open an [Issue](https://github.com/Melinda-Mel/codex-switcher/issues).

### 📄 License

MIT License — see [LICENSE](LICENSE).
