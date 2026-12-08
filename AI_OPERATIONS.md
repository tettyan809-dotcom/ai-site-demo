# AI_OPERATIONS.md — AI によるサイト運用の共通ルール

Claude Code・Codex・ChatGPT のどれが作業しても、このファイルに従う。各 AI 用の入口は `CLAUDE.md`（Claude Code）と `AGENTS.md`（Codex）で、中身はここに集める。

## 各 AI の担当（2026-12-08 時点）
- ChatGPT：GitHub 連携（ChatGPT Codex Connector、ai-site-demo のみ）で読み取り・調査・設計・確認。通常チャットからは書き込めない。
- Claude Code：実装・検査・コミット・公開・公開後の確認。
- Codex：同じ連携で書き込みできる可能性がある（未確認）。使うときもこのファイルに従う。

## 対象
- 静的サイト（HTML / CSS / JavaScript）のみ。正本は GitHub の `main`。
- 公開：GitHub Pages（main の直下）。URL：https://tettyan809-dotcom.github.io/ai-site-demo/

## 作業の流れ（1回に1件）
1. `STOP.json` を確認する。`"stop": true` なら何もしない。
2. 対象・理由を決め、変更は最小限にする（対象ファイル以外を触らない）。
3. `scripts/check.sh` を実行する（公開前の検査）。失敗したら公開しない。
4. コミット → push。公開処理（Actions の pages-build-deployment）が `completed / success` になるのを確認する。
5. `scripts/check.sh --live` で、公開URLが HTTP 200 で、変更が反映されていることを確認する。
6. 下の「作業記録」に1行足す（日付・AI・対象・コミット・結果）。

## 自動で公開してよいもの / レビューが必要なもの
- 自動でよい：本人が事前に許可した範囲の、見た目の軽い修正。
- 必ずレビュー：教材・医療情報、認証、課金、個人データ、権限、公開設定の変更。

## してはいけないこと
- force push、履歴の書き換え、権限を広げること、課金を発生させること。
- 秘密情報・学習履歴・患者情報・著作物（問題集など）をこのリポジトリに置くこと。公開リポジトリは誰でも読める。noindex はアクセス制限ではない。
- テストが通らない・不明点があるのに公開すること。確認していない工程を「成功」と書くこと。

## 止め方
- `STOP.json` を `{"stop": true, "reason": "…"}` にして push する。どの AI も作業前にこれを見る。
- 定期実行を入れた場合は、その設定も無効にする（今は手動起動のみ）。

## 元に戻す（ロールバック）
1. 問題のコミットを特定する：`git log --oneline`
2. 打ち消すコミットを作る：`git revert <コミット>`（force push は使わない）
3. push → 公開処理の成功と `scripts/check.sh --live` を確認する。

## AI 間の引き継ぎ
- 作業の途中で終わるときは、下の作業記録に「途中・残り・再開位置」を書いてコミットする。
- 次の AI は、このファイルと作業記録の最後の数行だけを読んで再開する。

## 作業記録
| 日付 | AI | 内容 | コミット | 結果 |
|---|---|---|---|---|
| 2026-12-08 | Claude Code | 最初の確認ページ（CA-20261208-CC-01）を作成・公開 | fbefdd0 | 公開処理 success（run 47996989783）、公開URL HTTP 200・確認ID表示を確認 |
| 2026-12-08 | Claude Code | 運用ルール・検査スクリプト・停止スイッチを追加 | 9317360 | 公開処理 success（run 47997163259）。検査スクリプトが自分自身を秘密情報と誤検出 |
| 2026-12-08 | Claude Code | 検査スクリプトの誤検出を修正（自分自身を検査対象から外す） | ded5b0b | 公開処理 success（run 47997293434）、check.sh --live 合格 |
| 2026-12-08 | ChatGPT | GitHub 連携（ChatGPT Codex Connector、範囲は ai-site-demo のみ）で index.html と本書を読み取り | なし（読み取りのみ） | 本人の報告で確認ID・要約の読み取りに成功。ChatGPT の通常チャットは読み取りのみで、書き込み・公開は Claude Code が担当 |
