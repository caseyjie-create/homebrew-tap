# AnchorIP Studio · Homebrew Tap

将本目录内的 `Casks/anchorip-studio.rb` 同步到公开仓库 `caseyjie-create/homebrew-tap` 后，macOS（Apple Silicon M1–M4 与 Intel）用户只需一行命令即可丝滑安装、自动移除隔离标记、双击零弹窗直接打开：

```bash
brew install --cask caseyjie-create/tap/anchorip-studio
```

升级到最新版：

```bash
brew upgrade --cask anchorip-studio
```

## 发版自动同步配置（一次性）

1. 在 GitHub 新建公开仓库：`caseyjie-create/homebrew-tap`（初始化默认分支 `main`）。
2. 将本目录下的 `Casks/anchorip-studio.rb` 推送到该仓库，或生成一枚仅对该仓库拥有 `Contents: Read and write` 权限的 Fine-grained PAT，写入主仓库 `anchorip-studio` 的 Secrets，命名为 `HOMEBREW_TAP_TOKEN`。
3. 以后每次推送 `v*` Tag，`.github/workflows/release.yml` 会自动根据该次构建的 Apple Silicon / Intel `.dmg.sha256` 重新生成并推送 `Casks/anchorip-studio.rb`。
