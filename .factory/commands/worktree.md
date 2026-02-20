---
description: Create an isolated git worktree or branch for a new feature with verified clean baseline.
---

# Worktree Setup Activated

**Feature name:** $ARGUMENTS

## Your immediate next steps:

1. Read the using-git-worktrees skill: `.factory/skills/using-git-worktrees/SKILL.md`
2. Determine the approach:
   - If feature name is provided, use it for the branch name
   - If not, ask the user for a descriptive feature name
3. Check if git is clean (`git status`)
4. Create the workspace:
   - For larger features: `git worktree add ../[feature-name] -b feature/[feature-name]`
   - For smaller features: `git checkout -b feature/[feature-name]`
5. Install dependencies if needed
6. Run the full test suite to verify clean baseline
7. Report: "Workspace ready. All [N] tests passing. Ready to implement."

If tests fail on the clean baseline, fix them BEFORE starting any feature work.
