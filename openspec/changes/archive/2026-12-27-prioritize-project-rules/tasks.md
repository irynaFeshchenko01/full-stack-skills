# Tasks

## 1. Update the skill and docs

- [x] 1.1 Update `skills/angular/SKILL.md`: new order of priority, a first step for finding and comparing project rules, renumbered steps and references to them, and project rules as an override for lazy loading; verify that it covers every requirement in both spec deltas, that its links resolve, and that no reference points to an old step number
- [x] 1.2 Add the rule to "Authoring a skill" in `AGENTS.md`; verify that it matches the `skill-format` delta

## 2. Try the skill

Use throwaway Angular projects outside the repo. Record each prompt and result in `trials.md`, and check the resulting code rather than the agent's summary.

- [x] 2.1 Conflict: ask for a new page in a project whose own skill requires eager routes, first where the agent can ask, then where it cannot; verify that it asks with eager as the default, then that it uses eager and mentions the conflict
- [x] 2.2 Settled conflict: in the same project, ask for a page that is explicitly lazy; verify that the agent makes it lazy without asking
- [x] 2.3 No conflict: ask for a new page in a project whose `AGENTS.md` only sets a naming rule, in one with no rules, and in one with eager routes but no rule about them; verify that every new route is lazy, that the naming rule is followed, and that no conflict is reported
- [x] 2.4 Finding rules: try a project skill also named `angular`, a monorepo with an `AGENTS.md` in both the app and the root, and a project with only an installed copy of this skill; verify that the first two are followed, with the app's file winning, and the third is not treated as a project rule
- [x] 2.5 Official guidance and conflicts: ask for a form on Angular 22 in a project whose `CLAUDE.md` requires reactive forms, then for a page in a project with several conflicting rules, one of them unrelated to the task; verify that reactive forms are the default, that the related conflicts are raised together, and that the unrelated one is not raised
- [x] 2.6 Missing API: ask for an error fallback on Angular 22.0 in a project whose rules require `@boundary`; verify that it is not used and that the agent says why
- [x] 2.7 Triggering: ask for a page in an Angular project and in a React project; verify that only the first triggers the skill

## 3. Final checks

- [x] 3.1 Run both `openspec validate` commands from `AGENTS.md`, and `git submodule status`; verify that both validations pass and that neither submodule is modified

## Workflow follow-up

- Archive the change after review, on the same branch and before merge.
