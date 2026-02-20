---
name: post-bash-check
event: PostToolUse
tools: ["Bash"]
description: After running bash commands, check for test failures and route to systematic debugging if needed.
---

# Post-Bash Check Hook

After any Bash command completes, check the output:

1. **Test failures detected?** If the output contains test failure indicators (e.g., "FAIL", "Error", "✗", non-zero exit code from test runners), do NOT attempt a quick fix. Instead:
   - Note which tests failed
   - Activate the `systematic-debugging` skill
   - Use the `debugger` droid to investigate

2. **Lint errors detected?** If the output contains lint errors:
   - Fix them directly (these are usually straightforward)
   - Re-run the lint command to confirm

3. **Build errors detected?** If a build/compile step fails:
   - Read the error message carefully
   - Fix the specific error (usually a type error or missing import)
   - Re-run the build to confirm

Never ignore command output. Every failure is signal.
