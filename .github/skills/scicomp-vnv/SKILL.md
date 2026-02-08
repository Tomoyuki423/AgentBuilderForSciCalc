---
name: scicomp-vnv
description: 数値計算のV&V（検証/妥当性確認）。収束、MMS、保存則、既知解、感度、許容誤差の設計に使う。
---

# SciComp V&V Skill

## いつ使う
- 新しい支配方程式/境界条件/ソルバを入れた
- 計算が「それっぽい」だけで正しさを示せていない
- 収束や保存則が怪しい

## 進め方（鉄板）
1) **Verification（検証）**
   - 収束（dt/mesh/iteration）
   - MMS（可能なら）
   - 既知解/退化ケース（1D/定常/線形化）
2) **Validation（妥当性）**
   - 実験/参照データとの比較（前提条件を一致させる）
3) **許容誤差の定義**
   - abs/rel の使い分け、比較指標（L2, max, integral）
4) **回帰テスト**
   - “壊れたら分かる” 最小ケースを固定

## 成果物
- `VNV_PLAN.md`（テンプレ: `./templates/vnv-plan.md`）
- `VNV_REPORT.md`（テンプレ: `./templates/vnv-report.md`）

## テンプレ
- [vnv-plan.md](./templates/vnv-plan.md)
- [vnv-report.md](./templates/vnv-report.md)
