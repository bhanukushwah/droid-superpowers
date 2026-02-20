---
description: Activate systematic 4-phase debugging — trace boundaries, gather evidence, find root cause, fix and harden.
---

# Debug Mode Activated

You MUST now follow the **systematic-debugging** skill from `.factory/skills/systematic-debugging/SKILL.md`.

**Bug description:** $ARGUMENTS

## Your immediate next steps:

1. Read the systematic-debugging skill: `.factory/skills/systematic-debugging/SKILL.md`
2. Gather initial information:
   - What is the expected behavior?
   - What is the actual behavior?
   - Are there error messages or stack traces?
   - Steps to reproduce?
3. Delegate to the `debugger` droid (via Task tool, `subagent_type: debugger`) with all evidence
4. Review the debug report
5. If the fix is applied, verify with `verifier` droid
6. Report findings and fix to user

Remember: NEVER guess. Follow the 4 phases. Evidence first, hypothesis second.
