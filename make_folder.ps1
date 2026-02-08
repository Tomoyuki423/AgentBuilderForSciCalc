# ===== Sci/HPC Copilot Agent Kit scaffold (folders + empty files) =====
# Run this at your repo root.

$dirs = @(
  ".vscode",
  ".github/agents",
  ".github/prompts",
  ".github/skills/scicomp-repro/templates",
  ".github/skills/scicomp-vnv/templates",
  ".github/skills/scicomp-perf/templates"
)

$files = @(
  "AGENTS.md",
  ".vscode/settings.json",

  ".github/agents/agent-builder.agent.md",
  ".github/agents/scicomp.planner.agent.md",
  ".github/agents/scicomp.implementer.agent.md",
  ".github/agents/scicomp.verifier.agent.md",
  ".github/agents/scicomp.runner.agent.md",
  ".github/agents/scicomp.profiler.agent.md",
  ".github/agents/review.claude.agent.md",
  ".github/agents/review.gemini.agent.md",
  ".github/agents/review.codex.agent.md",
  ".github/agents/review.compare.agent.md",

  ".github/prompts/scicomp.new-agent.prompt.md",
  ".github/prompts/scicomp.plan.prompt.md",
  ".github/prompts/scicomp.implement.prompt.md",
  ".github/prompts/scicomp.vnv.prompt.md",
  ".github/prompts/scicomp.run.prompt.md",
  ".github/prompts/scicomp.profile.prompt.md",
  ".github/prompts/scicomp.review.prompt.md",

  ".github/skills/scicomp-repro/SKILL.md",
  ".github/skills/scicomp-repro/templates/repro-manifest.md",

  ".github/skills/scicomp-vnv/SKILL.md",
  ".github/skills/scicomp-vnv/templates/vnv-plan.md",
  ".github/skills/scicomp-vnv/templates/vnv-report.md",

  ".github/skills/scicomp-perf/SKILL.md",
  ".github/skills/scicomp-perf/templates/perf-report.md"
)

# Create directories
foreach ($d in $dirs) {
  New-Item -ItemType Directory -Path $d -Force | Out-Null
}

# Create empty files if not exist (do not overwrite existing)
foreach ($f in $files) {
  if (-not (Test-Path $f)) {
    New-Item -ItemType File -Path $f -Force | Out-Null
  }
}

Write-Host "Done. Created folders and placeholder files." -ForegroundColor Green
