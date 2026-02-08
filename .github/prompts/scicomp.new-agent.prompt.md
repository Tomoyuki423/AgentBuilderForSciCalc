---
name: scicomp.new-agent
description: "新しいエージェント/Prompt/Skill を生成（agent-builder）"
argument-hint: "作りたいエージェントの目的・入出力・制約を1段落で"
agent: agent-builder
---
作りたいエージェントを設計して、必要なファイルを .github 配下に生成してください。

必ず含める：
- 役割/入力/出力/受け入れ基準（AC）
- 必要最小限の tools
- model（必要ならフォールバック順）
- handoffs（最大4）
- 数値計算なら Repro/V&V/Performance の担保位置
