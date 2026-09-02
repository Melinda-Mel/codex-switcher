# Codex-Switcher

> 让 Codex 用上国产模型：**双击一下，GPT 和 智谱 / DeepSeek / MiniMax / 通义千问 随便切。** 全程不碰你原来的 GPT 通道、不动你的账号，key 只存在你自己电脑里。

---

## 🚀 三步上手

### 第 1 步 · 安装

打开「终端」（Mac 按 `Command + 空格`、Windows 按 `Win` 键，输入「终端」），粘贴下面这一行，回车：

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/Melinda-Mel/codex-switcher/main/install.sh)"
```

> Windows 用户：下载仓库里的 `windows/` 文件夹，双击 `切换模型.bat` 即可，跳过上面这行。

### 第 2 步 · 选模型、填 key

跟着提示走就行，一共三件事：

1. 勾选你想接的几家（智谱 / DeepSeek / MiniMax / 通义千问，可多选）
2. 每家会告诉你 **key 在哪申请、在哪充值**
3. 粘上 key，它会**当场验证**：有效 ✅ / key 复制错了 ❌ / 余额不足 ⚠️ 都直接告诉你原因

### 第 3 步 · 切换 + 重启

双击桌面的「Codex模型切换」选一家，或在终端里输：

```bash
cx ds    # 切到 DeepSeek（glm=智谱 / mm=MiniMax / qwen=通义 / gpt=切回 GPT）
```

然后**完全退出再重开 Codex**（Mac 按 `Cmd+Q`，不是关窗口），搞定。

---

## 🎮 日常切换命令速查

```bash
cx glm    # 智谱 GLM
cx ds     # DeepSeek
cx mm     # MiniMax
cx qwen   # 通义千问
cx gpt    # 切回 GPT（默认）
cx now    # 看当前用哪个
cx check  # 一键体检所有 key 的余额和连通性
```

---

## 🧩 支持哪些模型

| 平台 | 接入方式 | 默认型号（推荐档） |
|---|---|---|
| **智谱 GLM** | 官方原生 | glm-5.3-flash |
| **DeepSeek** | 官方原生 | deepseek-v4-flash |
| **MiniMax** | 官方原生 | MiniMax-M3（1M 超长上下文） |
| **通义千问** | 官方原生 | qwen3-coder-flash |

> 小贴士：**通义千问 = Qwen = 阿里云百炼 = DashScope**，都是同一家，别在阿里云官网迷路。
> 旗舰版（glm-5.3、deepseek-v4-pro、qwen3-coder-plus 等）也都支持，需要时在 Codex 的模型下拉框里点选升级。

---

## 🛡️ 安全说明

- key 只写进你本机的 `~/.codex/config.toml`，权限设为「仅本人可读」
- 绝不收集、上传你的任何 key 或登录凭证；仓库里没有任何内置 key
- 不碰你的 ChatGPT 账号登录状态；GPT 与国产模型互不接触
- 一键卸载：`bash uninstall.sh`，还原到安装前的状态

---

## 🖥️ 平台支持

| 系统 | 形态 |
|---|---|
| macOS（Apple Silicon / Intel） | ✅ 双击切换器 App + 终端命令 |
| Windows 10/11 | ✅ 双击 `切换模型.bat` |
| Linux | ✅ `cx` 命令 |

---

## ❓ 遇到问题

先看 [docs/FAQ.md](docs/FAQ.md)。还没解决就提 [Issue](https://github.com/Melinda-Mel/codex-switcher/issues)。

---

## 📄 许可

MIT License，见 [LICENSE](LICENSE)。
