# 常见问题（FAQ）

> 用大白话讲清楚每个坑，别慌，照着做就能解决。

---

## 1. 切换后模型还是 ChatGPT / 没变化？

**原因**：改完配置，Codex 不会立刻知道，得让它"重新进来一次"。

**解决**：完全退出再重开。
- macOS：按 `Cmd+Q`（是彻底退出，不是点红叉关窗口），再打开
- Windows：右下角托盘图标右键 → 退出，再打开

切完可以在终端敲 `cx now` 看看当前通道对不对。

---

## 2. 装的时候提示「key 无效(401)」？

**原因**：API Key 复制的时候漏了字符（最常见），或者复制到了别的字段。

**解决**：回到对应平台，点"复制"按钮**整段完整复制**，别手选、别截断。key 开头通常是 `sk-` 或一串字母数字加点，整段都要。

---

## 3. 提示「余额不足 / 402」？

**原因**：key 是有效的，但**这个平台的账户里没充钱**，或者额度用完了。

**解决**：去对应平台充值（入口如下），充完在终端敲 `cx check` 再测一次：
- glm：open.bigmodel.cn → 控制台 → 充值/套餐
- DeepSeek：platform.deepseek.com → 顶部"充值"
- MiniMax：platform.minimaxi.com → 费用中心
- Qwen：bailian.console.aliyun.com → 费用中心（充值或买资源包）

> 新手建议：每家先充最小金额（几块钱）试试，能跑通再决定要不要多充。

---

## 4. 切换后，模型下拉框里没看到国产型号，只显示"Custom"？

**原因**：Codex 桌面版的某个版本有个已知 bug，会把自定义模型在**下拉框里过滤掉**，但后端其实已经加载成功——你发消息用的就是对的模型，只是名字没显示出来。

**解决**：
1. 先确认功能正常（发消息能正常回复就行）
2. 想看到完整型号列表，更新 Codex 到最新版再试
3. 如果只是名字不显示但功能正常，可以无视

---

## 4b. 发消息报 `Unsupported custom tool: 'exec'` / `Only 'apply_patch' is supported`？

**原因**：Codex 新版有个"代码模式"，会往请求里塞一个叫 `exec` 的工具。但大多数国产模型和中转站只认 `apply_patch` 这一种工具，看到 `exec` 就直接把整条请求拒了，HTTP 400。这是模型和 Codex 新协议不兼容，不是 key 的问题，也不是本切换器坏了。

**解决**：本项目自带的模型目录已经按各家用官方推荐配置改好了——用的是普通 shell 命令模式（`shell_command`），不带那个代码模式参数。所以：

1. 用本项目 `install.sh` 全新安装的，已经是修好的版本，不用做任何事。
2. 老用户升级：重新跑一遍 `install.sh`（会覆盖模型目录），然后**完全退出 Codex 再打开**（Cmd+Q，不是关窗口）。
3. 自己改过 `~/.codex/catalogs/*.json` 的，确认里面每个模型的 `shell_type` 是 `shell_command`、`tool_mode` 是 `null`（或没有这一行）。

**注意**：必须是完全退出重启——Codex 只在启动时读目录配置，光关窗口重开没用。另外别点旧会话的"继续"，旧会话可能还绑着之前的账号和模型，新开一个会话测试。

---

## 5. 一直"正在重新连接 x/5"，卡很久才回复？

**原因**：你开着代理，Codex 默认优先走一种叫 WebSocket 的长连接，它在代理下经常建不稳，于是反复重试 5 次（约 1 分半）才降级到普通连接。

**解决（可选优化）**：让 Codex 跳过 WebSocket、直接走普通 HTTPS。在 `~/.codex/config.toml` 最前面加：

```toml
model_provider = "openai_http"

[model_providers.openai_http]
name = "OpenAI HTTP"
wire_api = "responses"
requires_openai_auth = true
supports_websockets = false
```

加完重启 Codex，就不会再转圈了。

> 注意：如果你用了上面这个优化，`cx gpt` 切回时请用 `cx glm/ds/mm/qwen` 切走、再用 `cx gpt` 切回即可，不影响。

---

## 6. 想卸载 / 恢复原样？

在项目目录里运行：

```bash
bash uninstall.sh
```

它会优先用安装时的自动备份还原配置，再删掉切换命令、模型目录和桌面切换器。重启 Codex 后就完全回到最初状态。

**Windows 用户**：没有一键卸载脚本，手动删三步即可——①删 `%USERPROFILE%\.codex\catalogs\` 文件夹；②用记事本打开 `%USERPROFILE%\.codex\config.toml`，删掉 `[model_providers.zai]` / `[model_providers.deepseek]` / `[model_providers.minimax]` / `[model_providers.dashscope]` 几段（配过 Claude 就连 `[model_providers.kunavo]` 一起删），以及顶部单独的 `model =` / `model_provider =` / `model_catalog_json =` 三行；③删掉下载的 `windows` 文件夹，重启 Codex 即恢复默认。

---

## 6b. 想用 Claude 但提示"还没配置 Claude 通道"？

**原因**：Claude 不是国产模型，需要你自备 API 并配置好通道，工具才能切过去。

**解决**：有两条路——①第三方中转站买 Claude API（推荐，协议已兼容）；②Anthropic 官方 API（注意官方是自有协议，需配兼容地址转成 Responses 协议）。申请、充值和 `config.toml` 配置方法见 [key-guide.md 第 5 节](key-guide.md#5-claude需自备-api可选)。配好后再 `cx claude 1|2|3` 即可。

---

## 7. 切换后历史会话"不见了"？

**原因**：Codex 按登录方式分组，切到国产通道后，旧的 ChatGPT 会话列表会暂时隐藏，但**记录都在磁盘上，没丢**。

**解决**：`cx chatgpt` 切回 ChatGPT 并重启，旧会话就回来了。

---

## 8. 终端提示 `cx: command not found`？

**原因**：切换命令所在的目录还没加进环境变量。

**解决**：往 `~/.zshrc`（macOS）或 `~/.bashrc`（Linux）里加一行，然后重开终端：

```bash
export PATH="$HOME/.local/bin:$PATH"
```
