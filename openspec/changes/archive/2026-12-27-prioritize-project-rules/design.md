# Design

## Context

See proposal.md for the motivation. Skills are installed one at a time into other projects, so a skill cannot rely on this repo's `AGENTS.md` or on a file shared between skills.

## Goals / Non-Goals

**Goals:**
- The rule works in Claude Code and Codex.
- It costs little when a project has no rules.

**Non-Goals:**
- Enforcing the rule in CI. `openspec validate` does not read skills.

## Decisions

### The rule is written in each `SKILL.md`

A shared file outside the skill's folder would be missing after installation. The wording is short enough to repeat, and `skill-format` keeps it consistent.

### It is the first step

In `skills/angular/SKILL.md`, "Check the project's own rules" becomes step 1, before version detection. The later steps are renumbered. Conflicts can only be identified once the relevant guidance has been read, so the agent finds the rules first, then compares them before it writes code.

### Look on disk

| Look for | Where |
|---|---|
| Project skills | `.claude/skills/*/SKILL.md`, `.agents/skills/*/SKILL.md` |
| Instructions | `CLAUDE.md`, `AGENTS.md` |

The agent checks each folder from the one being changed up to the project's root. It reads the descriptions of the skills it finds, then opens only the relevant ones. Relying on the loaded skill list is simpler, but a skill with the same name installed elsewhere can hide the project's version.

### Ask, with the project's rule as the default

Following the project silently would be faster, but would hide the differences. Asking was chosen by the user. To limit interruptions, the agent asks only about conflicts that affect the task, groups them, and does not repeat a settled question.

### API availability is not a preference

A project rule cannot make an API exist in the installed version, so that check still applies.

## Risks / Trade-offs

- [Conflicting projects get a question in each new session] → The user can settle it permanently by stating the decision in the project's rules, for example "eager routes are intentional; don't ask".
- [The agent treats old code patterns as rules] → `SKILL.md` says that code alone is not a rule.
- [The agent mistakes its own installed copy for a project skill] → `SKILL.md` excludes it explicitly, and a trial covers it.
- [Reading project rules uses context] → Only relevant skills are opened in full.
