# ⚡ Droid Superpowers

**A complete software development methodology for Factory's Droid CLI, inspired by [obra/superpowers](https://github.com/obra/superpowers).**

This is a native Droid implementation that maps Superpowers' proven methodology to Droid's own feature set: custom droids (subagents), skills, slash commands, and hooks.

---

## What's Inside

### Custom Droids (Subagents) — `.factory/droids/`

| Droid | Role |
|-------|------|
| `spec-writer` | Read-only. Produces detailed specs from brainstorm output. |
| `plan-writer` | Read-only. Breaks specs into 2–5 min implementation tasks with TDD ordering. |
| `task-executor` | Implements a single task. Follows RED → GREEN → REFACTOR strictly. |
| `code-reviewer` | Read-only. Two-stage review: correctness (blocks), then quality (advisory). |
| `debugger` | 4-phase systematic debugging. Never guesses. Traces boundaries → root cause → fix → harden. |
| `verifier` | Read-only. Final gate. Tests, lint, types, spec compliance, regressions, git hygiene. |

### Skills — `.factory/skills/`

| Skill | Purpose |
|-------|---------|
| `brainstorming` | Forces design-first thinking. Refines ideas before code. |
| `writing-plans` | Decomposes specs into sequenced, verifiable tasks. |
| `subagent-driven-development` | Orchestrates task execution with two-stage review loops. |
| `systematic-debugging` | 4-phase methodology: reproduce → trace → root cause → fix & harden. |
| `verification-before-completion` | Mandatory verification gate. No "it should work." |
| `using-git-worktrees` | Isolated workspaces with verified clean baselines. |
| `tdd-workflow` | Background skill enforcing RED → GREEN → REFACTOR. |

### Slash Commands — `.factory/commands/`

| Command | What It Does |
|---------|-------------|
| `/brainstorm [idea]` | Start the design process |
| `/plan` | Create implementation plan from approved spec |
| `/execute` | Run subagent-driven development |
| `/debug [description]` | Activate systematic debugging |
| `/verify` | Full verification pass |
| `/review` | Two-stage code review |
| `/worktree [name]` | Set up isolated git workspace |

### Hooks — `.factory/hooks/`

| Hook | Event | Purpose |
|------|-------|---------|
| `pre-edit-verify` | PreToolUse (Edit/Create) | Blocks edits if design phase was skipped |
| `post-edit-lint` | PostToolUse (Edit/Create) | Auto-formats files after edits |
| `post-bash-check` | PostToolUse (Bash) | Routes test failures to systematic debugging |

---

## Installation

### Quick Install

```bash
git clone https://github.com/YOUR_USERNAME/droid-superpowers.git
cd droid-superpowers
bash install.sh
```

The installer will ask whether to install personally (`~/.factory`) or per-project (`./.factory`).

### Manual Install

Copy the directories into your `.factory` folder:

```bash
cp -r .factory/droids/ ~/.factory/droids/
cp -r .factory/skills/ ~/.factory/skills/
cp -r .factory/commands/ ~/.factory/commands/
cp -r .factory/hooks/ ~/.factory/hooks/
cp AGENTS.md ~/AGENTS.md
```

### Enable Custom Droids

In Droid CLI, run `/settings` → Experimental → Enable Custom Droids.

Or add to `~/.factory/settings.json`:

```json
{
  "enableCustomDroids": true
}
```

---

## The Workflow

```
1. /brainstorm  →  Refine idea → Approved spec
2. /plan        →  Break into tasks → Approved plan
3. /worktree    →  Isolated workspace with clean baseline
4. /execute     →  Subagent-driven development with review
5. /verify      →  Final verification gate
```

Each step uses specialized droids. You can also invoke droids directly:

- "Use the debugger droid on this test failure"
- "Have the code-reviewer check my last 3 commits"
- "Ask the spec-writer to formalize this feature idea"

---

## How It Maps to obra/superpowers

| Superpowers Concept | Droid Native Feature |
|---------------------|---------------------|
| Skills (SKILL.md) | `.factory/skills/` with SKILL.md (native support) |
| Subagent-driven dev | Custom droids via Task tool |
| Bootstrap prompt | AGENTS.md + skill auto-discovery |
| Slash commands | `.factory/commands/` (native support) |
| Enforcement hooks | `.factory/hooks/` PreToolUse/PostToolUse |
| Session start injection | AGENTS.md loaded automatically |

---

## Customization

### Adding Project-Specific Skills

Create `.factory/skills/your-skill/SKILL.md` with:

```yaml
---
name: your-skill
description: What this skill does
---

# Your Skill Name

## When This Skill Activates
...

## Process
...
```

### Adding Project-Specific Droids

Create `.factory/droids/your-droid.md` with:

```yaml
---
name: your-droid
description: What this droid does
model: inherit
tools: ["Read", "Grep", "Glob", "LS"]
---

You are the **Your Droid** subagent...
```

### Modifying Hooks

Edit the hooks in `.factory/hooks/` or use the `/hooks` command in Droid to manage them interactively.

---

## Credits

- **[obra/superpowers](https://github.com/obra/superpowers)** — The original methodology and skills framework
- **[Factory Droid CLI](https://factory.ai)** — The agent platform this is built for
- **[droid-factory](https://github.com/iannuttall/droid-factory)** — Inspiration for the installer pattern
