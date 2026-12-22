# Over Limit (Antigravity / Cursor 共通ガイド)

Minecraft Java Edition 向け Fabric Mod（`data/`・`resourcepack/` 同梱）のリファクタリングおよび 26.4 対応プロジェクト。

## Obsidian 保管庫ルール
- グローバルスキル `obsidian-vault-ops`（`project` モード）に従う。
- 保管庫ルート: `docs/`
- 入口: `docs/00_Index.md`
- 仕様の正: `docs/10_Specs/`（`システム/`・`イベント/`・`図鑑/`）
- 意思決定ログ（ADR）: `docs/20_Decisions/`
- 調査・テスト・課題メモ: `docs/30_Notes/開発/`（特に `issues/`）
- アーカイブ: `docs/90_Archive/`（通常検索から除外）
- コード変更時は `related_code` に該当する `docs/10_Specs/` の更新要否を確認し、仕様と一致している場合は `verified` 日付を更新する。
- 大きな設計変更・リファクタリング方針・26.4 移行判断は `docs/20_Decisions/` に ADR として記録する。

## スキル運用（Antigravity / Cursor 両対応）
- Antigravity 用スキル: `.agents/skills/`
- Cursor 用スキル: `.cursor/skills/`
- スキルを更新する場合は、必要に応じて両方の同期を意識すること。

## よく使うコマンド
- ビルド: `./gradlew build`
- 図鑑ルート再生成: `python3 scripts/gen_enchant_guide.py`（入力: `docs/enchant_guide.json`）
- 保管庫ヘルスチェック: `python3 ~/.gemini/config/skills/obsidian-vault-ops/scripts/vault_health_check.py docs --mode project`
