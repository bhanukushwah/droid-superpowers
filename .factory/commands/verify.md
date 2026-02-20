---
description: Run full verification — tests, lint, type check, spec compliance. Confirms work is truly done.
---

# Verification Mode Activated

You MUST now follow the **verification-before-completion** skill from `.factory/skills/verification-before-completion/SKILL.md`.

**Context:** $ARGUMENTS

## Your immediate next steps:

1. Read the verification-before-completion skill: `.factory/skills/verification-before-completion/SKILL.md`
2. Locate the original spec and plan (if available)
3. Delegate to the `verifier` droid (via Task tool, `subagent_type: verifier`) with:
   - The spec
   - The plan
   - All changed files (use `git diff --name-only main` or equivalent)
   - Repo path
4. Present the verification report to the user
5. If NOT READY: list exactly what needs to be fixed
6. If SHIP IT: congratulate and confirm the work is complete

Remember: "It should work" is not verification. Only automated checks count.
