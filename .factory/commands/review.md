---
description: Trigger a code review on recent changes — two-stage review for correctness and quality.
---

# Code Review Mode Activated

**Context:** $ARGUMENTS

## Your immediate next steps:

1. Identify what needs reviewing:
   - If arguments specify files/commits, review those
   - Otherwise, review all uncommitted changes and recent commits on the current branch
2. Locate the relevant spec in `.factory/docs/specs/` (if available)
3. Delegate to the `code-reviewer` droid (via Task tool, `subagent_type: code-reviewer`) with:
   - The spec (if available)
   - Changed files list
   - Repo path
4. Present the review results:
   - Stage 1 (Correctness): Any blocking issues?
   - Stage 2 (Quality): Advisory suggestions
5. If blocked: list the exact issues that must be fixed
6. If passed: confirm the code is ready

Remember: Correctness issues block. Quality issues are advisory.
