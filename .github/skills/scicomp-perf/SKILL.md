---
name: scicomp-perf
description: 数値計算コードの性能計測・プロファイル・回帰検知（ベンチ、ホットスポット、メモリ、IO）に使う。
---

# SciComp Performance Skill

## いつ使う
- ケースが重い、スケールしない、GPUが寝てる
- 最適化したいが効果の見積もりが無い
- 速度回帰（遅くなった）を止めたい

## 手順
1) ベースライン固定（入力・反復・スレッド・seed）
2) 測定指標を決める（wall time / step time / throughput / memory）
3) プロファイル（ホットスポット→原因分類）
4) 改善案の優先度付け（効果×リスク×コスト）
5) 回帰検知の提案（閾値、実行時間上限）

## 成果物
- `PERF_REPORT.md`（テンプレ: `./templates/perf-report.md`）

## テンプレ
- [perf-report.md](./templates/perf-report.md)
