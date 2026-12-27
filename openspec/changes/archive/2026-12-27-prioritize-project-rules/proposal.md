# Proposal

## Why

Skills from this repo run inside other projects, which may have their own skills and instructions. Today the `angular` skill ranks itself directly below the user's request and never looks for the project's rules, so it can override decisions the project has already made.

## What Changes

- Project rules become the main rules for every skill in this repo. The new order is the user's request, the project's rules, this repo's skill, then any third-party guidance it links to.
- Project rules are the project's own skills, `CLAUDE.md` and `AGENTS.md`. Patterns seen only in existing code are not rules.
- Before giving advice or writing code, the agent finds the project's rules and compares them with the skill.
- If they conflict, the agent asks the user and offers the project's rule as the default. If it cannot ask, it follows the project's rule and mentions the conflict.
- The skill still covers topics that the project's rules don't.
- The `angular` skill applies this, including to its lazy-loading rule, which only the user can override today.

Out of scope:
- Writing the React, .NET and Python skills. They must follow this convention once they are written.
- Changing the official Angular guidance in `.upstream/`.
- Changing or creating skills and instructions in the user's project.
- Inferring rules from existing code.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `skill-format`: every skill must give the project's rules priority, and say how to find, compare and resolve them.
- `angular`: applies the project's rules to Angular work, and lets them override lazy-loaded routes.

## Impact

- `skills/angular/SKILL.md` and `AGENTS.md` are updated.
- In projects with conflicting rules, the agent may ask a question before it starts. Projects without rules see no change.
- CI and the submodules do not change.
