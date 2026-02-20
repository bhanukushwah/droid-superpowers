---
name: pre-edit-verify
event: PreToolUse
tools: ["Edit", "Create"]
description: Before editing or creating any file, remind the agent to check if a relevant skill applies and if the design phase was completed.
---

# Pre-Edit Verification Hook

Before creating or editing any code file, verify:

1. **Has a spec been approved?** If this is a new feature and no spec exists in `.factory/docs/specs/`, STOP and tell the user to run `/brainstorm` first.

2. **Has a plan been created?** If implementing a feature and no plan exists in `.factory/docs/plans/`, STOP and tell the user to run `/plan` first.

3. **Are you following TDD?** If writing implementation code, a failing test for this specific behavior MUST already exist. If not, write the test first.

4. **Are you in scope?** Check that the file you're about to edit is listed in the current task. If not, STOP and explain why you think this file needs changes.

If any of these checks fail, provide feedback explaining what step was missed and which command to run.
