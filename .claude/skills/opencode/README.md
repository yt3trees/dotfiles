# OpenCode 委任Skill (Windows 11・共有ワークスペース版)

Claude Code、Codex、AntigravityからOpenCodeを通常のコーディングサブエージェントのように利用するSkill。インストーラー不要。

## 更新方法

既存のopencode Skillフォルダ内にZIPを展開し、同名ファイルを上書きする。モデルを変更済みならworker.jsonは上書きしなくてもよい。Skillの再読み込みまたは新規セッションで反映する。

- Codex / Antigravity: 既存の .agents/skills/opencode/ 等
- Claude Code: 既存の .claude/skills/opencode/ 等

## 動作

- /opencode または Codexの $opencode を明示したタスク内だけ使用。以降の再委任は同じ明示依頼の範囲内で可能。
- グローバルロックなし。複数の親エージェント (Claude Code、Codex、Antigravity、および各ツールの複数セッション) から同時に起動可能。
- 1つの親エージェントあたり最大5並列まで (バッチ時の `-MaxParallel` 上限も5)。別々の親エージェント同士は互いにブロックしない。
- 個別起動と随時指示に対応: 1ワーカーずつ独立したバックグラウンドコマンドとして起動することで、全5件の完了を待たずに終わったワーカーから順次結果を受け取り、必要に応じて `-ResumeDir` で同一OpenCodeセッションへ追加指示を出せる。
- 現在の作業ディレクトリを直接読み書き。ステージ済み・未ステージ・未追跡のファイル、未コミット変更、Git未初期化でも可。既存の変更を消さない。
- クローン、worktree、コミット、パッチ適用は一切不要。別の作業コピーを生成しない。
- 別ファイルのタスクは並列、編集範囲が重なるタスクは順次実行。指定なしのタスクはワークスペース全体が対象。
- 実装タスクでは通常のビルド・テスト用シェルも利用できる。親エージェントと同じファイルの同時編集は避ける。
- 各ワーカーのOpenCodeプロファイルとセッションDB・ログだけ分離。プロジェクト内のopencode.jsonを生成・削除しない。
- OpenCodeの権限はOSサンドボックスではない。既存プロジェクト・管理者設定が読み込まれ、設定がマージされる。信頼できるプロジェクトに使用する。シェル経由の編集や外部アクセスを完全に制限できるものではない。失敗・中断したワーカーの途中変更も実ファイルに残る。親は既存変更を含む実ファイルをレビューする。
- 明示起動・予算管理・機密送信の確認・Git破壊操作の防止は維持。明示依頼内で不要な再確認はしない。

## 前提

Windows 11、PowerShell 7.2以上、OpenCode V2のopencode.exe (またはopencode-cli.exe)、専用の有限上限付きOpenRouter APIキー (環境変数 OPENROUTER_WORKER_API_KEY)。Gitは任意。キーは既存の設定を利用し、Windowsのユーザー・システム環境変数にもフォールバックする。

モデルと推論effortはworker.jsonで変更する。初期値 model: deepseek/deepseek-v4.1-flash-1214、effort: high (OpenRouterの `reasoning.effort` として送信)。自動代替モデルなし。

## 実行パラメーター

- 単一ワーカー起動 (推奨): `-Prompt` または `-PromptFile`、任意の `-TaskId`、`-Paths`、`-ReadOnly`、`-Acceptance` を指定して1件ずつ起動する。
- セッション継続 (追加指示): 完了結果の `taskDir` を `-ResumeDir` に渡すと、同じOpenCodeセッション (`--session`) に続けて指示を出せる。
- バッチ起動 (任意): `-TasksFile` に複数タスクのJSONを渡して実行。`-MaxParallel` は既定2、上限5。
- 親単位のスロット制御 (任意): `-ParentId <id>` を指定すると、その親ID内での同時実行数を最大5にスクリプト側で制限できる (他の親エージェントには影響しない)。
- ソフト予算 `-BudgetUsd` (既定$0.50) はこの実行のセッション単位コストで監視し、APIキー自体の残高上限 (`limit_remaining`) も15秒ごとに監視して維持する。
- `-TimeoutSeconds` 既定900秒、`-MaxSteps` 既定0 (OpenCode側の既定に従う)、`-Effort` は未指定時にworker.jsonの `effort` (既定 `high`) を使用 (`default` 指定で未送信)。

tasks.jsonの各要素はid、promptが必須、acceptanceとpathsは任意。pathsの省略または["*"]は広い編集範囲、[]は読み取り専用。親が既存変更を保護しながら必要に応じて範囲を指定する。実行例はSKILL.md参照。

## 出力

- stderr と runDir/progress.log: 実行進捗
- runDir/<taskId>/result.json: 各ワーカー完了直後に書き出される個別結果
- stdout と runDir/summary.json: 実行結果、セッション単位料金 (`sessionCostUsd` / `costSource`)、APIキー残高 (`keyRemainingUsd`)、トークン内訳、`sessionId`、`taskDir`、ワーカーログのパス
- tokenUsage: 非キャッシュ入力、出力、キャッシュ読込・書込、推論、入力合計、集計元とステータス。OpenCodeのセッションエクスポートを試み、非対応ならイベント集計。取得不可はnull。
- 料金はOpenCodeのセッション/イベント報告値をセッション単位で集計し、未報告時のみOpenRouterモデルカタログ単価から推計する。請求値との完全一致は保証しない。
- workspaceMode=direct。patch=null。共有作業ディレクトリの差分をワーカー別に自動帰属させない。各events.jsonlとワーカー報告・親のレビューで確認する。
- ログは %LOCALAPPDATA%/OpenCodeDelegation/runs/。ソースや会話が含まれる可能性があるので不要時は削除する。

## 確認

任意で `pwsh -NoProfile -File .\tests\Test-DryRun.ps1` を実行。Windows実機・有料APIの実行は未検証。OpenCode V2公式資料:
- https://opencode.ai/docs/config/
- https://opencode.ai/docs/permissions/
- https://opencode.ai/docs/cli/commands/
