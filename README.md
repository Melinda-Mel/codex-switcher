# Codex-Switcher

> 让 Codex 用上国产模型：**双击一下，GPT 和 智谱 / DeepSeek / MiniMax / 通义千问 随便切。**

GPT 额度用完、任务没跑完？把 Codex 接到国产模型上接着干。这个工具帮你**一键搞定**，全程不碰你原来的 GPT 通道、不动你的账号、key 只存你自己电脑里。

<img src="docs/images/switch-dialog.png" width="430" alt="双击桌面图标后看到的切换窗口：列出 GPT、智谱 GLM、DeepSeek、MiniMax、通义千问，选一个点「好」">

---

## ⬇️ 直接下载（不想碰命令行的，看这里）

**macOS 用户 → [点我下载安装包](https://github.com/Melinda-Mel/codex-switcher/raw/main/dist/codex-switcher-macos.zip)**（16 KB，就一个压缩包）

下载后三步：

1. 双击解压，得到一个文件夹
2. 对着里面的 **`双击安装.command`** 点**右键 → 打开** → 弹窗里再点一次**打开**
   （第一次必须这样，macOS 对下载的脚本会先拦一下，之后就正常双击了）
3. 会弹出一个黑窗口，一步步问你：接哪几家、key 贴哪里。它会告诉你**去哪申请、去哪充值**，并**当场帮你验证 key** 是真有效、还是复制错了、还是余额不够

> 装完桌面上会多一个「Codex模型切换」图标，双击就能切。
> 包里也带了 `使用说明.txt`，以及一键卸载的 `uninstall.sh`（随时能还原）。

Windows 用户看下面「平台支持」一节。

---

## 🚀 一行命令安装（macOS / Linux）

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

---

## 🎮 怎么用（三句话）

| 你想做的事 | 怎么做 |
|---|---|
| 用国产模型 | 双击「Codex模型切换」→ 选一家 → 点「立即重启 Codex」（或终端输 `cx ds` 等） |
| 切回 GPT | 同样操作，选 GPT（或终端输 `cx gpt`） |
| 看当前用谁 | 终端输 `cx now`；体检所有 key 输 `cx check` |

切换后**完全退出再重开 Codex**（macOS 按 `Cmd+Q`，不是关窗口）即可生效。

命令行速查（桌面双击版够用，这些是给习惯敲命令的人）：

<img src="docs/images/cli-usage.png" width="620" alt="命令行用法：cx gpt / cx glm / cx ds / cx mm / cx qwen / cx now / cx check">

<details>
<summary>点开复制命令</summary>

```bash
cx glm    # 智谱 GLM
cx ds     # DeepSeek
cx mm     # MiniMax
cx qwen   # 通义千问
cx gpt    # 切回 GPT（默认）
cx now    # 看当前通道
cx check  # 体检所有 key
```

</details>

---

## 🧩 支持哪些模型

| 平台 | 接入方式 | 默认型号（推荐档） |
|---|---|---|
| **智谱 GLM** | 官方原生 | glm-5.3-flash |
| **DeepSeek** | 官方原生 | deepseek-flash（V4.1 Flash） |
| **MiniMax** | 官方原生 | MiniMax-M3（1M 超长上下文） |
| **通义千问** | 官方原生 | qwen3-coder-flash |

> 小贴士：**通义千问 = Qwen = 阿里云百炼 = DashScope**，都是同一家，别在阿里云官网迷路。
> 每家的旗舰版（如 glm-5.3、deepseek-v4-pro、qwen3-coder-plus）也都支持，遇到硬骨头任务可在 Codex 界面的模型下拉框里自己点选升级。

---

## 🛡️ 安全说明

- **key 只写进你本机**的 `~/.codex/config.toml`，并把文件权限设为"仅本人可读"
- **绝不**收集、上传你的任何 key 或登录凭证
- 仓库里**没有任何内置 key**，你看到的每个 key 都是你自己输入的
- 全程只动你机器上的配置，**不碰你的 ChatGPT 账号登录状态**
- 一键卸载：`bash uninstall.sh`，还原到安装前的状态

---

## 🖥️ 平台支持

| 系统 | 形态 |
|---|---|
| macOS（Apple Silicon / Intel） | ✅ 双击切换器 App + 终端命令 |
| Windows 10/11 | ✅ 双击 `切换模型.bat`（PowerShell 版） |
| Linux | ✅ `cx` 命令 |

---

## ❓ 遇到问题

先看 [docs/FAQ.md](docs/FAQ.md)（401 报错、切换后模型没变、下拉框不显示、连接超时等常见问题都有答案）。还没解决就提 [Issue](https://github.com/Melinda-Mel/codex-switcher/issues)。

---

## 📄 许可

MIT License，见 [LICENSE](LICENSE)。
