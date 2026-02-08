---
name: scicomp-repro
description: 数値計算の再現性（seed/環境/入力/出力/依存/浮動小数点/並列非決定性）を担保する手順。実験条件を固定したいときに使う。
---

# SciComp Reproducibility Skill

## いつ使う
- シミュレーション結果が環境で揺れる
- 乱数や並列で微妙に値が変わる
- 「この結果を論文/報告に使う」前の固定化

## 手順（最小）
1) **入力マニフェスト**を作る（入力ファイル、パラメータ、コミット、実行コマンド）
2) **seed固定**（乱数・シャッフル・初期化）
3) **浮動小数点注意**（並列reduction順序、fast-math、BLAS差）
4) **出力の同一性定義**（完全一致 or 許容誤差一致）
5) **再実行コマンド**を残す（テンプレ参照）

## 成果物
- `REPRO_MANIFEST.md`（テンプレ: `./templates/repro-manifest.md`）

## テンプレ
- [repro-manifest.md](./templates/repro-manifest.md)
