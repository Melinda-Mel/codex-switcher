#!/usr/bin/env bash
# ============================================================
#  Codex-Switcher 一键安装向导
#  帮你把国产模型（glm/DeepSeek/MiniMax/Qwen）接入 Codex，
#  全程不碰你原来的 ChatGPT 通道，key 只存本机、权限仅本人可读。
#
#  用法：bash install.sh
# ============================================================
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG="${CODEX_HOME:-$HOME/.codex}/config.toml"
CATALOG_DIR="${CODEX_HOME:-$HOME/.codex}/catalogs"
BIN_DIR="$HOME/.local/bin"

C_BOLD='\033[1m'; C_GREEN='\033[32m'; C_RED='\033[31m'; C_YELLOW='\033[33m'; C_CYAN='\033[36m'; C_RESET='\033[0m'
info()  { printf "${C_CYAN}%s${C_RESET}\n" "$*"; }
ok()    { printf "${C_GREEN}%s${C_RESET}\n" "$*"; }
warn()  { printf "${C_YELLOW}%s${C_RESET}\n" "$*"; }
err()   { printf "${C_RED}%s${C_RESET}\n" "$*"; }

echo ""
echo "================================================"
echo "  Codex-Switcher  国产模型接入向导"
echo "================================================"
echo ""

# ---------- 1. 检查环境 ----------
if [ ! -f "$CONFIG" ]; then
  err "没找到 Codex 配置文件：$CONFIG"
  echo "请先安装 Codex（ChatGPT 桌面版 或 codex CLI），至少打开过一次，再回来运行本脚本。"
  exit 1
fi

# ---------- 2. 备份 ----------
BACKUP="$CONFIG.bak-cxswitcher-$(date +%Y%m%d-%H%M%S)"
cp "$CONFIG" "$BACKUP"
ok "已备份现有配置 → $BACKUP"

# ---------- 3. 选渠道 ----------
echo ""
info "要接入哪些国产模型？（可多选，用逗号分隔，例如 1,2；直接回车 = 全部接入）"
echo "  1) glm           2) DeepSeek      3) MiniMax      4) Qwen"
printf "你的选择: "
read -r CHOICE
CHOICE="${CHOICE:-1,2,3,4}"

SELECTED=()
for n in $(echo "$CHOICE" | tr ',' ' '); do
  case "$n" in
    1) SELECTED+=("zai");;
    2) SELECTED+=("deepseek");;
    3) SELECTED+=("minimax");;
    4) SELECTED+=("dashscope");;
    *) warn "忽略无法识别的选项: $n";;
  esac
done
[ ${#SELECTED[@]} -eq 0 ] && { err "没有选中任何渠道，退出。"; exit 1; }

# ---------- 4. 逐家引导 + 填 key + 验证 ----------
declare -A DECLARED=(
  [zai]="[model_providers.zai]|name = \"glm\"|base_url = \"https://open.bigmodel.cn/api/v1\"|wire_api = \"responses\"|"
  [deepseek]="[model_providers.deepseek]|name = \"DeepSeek\"|base_url = \"https://api.deepseek.com/\"|wire_api = \"responses\"|"
  [minimax]="[model_providers.minimax]|name = \"MiniMax\"|base_url = \"https://api.minimaxi.com/v1\"|wire_api = \"responses\"|"
  [dashscope]="[model_providers.dashscope]|name = \"Qwen\"|base_url = \"https://dashscope.aliyuncs.com/compatible-mode/v1\"|wire_api = \"responses\"|"
)

validate_key() {
  local base="$1" key="$2" model="$3"
  local code body
  body=$(curl -sS -m 25 -w '\n__HTTP__:%{http_code}' "${base%/}/responses" \
    -H "Authorization: Bearer $key" -H "Content-Type: application/json" \
    -d "{\"model\":\"$model\",\"input\":\"回复:好\"}" 2>/dev/null)
  code=$(printf '%s' "$body" | sed -n 's/.*__HTTP__:\([0-9]*\).*/\1/p')
  echo "$code"
}

for prov in "${SELECTED[@]}"; do
  echo ""
  echo "------------------------------------------------"
  case "$prov" in
    zai)
      echo "${C_BOLD}glm${C_RESET}"
      echo "  申请 key：打开 https://open.bigmodel.cn → 右上角「控制台」→ 左侧「API Keys」→ 新建并复制"
      echo "  充值：控制台 →「充值/套餐」；如果你买的是「GLM Coding Plan 编码套餐」，key 在套餐页获取"
      TEST_MODEL="glm-5.3-flash";;
    deepseek)
      echo "${C_BOLD}DeepSeek${C_RESET}"
      echo "  申请 key：打开 https://platform.deepseek.com → 左侧「API Keys」→ 创建并复制"
      echo "  充值：顶部「充值」入口，最低充 1 元即可体验"
      TEST_MODEL="deepseek-flash";;
    minimax)
      echo "${C_BOLD}MiniMax${C_RESET}"
      echo "  申请 key：打开 https://platform.minimaxi.com →「接口密钥 / API Keys」→ 创建并复制"
      echo "  充值：控制台「费用中心」"
      TEST_MODEL="MiniMax-M3.1-Flash";;
    dashscope)
      echo "${C_BOLD}Qwen（阿里云百炼 / DashScope）${C_RESET}"
      echo "  申请 key：打开 https://bailian.console.aliyun.com → 右上角头像 →「API-KEY 管理」→ 创建并复制"
      echo "  充值：控制台「费用中心」→ 充值或购买资源包"
      echo "  （小贴士：Qwen = 阿里云百炼 = DashScope，都是同一家，别迷路）"
      TEST_MODEL="qwen3-coder-flash";;
  esac

  # 若已配置过，询问是否覆盖
  if grep -q "\[model_providers\.${prov}\]" "$CONFIG" 2>/dev/null; then
    warn "检测到 ${prov} 已经配置过。"
    printf "  是否跳过（保留旧 key）？[Y/n] "
    read -r skip
    [ "${skip:-Y}" != "n" ] && [ "${skip:-Y}" != "N" ] && { ok "  已跳过 ${prov}"; continue; }
  fi

  # 输入 key（隐藏回显）
  while true; do
    printf "  粘贴 ${prov} 的 API Key（输入时看不到是正常的）: "
    read -rs KEY
    echo ""
    [ -n "$KEY" ] || { warn "  key 不能为空，请重新输入"; continue; }

    printf "  正在验证 key..."
    code=$(validate_key "$(echo "${DECLARED[$prov]}" | awk -F'|' '/base_url/{print $2}' | sed 's/base_url = "//; s/"//')" "$KEY" "$TEST_MODEL")
    echo ""

    case "$code" in
      200) ok "  ✅ key 有效！${prov} 接入成功。"; break;;
      401) err "  ❌ key 无效（HTTP 401）：多半是复制时漏了字符，请回到平台重新完整复制后再试";;
      402|403) err "  ❌ 未通过（HTTP $code）：key 格式对，但余额不足或没有该模型的权限。请先充值，再回来重试";;
      429) err "  ⚠️  请求太频繁被限流（HTTP 429），等一两分钟再重试";;
      *)   err "  ⚠️  连接异常（HTTP ${code:-无响应}）：请检查网络或代理是否能访问该平台";;
    esac
    printf "  重试输入？[Y/n] "
    read -r retry
    [ "${retry:-Y}" = "n" ] || [ "${retry:-Y}" = "N" ] && { warn "  已跳过 ${prov}（未接入）"; KEY=""; break; }
  done

  # 写入配置
  if [ -n "$KEY" ]; then
    block="${DECLARED[$prov]}"
    {
      echo ""
      printf '%s\n' "$(echo "$block" | awk -F'|' 'NF{print $1}')"
      echo "$block" | awk -F'|' 'NF>1{print $2}'
      echo "$block" | awk -F'|' 'NF>2{print $3}'
      echo "experimental_bearer_token = \"$KEY\""
      echo "$block" | awk -F'|' 'NF>4{print $4}'
    } >> "$CONFIG"
  fi
done

# ---------- 5. 安装 cx 命令 ----------
mkdir -p "$BIN_DIR"
cp "$SCRIPT_DIR/cx" "$BIN_DIR/cx"
chmod +x "$BIN_DIR/cx"
ok "切换命令已安装：$BIN_DIR/cx"

# 若 BIN_DIR 不在 PATH，提示
case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *) warn "提示：$BIN_DIR 不在你的 PATH 里，重启终端后可用；或手动加一行到 ~/.zshrc：export PATH=\"\$HOME/.local/bin:\$PATH\"";;
esac

# ---------- 6. 安装模型目录 ----------
mkdir -p "$CATALOG_DIR"
cp "$SCRIPT_DIR"/catalogs/*.json "$CATALOG_DIR/"
ok "模型目录已安装到 $CATALOG_DIR"

# ---------- 7. 收紧配置权限 ----------
chmod 600 "$CONFIG" 2>/dev/null
ok "配置文件权限已设为仅本人可读（保护你的 key）"

# ---------- 8. 可选：桌面切换器（仅 macOS） ----------
if [ "$(uname -s)" = "Darwin" ]; then
  echo ""
  printf "是否在桌面生成「双击切换器」应用？（需要 macOS 自带工具，几秒钟）[Y/n] "
  read -r mkapp
  if [ "${mkapp:-Y}" != "n" ] && [ "${mkapp:-Y}" != "N" ]; then
    if [ -f "$SCRIPT_DIR/switcher/Codex模型切换.applescript" ]; then
      osacompile -o "$HOME/Desktop/Codex模型切换.app" "$SCRIPT_DIR/switcher/Codex模型切换.applescript" 2>/dev/null \
        && ok "已在桌面生成「Codex模型切换.app」" \
        || warn "桌面切换器生成失败（不影响命令行使用），可稍后手动生成"
    else
      warn "未找到切换器源码，跳过"
    fi
  fi
fi

# ---------- 9. 收尾 ----------
echo ""
echo "================================================"
echo "  全部完成！"
echo "================================================"
ok "  默认仍是 ChatGPT，你的原配置没被动过。"
echo "  切换方法："
echo "    终端输入  cx glm / cx ds / cx mm / cx qwen  →  切换国产模型（每家 fast/pro 两档）"
echo "    终端输入  cx chatgpt                      →  切回 ChatGPT"
echo "    终端输入  cx check                        →  体检所有 key"
echo "  （切换后记得 Cmd+Q 完全退出 Codex 再打开）"
echo ""
echo "  如需卸载还原：bash $SCRIPT_DIR/uninstall.sh"
