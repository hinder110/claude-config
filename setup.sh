#!/usr/bin/env bash
#
# Claude Code 配置同步脚本
# 用法: bash setup.sh [--force]
#   --force  跳过确认，直接覆盖安装
# API key 请用 ccswitch 配置，本脚本不管理
#
set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FORCE=false

for arg in "$@"; do
  case "$arg" in
    --force|-f) FORCE=true ;;
    --help|-h)
      echo "用法: bash setup.sh [--force]"
      echo "同步 Claude Code 配置到本机"
      echo "  --force  跳过确认，直接覆盖安装"
      echo ""
      echo "API key 请用 ccswitch 配置，本脚本不管理 key。"
      exit 0
      ;;
  esac
done

echo -e "${BLUE}╔══════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║   Claude Code 配置同步工具              ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════╝${NC}"
echo ""

if ! command -v claude &>/dev/null; then
  echo -e "${YELLOW}⚠ Claude Code 未安装，请先安装:${NC}"
  echo "  npm install -g @anthropic-ai/claude-code"
  echo ""
fi

mkdir -p ~/.claude

# ── 1. 备份现有配置 ──
if [ -f ~/.claude/CLAUDE.md ] || [ -f ~/.claude/settings.json ]; then
  BACKUP_DIR=~/.claude/backups/$(date +%Y%m%d_%H%M%S)
  mkdir -p "$BACKUP_DIR"
  echo -e "${YELLOW}📦 备份现有配置到 $BACKUP_DIR${NC}"
  [ -f ~/.claude/CLAUDE.md ] && cp ~/.claude/CLAUDE.md "$BACKUP_DIR/"
  [ -f ~/.claude/settings.json ] && cp ~/.claude/settings.json "$BACKUP_DIR/"
  [ -f ~/.claude/settings.local.json ] && cp ~/.claude/settings.local.json "$BACKUP_DIR/"
fi

# ── 2. 安装 CLAUDE.md ──
echo -e "${GREEN}📝 安装全局 CLAUDE.md ...${NC}"
if [ -f ~/.claude/CLAUDE.md ] && [ "$FORCE" != true ]; then
  echo -e "${YELLOW}   已存在 ~/.claude/CLAUDE.md，跳过（用 --force 覆盖）${NC}"
else
  cp "$SCRIPT_DIR/CLAUDE.md" ~/.claude/CLAUDE.md
  echo -e "${GREEN}   ✓ 已安装${NC}"
fi

# ── 3. 安装 settings.json ──
echo -e "${GREEN}⚙  安装 settings.json ...${NC}"
if [ -f ~/.claude/settings.json ] && [ "$FORCE" != true ]; then
  echo -e "${YELLOW}   已存在 ~/.claude/settings.json，跳过（用 --force 覆盖）${NC}"
else
  cp "$SCRIPT_DIR/settings.json" ~/.claude/settings.json
  echo -e "${GREEN}   ✓ 已安装${NC}"
fi

# ── 4. 安装插件市场列表 ──
echo -e "${GREEN}🔌 配置插件市场 ...${NC}"
if [ -f "$SCRIPT_DIR/known_marketplaces.json" ]; then
  mkdir -p ~/.claude/plugins
  cp "$SCRIPT_DIR/known_marketplaces.json" ~/.claude/plugins/known_marketplaces.json
  echo -e "${GREEN}   ✓ 插件市场列表已安装${NC}"
  echo -e "${YELLOW}   ℹ  重新安装插件请在 Claude Code 中运行:${NC}"
  echo -e "${YELLOW}      /plugin install superpowers@claude-plugins-official${NC}"
  echo -e "${YELLOW}      /plugin install andrej-karpathy-skills@karpathy-skills${NC}"
  echo -e "${YELLOW}      /plugin install caveman@caveman${NC}"
  echo -e "${YELLOW}      /plugin install plugin-development@cc-plugins${NC}"
fi

# ── 5. 安装自定义 Skills ──
echo -e "${GREEN}🧩 安装自定义 Skills ...${NC}"
if [ -d "$SCRIPT_DIR/skills" ]; then
  mkdir -p ~/.claude/skills
  for skill_dir in "$SCRIPT_DIR/skills/"*; do
    if [ -d "$skill_dir" ]; then
      skill_name=$(basename "$skill_dir")
      target=~/.claude/skills/"$skill_name"
      if [ -d "$target" ] && [ "$FORCE" != true ]; then
        echo -e "${YELLOW}   跳过 $skill_name（已存在）${NC}"
      else
        rm -rf "$target"
        cp -r "$skill_dir" "$target"
        echo -e "${GREEN}   ✓ $skill_name${NC}"
      fi
    fi
  done
fi

# ── 总结 ──
echo ""
echo -e "${BLUE}════════════════════════════════════════════${NC}"
echo -e "${GREEN}✅ Claude Code 配置同步完成！${NC}"
echo -e "${BLUE}════════════════════════════════════════════${NC}"
echo ""
echo -e "已安装的配置:"
echo -e "  📝 ~/.claude/CLAUDE.md         全局指令"
echo -e "  ⚙  ~/.claude/settings.json     主配置"
echo -e "  🔌 ~/.claude/plugins/          插件市场"
echo -e "  🧩 ~/.claude/skills/           自定义 Skills"
echo ""
echo -e "${YELLOW}⚠  API key 请用 ccswitch 配置${NC}"
echo -e "${YELLOW}⚠  安装插件请在 Claude Code 中运行对应的 /plugin install 命令${NC}"
