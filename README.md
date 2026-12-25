# Yui

Yui 是一个装在 Mac 上的大纲笔记，所有内容都存在你自己的电脑里。这里提供安装包和自动更新。

**[下载最新版](https://github.com/caijinyc/yui-release/releases/latest)**（需要 macOS 14 及以上、Apple 芯片）

## 安装

1. 在[最新版本](https://github.com/caijinyc/yui-release/releases/latest)里下载 `.dmg` 文件。
2. 打开它，把 Yui 拖进“应用程序”。
3. 打开 Yui。以后有新版本，左下角会提示，点一下就能更新。

安装包经过 Apple 公证。

## 和 Fewdo 同步待办

[Fewdo](https://github.com/caijinyc/fewdo-release/releases/latest) 是一个待办应用。装上这个小工具，Yui 和 Fewdo 里的待办就能双向同步：在一边新增、改名、改期、完成或删除，另一边会自动更新。

需要 Yui 1.0.0 和 Fewdo 0.2.115，或更新的版本。在“终端”里运行：

```bash
curl -fsSL https://raw.githubusercontent.com/caijinyc/yui-release/main/install-fewdo-sync.sh | sh
```

装好后打开 Yui 和 Fewdo，再运行：

```bash
~/.local/bin/yui-fewdo-sync
```

浏览器里会打开一个页面，列出同步会改动的每一条待办。看过没问题，点“开始同步”。**点之前不会改动任何内容。**之后它在后台运行，重启电脑也会自动开始，页面可以关掉。

- Yui 里没完成的待办会进入 Fewdo 的“yui-sync”清单。
- Fewdo 里带日期的待办会进入 Yui 的“fewdo-sync”页面。
- 同一条待办两边都改了，以后改的为准。

其他命令：

| 命令 | 作用 |
| --- | --- |
| `yui-fewdo-sync diff` | 在终端里看待同步的改动 |
| `yui-fewdo-sync status` | 查看两个应用是否连上、上次同步时间 |
| `yui-fewdo-sync stop` | 停止同步 |
| `yui-fewdo-sync uninstall` | 停止同步并删除这个工具，待办都会保留 |

提示找不到命令时，在前面加上 `~/.local/bin/`。更新时重新运行安装命令即可。

## 使用 GitHub 双向同步

除了 iCloud 云盘同步，Yui 也支持通过你自己的 GitHub 私有仓库在多台 Mac 间双向同步笔记、附件、PDF 阅读记录与 AI 对话，并自动在仓库里生成可读的 Markdown（`journals/`、`pages/`）。不需要本机安装 `git`。

1. 新建一个 GitHub **私有仓库**，并创建一个对该仓库拥有 `Contents: Read and write` 权限的 [Fine-grained PAT](https://github.com/settings/personal-access-tokens/new)。
2. 打开 Yui，进入 **设置（`⌘,`）→ 数据与备份 → GitHub 同步**，填入仓库名与 Token，点 **连接并同步**。

完整配置步骤、目录说明、换机恢复与常见问题，见 **[GitHub 同步使用教程](docs/github-sync.md)**。

## 以前用过 Knot？

Yui 就是改名后的 Knot。在 Knot 里照常更新就会变成 Yui，笔记和设置都会保留。

---

Yui is a local-first outliner for macOS. [Download the latest version](https://github.com/caijinyc/yui-release/releases/latest) (macOS 14 or later, Apple silicon), open the `.dmg` and drag Yui into Applications. Updates install from inside the app. If you used Knot, Yui is the same app under a new name: update as usual and your notes stay where they are.

**Sync todos with Fewdo.** With Yui 1.0.0 and [Fewdo](https://github.com/caijinyc/fewdo-release/releases/latest) 0.2.115 or later, run `curl -fsSL https://raw.githubusercontent.com/caijinyc/yui-release/main/install-fewdo-sync.sh | sh`, then `~/.local/bin/yui-fewdo-sync`. A page opens that lists every change the first sync would make. Nothing changes until you press the start button.

**Sync across Macs with GitHub.** Yui supports lossless two-way sync via your own private GitHub repository (notes, attachments up to 50 MB, PDF highlights & reading logs, AI chats) plus an automatic readable Markdown mirror (`journals/`, `pages/`). Open **Settings (`⌘,`) → Data & Backups → GitHub Sync** and connect a private repo with a Fine-grained PAT (`Contents: Read and write`). See the full step-by-step guide in **[docs/github-sync.md](docs/github-sync.md#sync-with-github)**.
