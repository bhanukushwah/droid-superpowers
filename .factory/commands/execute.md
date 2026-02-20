---
description: Execute an approved implementation plan using subagent-driven development with two-stage review.
---

# Execute Mode Activated

You MUST now follow the **subagent-driven-development** skill from `.factory/skills/subagent-driven-development/SKILL.md`.

**Context:** $ARGUMENTS

## Your immediate next steps:

1. Read the subagent-driven-development skill: `.factory/skills/subagent-driven-development/SKILL.md`
2. Locate the approved plan in `.factory/docs/plans/`. If none exists, tell the user to run `/plan` first.
3. Set up an isolated workspace (see `using-git-worktrees` skill)
4. For each task in the plan:
   a. Delegate to `task-executor` droid (via Task tool)
   b. If it fails, delegate to `debugger` droid
   c. After success, delegate to `code-reviewer` droid
   d. Commit after review passes
   e. Report progress to user
5. After all tasks, run final verification with `verifier` droid
6. Report final status

Remember: Two-stage review after every task. Never skip verification.
