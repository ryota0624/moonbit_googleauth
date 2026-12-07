# Steering: MoonBit 1.0 (moonc v1.0.0-rc) 対応

## 目的・背景
最新の MoonBit toolchain (moon 0.1.20261207 / moonc v1.0.0-rc2) では `moon.mod.json` が非対応になり、
standalone `moonbitlang/async` は `moonbitlang/core/async*` に統合された。
また `derive(Show)` の deprecated 化、`StringView::to_string` の deprecated 化、
test の implicit import 警告など core 1.0 系の変更により、現状のままでは `moon check` が通らない。
依存する `ryota0624/oauth2` も MoonBit 1.0 対応版 0.2.3 が公開された。

## ゴール
- 最新 moon で `moon check --target native` / `moon test --target native` がエラー・警告なしで通る
- JS target でも check/test が通る
- `moon package` が通り、mooncakes に publish 可能な状態になる (publish 自体はしない)
- release workflow が modern manifest 対応の `moon-release` v0.4 系を使う

## アプローチ
- `moon fmt` で `moon.mod.json` を `moon.mod` に移行し、`moon.pkg` の `is-main` を `pkgtype(kind: "executable")` に移行
- 依存更新: `ryota0624/oauth2@0.2.3`, `mizchi/x@0.8.1`、`moonbitlang/async` 依存を削除し `moonbitlang/core/async` を import
- `AdcError` は `derive(Debug, Eq)` + 手動 `impl Show` に変更 (表示用メッセージを維持)
- `err.to_string()` は文字列補間 `\{err}` に置換、`StringView::to_string` は `to_owned` へ (`moon fix`)
- test の implicit import を `@lib.` 修飾に変更、`moonbitlang/core/test` を `for "test"` import へ移動
- cancellation を `catch` に頼っている箇所がないことを確認 (既存 `catch` はエラー処理のみ)

## スコープ
- 含む: manifest 移行、依存更新、core 1.0 の機械的修正、CI(`release.yml`) の moon-release 更新、関連ドキュメント更新
- 含まない: mooncakes への publish、バージョン番号の bump (release workflow に委譲)、機能追加

## 影響範囲
- `moon.mod` (新規) / `moon.mod.json` (削除), `lib/moon.pkg`, `cmd/main/moon.pkg`
- `lib/*.mbt`, `lib/*_test.mbt`, `cmd/main/main.mbt`, `*.mbti`
- `.github/workflows/release.yml`, `AGENTS.md`, `docs/quickstart.md`
- 公開 API: `AdcError` の `Show` 出力形式が derive 形式から手動実装に変わる。新たに `Debug`/`Eq` を実装
