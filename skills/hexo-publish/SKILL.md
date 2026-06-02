---
name: hexo-publish
description: Use when publishing a Hexo blog post — after writing or editing markdown in source/_posts/, before declaring the task complete. Covers generate, deploy, and source backup.
---

# Hexo Blog Publish

## Overview

Hexo has two separate concerns: the **generated site** (public/) deployed to GitHub Pages, and the **source code** (markdown + config + themes) backed up to a separate repo. Both need handling.

## When to Use

- After writing or editing any `source/_posts/*.md` file
- After changing theme config or `_config.yml`
- User asks to "publish", "deploy", "upload", or "post" to the blog

## Workflow

```
Write/Edit Post → Generate → Deploy → Backup Source
```

### 1. Generate

```bash
npx hexo generate
```

Converts markdown to static HTML in `public/`. Always run this before deploy.

### 2. Deploy

```bash
npx hexo deploy
```

Pushes `public/` to the GitHub Pages repo (configured in `_config.yml` under `deploy:`). This is what makes the post live.

### 3. Backup Source

```bash
git add -A && git commit -m "post: <title>" && git push
```

Commits the markdown source, config, and themes to the source backup repo. This is separate from deploy — `hexo deploy` only pushes generated HTML, not source.

**CRITICAL:** Never skip this step. Without it, only the generated output is saved and source can be lost.

**If themes show as gitlinks (mode 160000):**
```bash
rm -rf themes/*/.git && git add -A && git commit --amend --no-edit
```

## Common Mistakes

| Mistake | Fix |
|---------|-----|
| Only ran `hexo deploy`, forgot `hexo generate` | Generate first, then deploy |
| Only deployed, forgot to commit source | Run step 3 — source backup is separate |
| Themes committed as submodules (mode 160000) | Remove `.git` dirs from theme folders |
| Post not showing on homepage | Cloudflare cache — purge cache or wait 1-2 min |
| Can't see article at all | Verify with direct URL: `https://<domain>/YYYY/MM/DD/<slug>/` |

## Quick Reference

| Step | Command | What it does |
|------|---------|-------------|
| Generate | `npx hexo generate` | Markdown → HTML in public/ |
| Deploy | `npx hexo deploy` | Push public/ to GitHub Pages |
| Source backup | `git add -A && git commit -m "post: ..." && git push` | Save source to backup repo |
