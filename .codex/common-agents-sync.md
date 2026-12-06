# 共通指示の同期

`.codex/common-agents.md` は端末間で共有する指示です。正本は portfolio の同じパスで管理し、各リポジトリのコピーも同じ内容に更新します。各リポジトリの設計規約は単独でも利用できるよう残します。

## 共通指示を変更したとき

1. portfolio の `.codex/common-agents.md` を更新する。
2. `.codex/common-agents.md` を持つ各リポジトリのコピーへ同じ変更を反映する。各リポジトリの `AGENTS.md` にある固有の指示は保持する。
3. 下記の環境別スクリプトを実行し、ユーザー共通の `~/.codex/AGENTS.md` に反映する。スクリプトはこのユーザー共通ファイルだけを同期し、前回同期後の個人変更を検出した場合は上書きせず停止する。

リポジトリを取得後、使用する環境のコマンドを実行します。

**Windows (PowerShell)**

```powershell
.\.codex\install-common-agents.ps1
```

**Ubuntu (Bash)**

```bash
bash ./.codex/install-common-agents.sh
```

共通指示を Windows では `%USERPROFILE%\.codex\AGENTS.md`、Ubuntu では `~/.codex/AGENTS.md` に配置します。更新後は `git pull` の後に同じコマンドを再実行します。前回同期した内容から変更のない場合のみ自動更新し、個人の変更がある場合は上書きせず停止します。その場合は共通指示との差分を手動で統合してください。同期状態は `AGENTS.md.common-sync` に記録します。
