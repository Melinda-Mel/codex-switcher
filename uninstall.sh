#!/usr/bin/env bash
# Codex-Switcher 一键卸载/还原脚本
# 只移除本工具加进去的东西，不碰你原本的配置和 ChatGPT 通道。
set -u

CONFIG="${CODEX_HOME:-$HOME/.codex}/config.toml"
CATALOG_DIR="${CODEX_HOME:-$HOME/.codex}/catalogs"
BIN_DIR="$HOME/.local/bin"
CACHE="${CODEX_HOME:-$HOME/.codex}/models_cache.json"

C_GREEN='\033[32m'; C_YELLOW='\033[33m'; C_RED='\033[31m'; C_RESET='\033[0m'
ok()   { printf "${C_GREEN}%s${C_RESET}\n" "$*"; }
warn() { printf "${C_YELLOW}%s${C_RESET}\n" "$*"; }
err()  { printf "${C_RED}%s${C_RESET}\n" "$*"; }

echo ""
echo "Codex-Switcher 卸载还原"

# 1. 优先用最近的自动备份还原
LATEST=$(ls -t "$CONFIG.bak-cxswitcher-"* 2>/dev/null | head -1)
if [ -n "$LATEST" ]; then
  echo "找到安装时的自动备份：$LATEST"
  printf "是否用它还原配置？（还原后国产模型通道将被移除）[Y/n] "
  read -r ans
  if [ "${ans:-Y}" != "n" ] && [ "${ans:-Y}" != "N" ]; then
    cp "$CONFIG" "$CONFIG.bak-uninstall-$(date +%Y%m%d-%H%M%S)"
    cp "$LATEST" "$CONFIG"
    ok "已还原到安装前的配置"
  fi
else
  # 没有备份则手动删除国产 provider 段
  echo "未找到备份，将直接删除国产模型配置段。"
  if [ -f "$CONFIG" ]; then
    cp "$CONFIG" "$CONFIG.bak-uninstall-$(date +%Y%m%d-%H%M%S)"
    awk '
      /^\[model_providers\.(zai|deepseek|minimax|dashscope)\]/ {skip=1; next}
      /^\[/ {skip=0}
      skip==0 {print}
    ' "$CONFIG" > "$CONFIG.tmp" && mv "$CONFIG.tmp" "$CONFIG"
    # 如果顶层 model_provider 指向已删除的国产家，清掉它回到默认 ChatGPT
    grep -qE '^model_provider[[:space:]]*=[[:space:]]*"(zai|deepseek|minimax|dashscope)"' "$CONFIG" \
      && grep -v -E '^model_provider[[:space:]]*=' "$CONFIG" > "$CONFIG.tmp" && mv "$CONFIG.tmp" "$CONFIG"
    grep -v -E '^model[[:space:]]*=|^model_catalog_json[[:space:]]*=' "$CONFIG" > "$CONFIG.tmp" && mv "$CONFIG.tmp" "$CONFIG"
    ok "已删除国产模型配置，回到 ChatGPT 默认"
  fi
fi

# 2. 删除 cx 命令
[ -f "$BIN_DIR/cx" ] && rm -f "$BIN_DIR/cx" && ok "已删除命令 $BIN_DIR/cx"

# 3. 删除模型目录
[ -d "$CATALOG_DIR" ] && rm -rf "$CATALOG_DIR" && ok "已删除模型目录 $CATALOG_DIR"

# 4. 清理缓存
rm -f "$CACHE"

# 5. 桌面切换器
[ -e "$HOME/Desktop/Codex模型切换.app" ] && rm -rf "$HOME/Desktop/Codex模型切换.app" && ok "已删除桌面切换器"

echo ""
ok "卸载完成。重启 Codex（Cmd+Q）后即完全回到最初状态。"
