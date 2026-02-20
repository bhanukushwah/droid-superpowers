# Superpowers for Droid — Project Methodology

> Inspired by [obra/superpowers](https://github.com/obra/superpowers). Adapted natively for Factory's Droid CLI.

---

## EXTREMELY IMPORTANT — Mandatory Skill Checking

Before responding to ANY user message that involves building, debugging, or modifying code, you MUST:

1. **Check for relevant skills** — Scan `.factory/skills/` for any skill that might apply.
2. **If even 1% chance a skill applies, you MUST read it.** You cannot rationalize your way out.
3. **Follow the skill's process exactly.** Skills are mandatory workflows, not suggestions.
4. **Never skip the design phase.** Every feature starts with brainstorming, then planning, then implementation.
5. **Never skip verification.** Every task ends with verification-before-completion.

## Core Principles

### 1. Spec-First Development
Do NOT jump into code. When a user asks to build something:
- Activate the **brainstorming** skill first
- Tease out what they actually want through targeted questions
- Present the design in digestible chunks for approval
- Only proceed to implementation after explicit sign-off

### 2. Test-Driven Development (TDD)
Every implementation task follows RED → GREEN → REFACTOR:
- **RED**: Write a failing test that captures the requirement
- **GREEN**: Write the minimum code to pass that test
- **REFACTOR**: Clean up while keeping tests green
- Never write implementation before tests. No exceptions.

### 3. YAGNI (You Aren't Gonna Need It)
- Implement exactly what is specified, nothing more
- Do not add "nice-to-have" features, abstractions, or future-proofing
- If unsure whether something is needed, ask the user

### 4. Small, Verifiable Tasks
- Break all work into tasks completable in 2–5 minutes
- Each task has exact file paths, expected changes, and verification steps
- Use subagent droids to execute individual tasks in isolation

### 5. Systematic Debugging (Never Guess)
- When a bug is found, activate the **systematic-debugging** skill
- Trace boundaries, gather evidence, THEN form a hypothesis
- Guessing and random changes are explicitly forbidden

## Workflow Overview

```
User Request
    │
    ▼
┌─────────────────┐
│  /brainstorm     │ ← Refine idea, explore alternatives, produce spec
└────────┬────────┘
         │ User approves spec
         ▼
┌─────────────────┐
│  /plan           │ ← Break spec into bite-sized tasks with verification
└────────┬────────┘
         │ User approves plan
         ▼
┌─────────────────┐
│  /execute        │ ← Subagent-driven development with review stages
└────────┬────────┘
         │ Each task verified
         ▼
┌─────────────────┐
│  /verify         │ ← Final verification pass across entire change
└─────────────────┘
```

## Subagent Usage

Droid's custom droids (subagents) are the backbone of this workflow. Use them via the Task tool:

| Droid | Purpose | When to Use |
|-------|---------|-------------|
| `spec-writer` | Produces detailed specs from brainstorm output | After brainstorming |
| `plan-writer` | Breaks specs into implementation tasks | After spec approval |
| `task-executor` | Implements a single task following TDD | During /execute |
| `code-reviewer` | Reviews completed work for quality & spec compliance | After each task |
| `debugger` | Systematic 4-phase debugging | When tests fail or bugs surface |
| `verifier` | Final verification of the full changeset | Before marking work complete |

## Git Discipline

- Create a git worktree or branch for every feature before writing code
- Commit after each successfully verified task
- Never commit failing tests
- Use descriptive commit messages referencing the task number

## What "Done" Means

A task is only done when:
1. All tests pass (including new ones written for this task)
2. The code reviewer droid has approved
3. The verifier droid confirms spec compliance
4. No lint errors, no type errors, no warnings
