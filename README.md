# Homebrew Tap

## AgentShop

AgentShop 聚合 Trae CN、WorkBuddy（CodeBuddy CN）、Qoder CN 的免费额度，只读查询，并可启动三个桌面客户端。

```sh
brew tap llmons/tap
brew trust llmons/tap
brew install --cask agentshop
```

Homebrew 7 起安装第三方 tap 的 cask 前需要先 `brew trust`。

升级：

```sh
brew upgrade --cask agentshop
```

卸载：

```sh
brew uninstall --cask agentshop
# 可选：连同本地快照与日志一起清理
brew uninstall --zap --cask agentshop
```

说明：

- 应用使用 ad-hoc 签名，未做 Apple 公证。通过本 tap 安装时 cask 会自动移除 quarantine，正常打开；若手动从发布页下载 zip，首次打开可能被 Gatekeeper 拦截，可执行：
  ```sh
  xattr -dr com.apple.quarantine /Applications/AgentShop.app
  ```
- `--zap` 不会删除钥匙串中的 Qoder PAT；如需彻底清理：
  ```sh
  security delete-generic-password -s "AgentShop:qoder-pat" -a qoder
  ```
