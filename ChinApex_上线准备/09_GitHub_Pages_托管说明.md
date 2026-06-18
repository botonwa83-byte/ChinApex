# GitHub Pages 托管说明（隐私政策 / 用户协议 / 技术支持）

> 本文件夹内已生成 `docs/` 静态页面。上线时可复制到仓库根目录 `docs/`，推送后启用 GitHub Pages。

## 已生成的文件

```text
docs/
├── index.html      首页（汇总三个链接）
├── privacy.html    隐私政策（ASC 必填 URL）
├── terms.html      用户协议（EULA）
└── support.html    技术支持（ASC 支持网址）
```

## 启用步骤

1. 将本文件夹中的 `docs/` 复制到 ChinApex 仓库根目录。

2. 提交并推送：

```sh
cd /Users/fengwang/Documents/trae_projects/chinapex
git add docs
git commit -m "docs: add ChinApex launch policy pages"
git push
```

3. 打开 GitHub 仓库 → Settings → Pages：

- Source 选 `Deploy from a branch`
- Branch 选 `main`
- 目录选 `/docs`
- 保存后等待 1-2 分钟

4. 预期链接（账号 `botonwa83-byte`、仓库名 `chinapex`）：

| 用途 | 链接 |
|------|------|
| 隐私政策（ASC 必填） | `https://botonwa83-byte.github.io/chinapex/privacy.html` |
| 用户协议 | `https://botonwa83-byte.github.io/chinapex/terms.html` |
| 技术支持（ASC 支持网址） | `https://botonwa83-byte.github.io/chinapex/support.html` |
| 首页 | `https://botonwa83-byte.github.io/chinapex/` |

> 如果 GitHub 用户名或仓库名不同，需要同步替换以上链接，并更新 App 内付费墙/更多页链接。

## 备注

- GitHub 免费账户通常要求仓库 Public 才能使用 Pages。
- 如果不想公开仓库，可把这几个 HTML 放到 Cloudflare Pages、Vercel 或任意静态托管，并把 ASC 与 App 内链接改成对应域名。
- 页面为纯静态、自适应，无需构建。
