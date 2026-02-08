# AGENTS.md — SciTech Compute Agent Kit (VS Code Copilot)

## 目的
数値計算/科学技術計算プロジェクトで、
- 仕様→実装→V&V（検証/妥当性確認）→実行→性能評価→多モデルレビュー
をブレなく回す。

## モデル運用
利用モデル: Claude Opus 4.5 / Gemini 3 Pro / GPT-5.1-Codex
- 各エージェントは model を固定 or 優先順（フォールバック）で指定する。
- VS Code の custom agent は model に配列を指定でき、上から利用可能なモデルを試行する。 (fallback)

## 主要エージェント（使い分け）
- agent-builder: エージェント/Prompt/Skill の雛形を生成（あなたの “エージェントを作るエージェント” を VS Code 版で運用）
- scicomp.planner: 仕様整理と受け入れ基準（AC）、テスト方針、V&V計画を文章で作る（編集しない）
- scicomp.implementer: 実装とテスト追加。実行して緑化。再現性メタ情報を整える
- scicomp.verifier: V&V（収束/オーダー/保存則/単位/エッジケース）。必要ならテストを追加、コード改変は原則 implementer へ
- scicomp.runner: 実験/計算を実行して結果サマリと簡易サニティチェック
- scicomp.profiler: 性能計測・プロファイル・ボトルネック分解・高速化案
- scicomp.review: (review.compare) 3モデルでレビュー→差分と採用案を比較して結論

## Skills
- scicomp-repro: 再現性（seed/環境/入力/出力/バージョン/乱数/浮動小数点）
- scicomp-vnv: V&V（検証と妥当性確認、MMS、収束、保存則、許容誤差、回帰）
- scicomp-perf: 性能（測定、プロファイル、スケーリング、GPU/並列、回帰）

## 使い方（最短）
1) /scicomp.plan で計画（AC/テスト/V&V）を作る
2) /scicomp.implement で実装してテストを通す
3) /scicomp.vnv でV&Vチェック（収束/保存則/単位/境界）
4) /scicomp.review で3モデルレビュー→結論
5) /scicomp.profile で性能（必要なときだけ）
