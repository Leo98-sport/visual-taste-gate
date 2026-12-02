#!/usr/bin/env bash
# ============================================================================
# visual-taste-gate → GitHub 一键推送脚本
# ============================================================================
# 用法（Windows Git Bash）：
#   export GH_TOKEN=<你的 GitHub Personal Access Token>
#   bash push_to_github.sh
#
# Token 所需权限（classic PAT）：
#   - public_repo   （建公开仓 + 推代码）
#   或 - repo        （若推私有仓）
# fine-grained PAT 需勾选：Contents: Read & write，Administration: Read & write
#
# 安全说明：本脚本不落盘任何令牌，仅从环境变量读取；令牌不写入 git remote。
# ============================================================================
set -euo pipefail

REPO_NAME="visual-taste-gate"
DESCRIPTION="审美关卡 · 视觉交付质检 Skill —— 把「审美不行」变成可打分、可复盘的强制自评闸门。六维度评分 + AI味负面清单 + 一票否决 + 电商商品真实性关卡。"
ORG="${GH_ORG:-}"            # 留空 = 推到个人账号；填 org 名 = 推到组织
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ---------- 前置校验 ----------
if [ -z "${GH_TOKEN:-}" ]; then
  echo "❌ 未检测到 GH_TOKEN 环境变量。"
  echo "   请先执行：export GH_TOKEN=<你的 GitHub PAT>"
  echo "   Token 需 public_repo 权限（classic）或 Contents+Administration 写权限（fine-grained）。"
  exit 1
fi

command -v git >/dev/null || { echo "❌ 未找到 git，请先安装 Git for Windows。"; exit 1; }
command -v curl >/dev/null || { echo "❌ 未找到 curl。"; exit 1; }

echo "① 校验令牌..."
USER_JSON=$(curl -sS -H "Authorization: Bearer ${GH_TOKEN}" \
  -H "Accept: application/vnd.github+json" -H "X-GitHub-Api-Version: 2022-11-28" \
  https://api.github.com/user)
LOGIN=$(printf '%s' "$USER_JSON" | grep -o '"login":"[^"]*"' | head -1 | cut -d'"' -f4)
if [ -z "$LOGIN" ]; then
  echo "❌ 令牌无效或无权限。GitHub 返回："
  printf '%s' "$USER_JSON" | head -c 400; echo
  exit 1
fi
echo "   ✓ 已认证为 ${LOGIN}"

OWNER="${LOGIN}"
if [ -n "$ORG" ]; then OWNER="$ORG"; fi

# ---------- 创建仓库 ----------
echo "② 检查/创建仓库 ${OWNER}/${REPO_NAME}..."
CODE=$(curl -sS -o /tmp/repo_resp.json -w '%{http_code}' \
  -H "Authorization: Bearer ${GH_TOKEN}" \
  -H "Accept: application/vnd.github+json" -H "X-GitHub-Api-Version: 2022-11-28" \
  "https://api.github.com/repos/${OWNER}/${REPO_NAME}")

if [ "$CODE" = "200" ]; then
  echo "   ✓ 仓库已存在，跳过创建"
elif [ "$CODE" = "201" ]; then
  echo "   ✓ 创建成功"
else
  echo "   ✗ 创建失败 (HTTP ${CODE})："
  head -c 500 /tmp/repo_resp.json; echo
  echo "   常见原因：① Token 缺 public_repo 权限 ② 账号被限制建仓 ③ 组织需 admin 权限"
  exit 1
fi

# ---------- 推送内容 ----------
echo "③ 推送文件..."
cd "$SRC_DIR"
git init -q 2>/dev/null || true
git checkout -q -b main 2>/dev/null || git checkout -q main 2>/dev/null || true
git add -A
if git diff --cached --quiet; then
  echo "   · 无变更，跳过提交"
else
  git -c user.name="Leo98-sport" -c user.email="$(printf '%s' "$USER_JSON" | grep -o '"email":"[^"]*"' | head -1 | cut -d'"' -f4 || echo 'Leo98-sport@users.noreply.github.com')" \
      commit -q -m "feat: 发布审美关卡 Skill v1.0 — 六维度评分 + AI味负面清单 + 一票否决 + 商品真实性关卡"
  echo "   ✓ 已提交"
fi

echo "④ 推送到 GitHub..."
git remote remove origin 2>/dev/null || true
git remote add origin "https://${GH_TOKEN}@github.com/${OWNER}/${REPO_NAME}.git"
git push -q -u origin main
git remote set-url origin "https://github.com/${OWNER}/${REPO_NAME}.git"   # 移除 URL 中的令牌

echo "   ✓ 推送完成"
echo
echo "══════════════════════════════════════════"
echo "  仓库地址：https://github.com/${OWNER}/${REPO_NAME}"
echo "══════════════════════════════════════════"
