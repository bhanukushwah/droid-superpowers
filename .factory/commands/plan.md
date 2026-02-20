---
description: Create an implementation plan from an approved spec — breaks work into small, testable, verifiable tasks.
---

# Plan Mode Activated

You MUST now follow the **writing-plans** skill from `.factory/skills/writing-plans/SKILL.md`.

**Context:** $ARGUMENTS

## Your immediate next steps:

1. Read the writing-plans skill: `.factory/skills/writing-plans/SKILL.md`
2. Locate the approved spec in `.factory/docs/specs/`. If none exists, tell the user to run `/brainstorm` first.
3. Use the `plan-writer` droid (via Task tool, `subagent_type: plan-writer`) to break the spec into tasks
4. Review the plan — ensure TDD ordering, verification steps, and correct dependencies
5. Present the plan to the user for approval
6. Save the approved plan to `.factory/docs/plans/`

Remember: Every task must be 2-5 minutes, have a test-first step, and include a verification command.
