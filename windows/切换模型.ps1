# ============================================================
#  Codex-Switcher  Windows 版（切换器 + 简易安装）
#  用法：右键本文件 →「使用 PowerShell 运行」，或双击附带的 .bat
#  功能：首次运行会引导填写 key，之后可交互式切换模型通道
# ============================================================
$ErrorActionPreference = "Stop"
$config = Join-Path $env:USERPROFILE ".codex\config.toml"
$catalogDir = Join-Path $env:USERPROFILE ".codex\catalogs"
$cache = Join-Path $env:USERPROFILE ".codex\models_cache.json"

$providers = @(
  @{ key="zai";      name="glm";      base="https://open.bigmodel.cn/api/v1"; model="glm-5.3-flash"; cat="zai.json";      fast="glm-5.3-flash";     pro="glm-5.3" },
  @{ key="deepseek"; name="DeepSeek"; base="https://api.deepseek.com/";       model="deepseek-flash"; cat="deepseek.json"; fast="deepseek-flash";     pro="deepseek-v4-pro" },
  @{ key="minimax";  name="MiniMax";  base="https://api.minimaxi.com/v1";     model="MiniMax-M3.1-Flash"; cat="minimax.json"; fast="MiniMax-M3.1-Flash"; pro="MiniMax-M3" },
  @{ key="dashscope";name="Qwen";     base="https://dashscope.aliyuncs.com/compatible-mode/v1"; model="qwen3-coder-flash"; cat="dashscope.json"; fast="qwen3-coder-flash"; pro="qwen3-coder-plus" }
)

function Write-Center { param($t) Write-Host ("  " + $t) -ForegroundColor Cyan }

if (-not (Test-Path $config)) {
  Write-Host "找不到 Codex 配置：$config" -ForegroundColor Red
  Write-Host "请先安装 ChatGPT 桌面版或 codex CLI，打开一次后再运行。" -ForegroundColor Yellow
  pause; exit 1
}

# ---- 首次运行：若未配置任何国产家，引导填 key ----
$content = Get-Content $config -Raw -ErrorAction SilentlyContinue
$needInstall = $true
foreach ($p in $providers) { if ($content -match "\[model_providers\.$($p.key)\]") { $needInstall = $false } }

if ($needInstall) {
  Write-Host ""
  Write-Host "================= Codex-Switcher 安装 =================" -ForegroundColor Green
  Write-Host "  要接入哪些国产模型？" -ForegroundColor Cyan
  Write-Host "  1) glm   2) DeepSeek   3) MiniMax   4) Qwen   0) 全部" -ForegroundColor Cyan
  $c = Read-Host "  输入数字（多个用逗号，如 1,2；回车=全部）"
  if ([string]::IsNullOrWhiteSpace($c)) { $c = "0" }
  $want = @()
  foreach ($n in ($c -split ",")) {
    switch ($n.Trim()) {
      "0" { $want = 0..3; break }
      "1" { $want += 0 } "2" { $want += 1 } "3" { $want += 2 } "4" { $want += 3 }
    }
  }
  $want = $want | Sort-Object -Unique

  $sb = New-Object System.Text.StringBuilder
  foreach ($i in $want) {
    $p = $providers[$i]
    Write-Host ""
    Write-Host "  ---- $($p.name) ----" -ForegroundColor Yellow
    switch ($p.key) {
      "zai" { Write-Host "    key: https://open.bigmodel.cn 控制台→API Keys；充值→充值/套餐" }
      "deepseek" { Write-Host "    key: https://platform.deepseek.com →API Keys；充值→顶部充值" }
      "minimax" { Write-Host "    key: https://platform.minimaxi.com →API Keys；充值→费用中心" }
      "dashscope" { Write-Host "    key: https://bailian.console.aliyun.com →API-KEY管理；充值→费用中心（即 Qwen/阿里云百炼/DashScope）" }
    }
    $key = Read-Host "    粘贴 API Key（不可见属正常）"
    if ([string]::IsNullOrWhiteSpace($key)) { Write-Host "    跳过" -ForegroundColor Yellow; continue }

    # 验证
    Write-Host "    验证中..." -NoNewline
    try {
      $body = @{ model = $p.model; input = "回复:好" } | ConvertTo-Json
      $resp = Invoke-RestMethod -Uri ($p.base.TrimEnd("/") + "/responses") -Method Post -Headers @{ Authorization = "Bearer $key" } -ContentType "application/json" -Body $body -TimeoutSec 25
      Write-Host " ✅ 有效" -ForegroundColor Green
    } catch {
      $status = $_.Exception.Response.StatusCode.value__
      switch ($status) {
        401 { Write-Host " ❌ 无效(401)：key 复制漏了字符" -ForegroundColor Red; continue }
        402 { Write-Host " ❌ 余额不足(402)：请先充值" -ForegroundColor Red; continue }
        403 { Write-Host " ❌ 无权限(403)：key 或模型名不对" -ForegroundColor Red; continue }
        default { Write-Host " ⚠ 异常($status)：检查网络/代理" -ForegroundColor Red; continue }
      }
    }

    [void]$sb.AppendLine("")
    [void]$sb.AppendLine("[model_providers.$($p.key)]")
    [void]$sb.AppendLine("name = `"$($p.name)`"")
    [void]$sb.AppendLine("base_url = `"$($p.base)`"")
    [void]$sb.AppendLine("experimental_bearer_token = `"$key`"")
    [void]$sb.AppendLine("wire_api = `"responses`"")
  }
  if ($sb.Length -gt 0) {
    Copy-Item $config "$config.bak-cxswitcher-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
    Add-Content -Path $config -Value $sb.ToString() -Encoding UTF8
    Write-Host "  已写入配置" -ForegroundColor Green
  }

  # 复制模型目录
  $src = Join-Path $PSScriptRoot "catalogs"
  if (Test-Path $src) {
    New-Item -ItemType Directory -Force -Path $catalogDir | Out-Null
    Copy-Item "$src\*.json" $catalogDir -Force
    Write-Host "  模型目录已安装" -ForegroundColor Green
  }
}

# ---- 切换菜单 ----
Write-Host ""
Write-Host "================= 切换模型通道 =================" -ForegroundColor Green
Write-Host "  g) ChatGPT（默认）   1) glm   2) DeepSeek   3) MiniMax   4) Qwen   5) Claude（中转站）" -ForegroundColor Cyan
$ch = Read-Host "  第一步：选平台"
$topProvider = ""; $topModel = ""; $topCatalog = ""
$idx = -1

switch ($ch) {
  "g" { $topProvider = ""; $topModel = ""; $topCatalog = "" }
  "1" { $idx = 0 }
  "2" { $idx = 1 }
  "3" { $idx = 2 }
  "4" { $idx = 3 }
  "5" { $idx = 4 }
  default { Write-Host "无效选择"; pause; exit 1 }
}

if ($idx -eq 4) {
  # Claude 不是国产模型：只做告知，由用户自备 API，不拦截切换
  Write-Host ""
  Write-Host "  【Claude 说明】Claude 需要你自备 API，有两条路：" -ForegroundColor Yellow
  Write-Host "    ① 第三方中转站买 Claude API（如 Kunavo）——推荐，协议已兼容，本工具开箱即用" -ForegroundColor Cyan
  Write-Host "    ② Anthropic 官方 API（console.anthropic.com，key 以 sk-ant- 开头）" -ForegroundColor Cyan
  Write-Host "       注意：官方是自有协议，需配一个兼容地址把它转成 Codex 认的 Responses 协议" -ForegroundColor DarkGray
  Write-Host "  【怎么配置】编辑 %USERPROFILE%\.codex\config.toml，加入下面这段：" -ForegroundColor Cyan
  Write-Host '    [model_providers.kunavo]' -ForegroundColor DarkGray
  Write-Host '    name = "Kunavo"' -ForegroundColor DarkGray
  Write-Host '    base_url = "https://api.kunavo.com/v1"' -ForegroundColor DarkGray
  Write-Host '    wire_api = "responses"' -ForegroundColor DarkGray
  Write-Host '    experimental_bearer_token = "你的key"' -ForegroundColor DarkGray
  Write-Host "  （用官方 key 时把 base_url 换成你的兼容地址、token 换成 sk-ant- 开头的 key；key 别发网上）" -ForegroundColor DarkGray
  Write-Host ""
  Write-Host "  Claude 第二步：选推荐型号" -ForegroundColor Cyan
  Write-Host "    1) Sonnet 5.5（推荐·省额度）" -ForegroundColor Cyan
  Write-Host "    2) Opus 5.5（推荐·均衡）" -ForegroundColor Cyan
  Write-Host "    3) Fable 5.2（推荐·最强）" -ForegroundColor Cyan
  $tier = Read-Host "  选择（回车=1）"
  $topProvider = "kunavo"
  $topModel = switch ($tier) { "2" { "claude-opus-5-5" } "3" { "claude-fable-5-2" } default { "claude-sonnet-5-5" } }
  $topCatalog = Join-Path $catalogDir "kunavo.json"
} elseif ($idx -ge 0) {
  $p = $providers[$idx]
  Write-Host "  $($p.name) 第二步：选默认档" -ForegroundColor Cyan
  Write-Host "    f) fast 快速档（推荐·省额度）—— $($p.fast)" -ForegroundColor Cyan
  Write-Host "    p) pro  旗舰档（推荐·最强）—— $($p.pro)" -ForegroundColor Cyan
  $tier = Read-Host "  选择（回车=f）"
  $topProvider = $p.key
  $topModel = if ($tier -eq "p" -or $tier -eq "2") { $p.pro } else { $p.fast }
  $topCatalog = Join-Path $catalogDir $p.cat
}

$lines = Get-Content $config
$kept = $lines | Where-Object { $_ -notmatch '^(model_provider|model|model_catalog_json)\s*=' }
$newTop = @()
if ($topModel)    { $newTop += "model = `"$topModel`"" }
if ($topProvider) { $newTop += "model_provider = `"$topProvider`"" }
if ($topCatalog)  { $newTop += "model_catalog_json = `"$topCatalog`"" }
($newTop + $kept) | Set-Content $config -Encoding UTF8
Remove-Item $cache -ErrorAction SilentlyContinue

Write-Host "已切换。" -ForegroundColor Green
Write-Host "请完全退出并重启 Codex 后生效。" -ForegroundColor Yellow
pause
