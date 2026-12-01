#!/bin/bash
# ============================================================
#  codex-switcher → GitHub 一键推送
#
#  作用：自动检查网络和身份 → 推送代码 → 用中文报告结果。
#  用法：双击本文件，或在终端执行：
#        /Users/ilenia/WorkBuddy/2026-09-02-06-43-51/codex-switcher/push-to-github.command
#  可重复运行：已经推成功后再跑，会提示"已是最新"。
# ============================================================

cd "$(dirname "$0")" || { echo "❌ 找不到项目目录"; exit 1; }

REPO="Melinda-Mel/codex-switcher"

say() { printf '%s\n' "$*"; }
pause() {
  if [ -t 0 ]; then
    read -n 1 -s -r -t 600 -p "  按任意键关闭窗口 ..." || true
  fi
  echo
}

say "=============================================="
say "  codex-switcher  →  GitHub 推送"
say "  目标仓库：$REPO"
say "=============================================="
say ""

# ---------- 1/3 网络 ----------
say "【1/3】检查能不能连上 GitHub ..."
CODE=$(curl -sS -m 15 -o /dev/null -w '%{http_code}' https://github.com 2>/dev/null)
[ -z "$CODE" ] && CODE="000"
if [ "$CODE" = "200" ] || [ "$CODE" = "301" ] || [ "$CODE" = "302" ]; then
  say "      ✅ 网络正常（HTTP ${CODE}）"
else
  say "      ❌ 连不上 GitHub（HTTP ${CODE}）"
  say ""
  say "  常见原因：本机开着代理软件 / VPN，把 GitHub 的地址解析错了。"
  say ""
  say "  怎么办（按顺序试）："
  say "    1. 关掉代理软件或 VPN，再双击本文件重跑；"
  say "    2. 换个网络再试（比如手机热点）；"
  say "    3. 在代理软件里把 github.com 设为「直连」。"
  say ""
  say "  （代码本身没问题，本机已经全部改好并提交，只差上传这一步。）"
  pause
  exit 1
fi

# ---------- 2/3 身份 ----------
say "【2/3】检查 GitHub 身份认证 ..."
SSHOUT=$(ssh -o ConnectTimeout=15 -o StrictHostKeyChecking=accept-new -T git@github.com 2>&1 | head -3)
case "$SSHOUT" in
  *"successfully authenticated"*)
    say "      ✅ 认证通过：$SSHOUT"
    ;;
  *"Permission denied"*)
    say "      ❌ 认证被拒：这台电脑的 SSH key 没被 GitHub 认出来。"
    say ""
    say "  怎么办：把下面这把公钥的内容，粘贴到 GitHub → Settings → SSH and GPG keys → New SSH key"
    say "  公钥文件：~/.ssh/id_ed25519.pub"
    say ""
    say "  用的是 Web 界面建仓库的话，也可以改用「网页上传」方式（见说明）。"
    pause
    exit 1
    ;;
  *)
    say "      ⚠️ 认证结果不明确，先继续尝试推送："
    say "         $SSHOUT"
    ;;
esac
say ""

# ---------- 3/3 推送 ----------
say "【3/3】开始推送 ..."
say ""
cd "$(dirname "$0")" || exit 1
git push -u origin main > /tmp/cx-push.log 2>&1
RC=$?
tail -12 /tmp/cx-push.log
say ""

if [ "$RC" -eq 0 ]; then
  say "=============================================="
  say "  ✅ 推送成功！"
  say "=============================================="
  say ""
  say "  仓库地址：https://github.com/$REPO"
  say ""
  say "  正在核对服务器上是否真的收到文件 ..."
  SIZE=$(curl -sS -m 20 "https://api.github.com/repos/$REPO" 2>/dev/null | sed -n 's/.*"size": *\([0-9]*\).*/\1/p' | head -1)
  if [ -n "$SIZE" ] && [ "$SIZE" -gt 0 ]; then
    say "  ✅ 确认收到：服务器上仓库大小 = ${SIZE} KB（之前是 0，说明是空仓库）"
    say ""
    say "  现在别人也能一键安装了，README 里的安装命令已生效。"
  else
    say "  ⚠️ 推送显示成功，但服务器大小读数异常（${SIZE}）。刷新网页看一眼即可。"
  fi
else
  say "=============================================="
  say "  ❌ 推送失败"
  say "=============================================="
  say ""
  if grep -qiE 'could not resolve|connection timed out|connection closed|network is unreachable' /tmp/cx-push.log; then
    say "  原因：网络连不上 GitHub（不是代码问题，也不是权限问题）。"
    say "  怎么办：关掉代理/VPN 或换网络后，重跑本文件。"
  elif grep -qiE 'permission denied|publickey' /tmp/cx-push.log; then
    say "  原因：SSH key 没被 GitHub 认可。"
    say "  怎么办：把 ~/.ssh/id_ed25519.pub 的内容加到 GitHub 的 SSH keys 里。"
  elif grep -qiE 'rejected|non-fast-forward|fetch first' /tmp/cx-push.log; then
    say "  原因：远程仓库里已有内容，和本地对不上。"
    say "  怎么办：告诉我这个提示，我来处理合并。"
  else
    say "  完整报错已存在 /tmp/cx-push.log，把上面那几行发给我，我来判断。"
  fi
fi
say ""
pause
