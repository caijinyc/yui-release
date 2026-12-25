# 使用 GitHub 双向同步

简体中文 · [English](#sync-with-github)

Yui 可以把笔记、图片与 PDF 附件、PDF 高亮、阅读记录、写作活跃度以及 AI 对话，直接同步到你自己的 GitHub 仓库，并在多台 Mac 之间自动无损双向合并。

同步时还会自动在仓库里生成可读的 Markdown 文件（`journals/`、`pages/`、`tags/`），打开 GitHub 网页就能直接浏览笔记和改动历史。整个过程直连 GitHub API，不需要在本机安装或配置 `git`。

---

## 1. 创建一个私有仓库

1. 打开 [github.com/new](https://github.com/new) 新建一个仓库，例如 `yui-notes`。
2. 建议务必选择 **Private（私有）**，避免个人笔记对外公开。
3. 仓库可以是完全空的，也可以已经包含 `README.md` 或其他文件（Yui 不会修改或删除仓库里原本的非 Yui 文件）。

## 2. 创建 Personal Access Token（PAT）

推荐使用权限最小化的 **Fine-grained Personal Access Token**：

1. 打开 [GitHub Fine-grained tokens 创建页](https://github.com/settings/personal-access-tokens/new)。
2. **Token name**：任意填写，例如 `Yui Sync`。
3. **Expiration**：按需选择有效期（到期后在 Yui 里更换新 Token 即可，不会丢失数据）。
4. **Repository access**：选择 **Only select repositories**，仅勾选刚才新建的笔记仓库。
5. **Permissions → Repository permissions**：
   - 将 **Contents** 设置为 **Read and write**。
   - **Metadata** 会自动勾选为 **Read-only**，其余权限保持 **No access** 即可。
6. 点击 **Generate token**，复制生成的 `github_pat_...` Token（只显示一次）。

> 也兼容 Classic PAT（勾选 `repo` 权限），但更推荐只授权单个仓库的 Fine-grained PAT。

## 3. 在 Yui 中连接并首次同步

1. 打开 Yui，进入 **设置（`⌘,`）→ 数据与备份 → GitHub 同步**。
2. 填入 **GitHub 仓库**（格式为 `用户名/仓库名`，直接粘贴完整 GitHub 链接也可以）。
3. 粘贴刚才生成的 **Personal Access Token**。
4. 如需同步到指定分支或已有仓库的子目录（例如 `notes/yui`），可展开 **高级选项（分支与子目录）** 填写；否则留空默认使用 `main` 分支和根目录。
5. 点击 **测试连接** 确认权限正常，再点击 **连接并同步**。

首次同步完成后，刷新你的 GitHub 仓库即可看到同步上去的笔记和 Markdown 文件。

## 4. 在新 Mac 或第二台 Mac 上启用

1. 在另一台 Mac 上安装并打开 Yui，进入 **设置 → 数据与备份 → GitHub 同步**。
2. 填入**同一个仓库**和 Token（可以共用同一个 Token，也可以为每台 Mac 单独生成），点击 **连接并同步**。
3. 当 Yui 检测到本机还是全新空白笔记库、且仓库里已有笔记时，会出现两种选择：
   - **从 GitHub 恢复并同步**（推荐）：直接还原仓库中的全部笔记、阅读记录、AI 对话与附件，并开启自动同步，不会产生重复的示例页面。
   - **与本地合并**：如果这台 Mac 本机也有需要保留的内容，选择此项执行双向合并。

## 仓库目录结构

```text
<仓库根目录或自定义子目录>/
├── .yui/
│   ├── manifest.json            # 同步元信息、统计与永久删除墓碑
│   ├── nodes/<page-id>.json     # 按页面分片的无损节点数据（用于多设备字段级合并）
│   └── meta/
│       ├── assets.json          # 附件索引
│       ├── pdf_highlights.json  # PDF 高亮批注
│       ├── pdf_reading.json     # PDF 阅读时长与单页停留记录
│       ├── daily_activity.json  # 每日写作活跃度
│       └── agent_sessions/      # 按会话分片的 AI 对话记录
├── journals/                    # 自动生成的可读日记 Markdown（YYYY-MM-DD.md）
├── pages/                       # 自动生成的可读页面 Markdown
├── tags/                        # 自动生成的超级标签 Markdown
└── assets/                      # 按 SHA-256 增量存储的图片与 PDF 附件
```

- `.yui/` 是多台 Mac 间无损双向合并的数据源，请不要手动修改。
- `journals/`、`pages/`、`tags/` 是自动生成的可读镜像（支持 GFM 待办框与内嵌图片预览），仅作只读浏览与历史 diff；**笔记修改请在 Yui 内进行**。
- 仓库里原本已有的其他文件（如 `README.md`、`.gitignore`）不会被 Yui 触碰。

## 同步机制、冲突处理与历史恢复

- **增量传输**：通过 Git Tree SHA-1 比对，只拉取和推送有变化的页面与新增附件；没有任何改动时不会产生多余提交。
- **自动频率**：支持每 5 分钟 / 每 15 分钟 / 每 1 小时 / 仅手动，并支持**退出前同步**。
- **可独立开关**：可按需开启或关闭「同步图片与 PDF（≤ 50 MB）」、「生成可读 Markdown」、「同步 AI 对话」。
- **字段级无损合并**：两台 Mac 离线修改了同一个块的不同字段（例如一台改了正文，另一台改了优先级和截止日期），同步时两边修改都会保留；同一天各自新建的日记页会自动合并到同一个日记页下，不产生重复日记。
- **删除同步**：在 Yui 中移入废纸篓或清空废纸篓，也会同步到其他 Mac。
- **提交历史与回退**：在 **GitHub 同步** 页面底部展开 **提交历史与恢复**，可恢复到任意一次历史提交。恢复前 Yui 会先在本地创建一份热备份；如果回退到旧提交，下次同步会以新提交的方式推回仓库，同步到所有 Mac。

## 隐私与安全

- Token 仅保存在本机 `~/Library/Application Support/Yui/.github-sync-token`（权限 `0600`，仅当前系统用户可读），**不会**写入 `yui.db` 数据库、本地快照或 iCloud 同步包。
- 若系统开启了 macOS 网络代理（如 Surge、Clash 等），Yui 会自动沿用系统代理访问 GitHub API。
- 如果误连了公开仓库（Public），Yui 会在连接测试和状态栏给出黄色提醒。

## 常见问题

**测试连接提示 401 或 403？**
- `401`：Token 粘贴不完整、已失效或已被撤销，请重新生成并在 **配置** 中更新。
- `403`：Fine-grained PAT 缺少写入权限，请确认已勾选目标仓库，且 **Contents** 权限为 **Read and write**。

**为什么有部分大附件没有上传？**
- GitHub 单个文件有大小限制，Yui 会自动跳过超过 **50 MB** 的单个附件（常见于大视频或超大 PDF），其余笔记和正常大小的图片/PDF 仍会正常同步。

**Token 过期后怎么更换？**
- 在 GitHub 重新生成 Token 后，打开 **设置 → 数据与备份 → GitHub 同步 → 配置**，粘贴新 Token 并保存即可（修改其他配置时留空 Token 栏会继续沿用已保存的 Token）。

**可以和 iCloud 云盘同步同时开启吗？**
- 可以，两者数据存储完全独立，互不干扰。不过日常跨 Mac 协作建议以其中一种为主，以免重复等待同步。

---

# Sync with GitHub

[简体中文](#使用-github-双向同步) · English

Yui can sync your notes, images and PDFs, PDF highlights, reading logs, daily writing activity, and AI chats directly to your own GitHub repository, with automatic lossless two-way merging across multiple Macs.

Each sync also generates a clean, human-readable Markdown mirror (`journals/`, `pages/`, `tags/`) so you can browse your notes and commit diffs right on GitHub. Yui talks to the GitHub API directly — you don’t need local `git` installed or configured.

## 1. Create a private repository

1. Go to [github.com/new](https://github.com/new) and create a repository (for example, `yui-notes`).
2. Set visibility to **Private** so your personal notes aren’t public.
3. Both empty repositories and repositories with existing files (such as `README.md`) work out of the box. Yui never modifies or deletes your non-Yui files.

## 2. Create a Personal Access Token (PAT)

A **Fine-grained Personal Access Token** scoped to just your notes repository is recommended:

1. Open [GitHub Fine-grained personal access tokens](https://github.com/settings/personal-access-tokens/new).
2. **Token name**: anything memorable, e.g. `Yui Sync`.
3. **Expiration**: pick whatever interval you prefer (you can rotate it inside Yui later without losing any notes).
4. **Repository access**: choose **Only select repositories** and select only the repository you created above.
5. **Permissions → Repository permissions**:
   - Set **Contents** to **Read and write**.
   - **Metadata** switches to **Read-only** automatically. Leave all other permissions at **No access**.
6. Click **Generate token** and copy the `github_pat_...` value.

> Classic PATs with the `repo` scope also work, though Fine-grained PATs are safer because access is restricted to a single repository.

## 3. Connect and run your first sync

1. Open Yui and go to **Settings (`⌘,`) → Data & Backups → GitHub Sync**.
2. Enter your **Repository** (`owner/repo`, or paste the full GitHub URL).
3. Paste your **Personal Access Token**.
4. Optional: expand **Advanced (branch & subfolder)** if you want a custom branch or subfolder inside an existing repo (for example, `notes/yui`). Otherwise Yui defaults to `main` and the repo root.
5. Click **Test Connection**, then **Connect & Sync**.

Once the initial sync finishes, refresh your GitHub repository to see both the structured sync data and the readable Markdown files.

## 4. Set up a second or new Mac

1. Open Yui on the other Mac and go to **Settings → Data & Backups → GitHub Sync**.
2. Enter the **same repository** and a valid token, then click **Connect & Sync**.
3. If the local database is empty or still on default sample notes, Yui detects your existing notes in the repository and offers two choices:
   - **Restore from GitHub** (recommended): replaces the fresh sample notes cleanly with everything from GitHub and turns on auto-sync, without creating duplicate sample pages.
   - **Merge with Local**: performs a two-way merge if this Mac already has notes you want to keep.

## Repository layout

```text
<repo root or optional subfolder>/
├── .yui/
│   ├── manifest.json            # Sync metadata, counts, and purge tombstones
│   ├── nodes/<page-id>.json     # Per-page lossless graph data for field-level HLC merging
│   └── meta/
│       ├── assets.json          # Attachment metadata index
│       ├── pdf_highlights.json  # PDF text & area highlights
│       ├── pdf_reading.json     # PDF reading sessions & per-page dwell stats
│       ├── daily_activity.json  # Daily writing activity heatmap stats
│       └── agent_sessions/      # Per-session AI chat history
├── journals/                    # Readable daily notes mirror (YYYY-MM-DD.md)
├── pages/                       # Readable pages mirror
├── tags/                        # Readable supertag definitions mirror
└── assets/                      # Content-addressed (SHA-256) images & PDFs
```

- `.yui/` is the lossless source of truth used for two-way merging — avoid editing files inside `.yui/` by hand.
- `journals/`, `pages/`, and `tags/` are an automatically generated read-only mirror (with GFM checkboxes and working relative image links) for browsing and diffs on GitHub. Always edit notes inside Yui.
- Existing non-Yui files in the repository (such as `README.md` or `.gitignore`) are never touched.

## Sync behavior, conflicts, and commit restore

- **Incremental sync**: Yui compares local Git blob SHA-1 hashes against the remote tree, downloading and uploading only changed pages and new attachments. When nothing changed, no commit is created.
- **Auto-sync schedule**: Every 5m / Every 15m / Hourly / Manual, plus optional **Sync before quit**.
- **Granular toggles**: Independently toggle **Sync images & PDFs (≤ 50 MB)**, **Readable Markdown mirror**, and **Sync AI chats**.
- **Field-level conflict resolution**: Offline edits to different fields of the same block on two Macs both survive cleanly. Daily notes created independently on the same date merge automatically into one single daily page.
- **Trash & purge sync**: Soft deletes and emptied trash items propagate across devices.
- **Commit history & rollback**: Expand **Commit history & restore** inside GitHub Sync settings to restore any past commit. Yui always creates a local safety backup before restoring; rolling back to an older commit pushes a new forward commit on the next sync so other Macs follow.

## Privacy & security

- Your token is saved locally in `~/Library/Application Support/Yui/.github-sync-token` with `0600` (owner-only) permissions. It is **never** written into `yui.db`, local SQLite backups, or iCloud Drive snapshots.
- If macOS system proxy (Surge, Clash, etc.) is enabled, Yui automatically routes GitHub API requests through it.
- If the configured repository is public, Yui shows a warning badge during connection test and in the status header.

## FAQ

**Why did Test Connection return 401 or 403?**
- `401`: the token is invalid, truncated, or expired. Generate a new one and update it under **Configure**.
- `403`: the Fine-grained PAT is missing write permissions. Make sure your repository is selected and **Contents** is set to **Read and write**.

**Why were some large files skipped?**
- To stay safely below GitHub’s per-file limit, Yui skips individual attachments larger than **50 MB** (such as large videos or oversized PDFs) while syncing everything else normally.

**How do I rotate an expired token?**
- Create a new token on GitHub, open **Settings → Data & Backups → GitHub Sync → Configure**, paste the new token, and click **Save Connection**. Leaving the token field blank keeps the existing saved token unchanged.

**Can I use GitHub Sync alongside iCloud Drive Sync?**
- Yes, they are independent. For day-to-day multi-Mac editing, picking one primary sync method is usually simplest.
