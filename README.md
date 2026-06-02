# Claude Code Config Sync

我的 Claude Code 配置同步仓库。在新机器上一键恢复所有配置。

## 快速开始（新机器）

```bash
# 1. 克隆仓库
git clone https://github.com/hinder110/claude-config.git
cd claude-config

# 2. 安装 Claude Code（如果还没装）
npm install -g @anthropic-ai/claude-code

# 3. 运行同步脚本
bash setup.sh

# 4. 编辑 API key
vim ~/.claude/settings.json
# 把 YOUR_API_KEY_HERE 替换为你的 DeepSeek API key

# 5. 安装插件（在 Claude Code 中依次运行）
claude
# /plugin install superpowers@claude-plugins-official
# /plugin install andrej-karpathy-skills@karpathy-skills
# /plugin install caveman@caveman
# /plugin install plugin-development@cc-plugins
```

## 包含内容

| 文件 | 说明 |
|---|---|
| `CLAUDE.md` | 全局指令（CodeGraph 优先、Git 工作流） |
| `settings.json` | 主配置模板（DeepSeek 后端、权限预设） |
| `settings.local.json` | 本地权限配置 |
| `known_marketplaces.json` | 插件市场地址 |
| `skills/` | 自定义 Skills（frontend-design, hexo-publish, karpathy-guidelines） |
| `setup.sh` | 一键同步脚本 |

## 更新配置

在当前机器上修改配置后：

```bash
cd ~/git_code/claude-config

# 同步最新配置
cp ~/.claude/CLAUDE.md CLAUDE.md
cp ~/.claude/settings.json settings.json
# 记得把 API key 改回 YOUR_API_KEY_HERE

# 提交推送
git add -A && git commit -m "更新配置" && git push
```
