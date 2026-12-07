# 完了報告: MoonBit 1.0 (moonc v1.0.0-rc) 対応

## 実装内容
- `moon.mod.json` を `moon.mod` に移行 (`moon fmt` による自動移行)
- 依存更新: `ryota0624/oauth2` 0.1.2 → 0.2.3、`mizchi/x` 0.1.3 → 0.8.1、standalone `moonbitlang/async` 0.16.6 を削除
- `cmd/main/moon.pkg`: `moonbitlang/async` → `moonbitlang/core/async`、`is-main` → `pkgtype(kind: "executable")`
- `lib/moon.pkg`: `moonbitlang/core/test` を `for "test"` import に移動 (unused_package 警告解消)
- `AdcError`: `derive(Show)` (deprecated) → `derive(Debug, Eq)` + 手動 `pub impl Show`
- `cmd/main/main.mbt`: `err.to_string()` → `\{err}` 補間、`StringView::to_string` → `to_owned`
- blackbox test の implicit import 144 箇所を `@lib.` 修飾に変更
- `moon fmt` による機械的変更: struct literal の ambiguous `{}` に trailing comma、`Int` → `Int32` 表記
- `.github/workflows/release.yml`: `moon-release` を 0.3 → 0.4 系 (modern manifest 対応) に更新
- `AGENTS.md`, `docs/quickstart.md` の `moon.mod.json` 記述を `moon.mod` に更新

## 技術的な決定事項
- `AdcError` の `Show` は deprecated な derive をやめ、`Variant: message` 形式の手動実装にした。
  テスト・診断用には `Debug` (`debug_inspect`) を使う方針 (MoonBit 1.0 の Debug/Show 分離方針)。
  `assert_eq` 用に `Eq` も derive。
- cancellation は `catch` で捕捉できない仕様だが、既存コードの `catch` はすべて I/O / JSON パースエラー処理であり、
  cancellation に依存した cleanup は無いため変更不要と判断。
- `Int` → `Int32` は `moon fmt` の正規化で、型としては同一 (API 互換)。
- バージョン (0.2.0) は据え置き。release workflow (moon-release) に bump を委譲。

## 変更ファイル一覧
- 追加: `moon.mod`, `docs/steering/20261207_moonbit_1_0_migration.md`, `docs/completed/20261207_moonbit_1_0_migration.md`
- 削除: `moon.mod.json`
- 変更: `lib/moon.pkg`, `cmd/main/moon.pkg`, `cmd/main/main.mbt`, `lib/*.mbt`, `lib/*_test.mbt`,
  `pkg.generated.mbti`, `lib/pkg.generated.mbti`, `cmd/main/pkg.generated.mbti`,
  `.github/workflows/release.yml`, `AGENTS.md`, `docs/quickstart.md`

## テスト
- toolchain: moon 0.1.20261207 / moonc v1.0.0-rc2+ca74ebe6d
- `moon check --target native`: 0 errors, 0 warnings
- `moon check --target js`: 0 errors, 0 warnings
- `moon test --target native`: 110/110 passed
- `moon test --target js` (node v24): 110/110 passed
- `moon package --list`: check passed
- `moon info && moon fmt` 実行済み

## 今後の課題・改善点
- [ ] `AdcError` の `Show` 出力形式変更 (`InvalidJson("x")` → `InvalidJson: x`) は利用者側で文字列比較していれば影響あり
- [ ] CI に PR 時の `moon check` / `moon test` workflow が無い (release workflow のみ)
- [ ] `IO_DATA_CONVERSION_GUIDE.md` など一部ドキュメントは旧 `moonbitlang/async` の記述が残る

## 参考資料
- MoonBit async 0.22 cancellation migration notes: https://github.com/moonbitlang/async/releases/tag/v0.22.0
- moon-release v0.4.0: https://github.com/dijdzv/moon-release/releases/tag/v0.4.0
