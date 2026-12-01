# 各家 API Key 申请 & 充值指南

> 一份一张图就能看懂的指引。新手照做，每家 3 分钟搞定。
> 核心提醒：**拿到 key 之后一定要充值**，光有 key 没余额是用不了的。

---

## 1. glm

- **官网**：https://open.bigmodel.cn
- **申请 key**：右上角「控制台」→ 左侧「API Keys」→「新建 API Key」→ 复制（只显示一次，记得存好）
- **充值**：控制台 →「充值 / 套餐」。如果你买的是「GLM Coding Plan 编码套餐」，key 在套餐页单独获取
- **省钱提示**：日常写代码选 `glm-5.3-flash（fast 快速档）/ glm-5.3（pro 旗舰档）`（快速版）最划算

---

## 2. DeepSeek

- **官网**：https://platform.deepseek.com
- **申请 key**：登录后左侧「API Keys」→「创建 API Key」→ 复制
- **充值**：页面顶部「充值」入口，最低 1 元即可体验
- **省钱提示**：`DeepSeek V4.1 Flash`（model id: `deepseek-flash`）是主力档，最便宜、写代码够用，且比 V4 Pro 更强；`DeepSeek V4 Pro`（model id: `deepseek-v4-pro`）是官方旗舰档，计费不变

---

## 3. MiniMax

- **官网**：https://platform.minimaxi.com
- **申请 key**：登录后「接口密钥 / API Keys」→ 创建并复制
- **充值**：控制台「费用中心」
- **省钱提示**：`MiniMax-M3` 支持 1M 超长上下文，适合喂大项目；日常用默认即可

---

## 4. Qwen（阿里云百炼 / DashScope）

> ⚠️ 这家的名字特别多：**Qwen = 阿里云百炼 = DashScope**（也叫通义千问），全是同一个东西，别在阿里云里绕晕。

- **官网**：https://bailian.console.aliyun.com
- **申请 key**：右上角头像 →「API-KEY 管理」→「创建 API-KEY」→ 复制
- **充值**：控制台「费用中心」→ 充值 或 购买资源包（新手买最小档资源包即可）
- **省钱提示**：`qwen3-coder-flash` 便宜且能装超长资料，日常首选；`qwen3-coder-plus` 是代码旗舰，贵 4 倍，留到硬活再用

---

## 5. Claude（需自备 API，可选）

Claude 不是国产模型，也没有统一官方接入 Codex 的方式，所以**需要你自己准备 API**。有两条路，任选其一：

**路线①　第三方中转站（推荐，开箱即用）**
- 挑选一家提供 Claude 模型、且支持 **OpenAI Responses 协议**的中转站（如 Kunavo）
- 在中转站注册 → 购买 Claude API 额度 → 创建 key（一般形如 `sk-` 开头）
- 优势：协议已由中转站转好，本工具的 Claude 型号直接可用

**路线②　Anthropic 官方 API**
- 官网：https://console.anthropic.com → 注册 →「API Keys」创建（key 以 `sk-ant-` 开头）→「Billing」充值
- ⚠️ 注意：Anthropic 官方用的是**自有协议**，Codex 认的是 Responses 协议，**不能直接连**。你需要自己配一个兼容地址（兼容层 / 中转服务）把官方协议转成 Responses 协议，再把 `base_url` 指向它
- 适合：已有官方账号、或愿意自己折腾兼容层的人

**配置方法（两条路通用）**
在 `~/.codex/config.toml`（Windows 是 `%USERPROFILE%\.codex\config.toml`）里加入：

```toml
[model_providers.kunavo]
name = "Kunavo"
base_url = "https://api.kunavo.com/v1"     # 中转站给你的 API 地址；官方路线填你的兼容地址
wire_api = "responses"                      # 固定写 responses，别改
experimental_bearer_token = "你的key"       # 中转站 key 或 sk-ant- 开头的官方 key
```

配好后回切换器选 Claude → 选型号即可。key 只存在本机、别发网上、别提交到公开仓库。

---

## 通用提醒

1. **key 是密码**，别发到群里、别截图发网上、别提交到公开仓库
2. 每家平台都能在「用量 / 账单」页面看到消费明细，充值后留意是否扣费正常
3. key 泄露了怎么办：去平台「删除」旧的、重新生成一个，再跑 `cx check` 或重新运行安装脚本更新
