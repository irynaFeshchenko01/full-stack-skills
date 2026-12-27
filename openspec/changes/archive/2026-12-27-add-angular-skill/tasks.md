# Tasks

## 1. Link the official skills

- [x] 1.1 Add `angular/skills` as submodules at `skills/angular/.upstream/v21` and `skills/angular/.upstream/v22`, at the commits in design.md; verify with `git submodule status`, and check that `git ls-files -s skills/angular/.upstream` lists only two links and no files
- [x] 1.2 Add setup and update instructions for the submodules to `README.md`, including worktrees and the zip limitation; verify the setup commands in a fresh clone and the update commands in a throwaway clone
- [x] 1.3 Add the third-party rule to `AGENTS.md`; verify that it matches the `skill-format` spec

## 2. Write the skill

- [x] 2.1 Write `skills/angular/SKILL.md` with frontmatter, version detection, links to the official skills, the lazy-loading and `@defer` rules, precedence, and what to do when the guidance is missing; verify that it covers every requirement in the `angular` spec, that its links resolve, and that the description is at most 1024 characters
- [x] 2.2 Update `README.md` to say that Angular is no longer a placeholder; verify that no text still calls all four skills empty

## 3. Try the skill

Use throwaway projects outside the repo. Record each prompt and result for the review.

- [x] 3.1 Triggering: try a page in an Angular project, a new Angular app, a page in a React project and an AngularJS controller; verify that only the first two trigger the skill
- [x] 3.2 Version detection and support: try projects on Angular 22, 21 and 20, one with only a lockfile, and a new app; verify which version is detected and which guidance is read. For Angular 23 and for an installed version that differs from the range, use a stubbed `@angular/core/package.json`
- [x] 3.3 API availability: ask for an error boundary on Angular 22.0 and a form on Angular 20; verify that no unavailable API is used and that both projects build
- [x] 3.4 Lazy routes on Angular 21 and 22: ask for a home page and an admin area with two child pages, then for one explicitly eager route; verify the route definitions and the lazy chunks in the `ng build` output
- [x] 3.5 Other routing cases: try a route beside existing eager ones, an Angular 13 project, a router unit test, and a component that is also imported statically; verify each against its scenario
- [x] 3.6 Deferred content: ask for a page with a hero image and a large chart far down; verify that only the chart is deferred
- [x] 3.7 Missing guidance: ask for a new page on Angular 22 with the submodules not fetched; verify that the agent gives the fetch command and still makes the route lazy
- [x] 3.8 Verify that Claude Code and Codex list `angular` but not `angular-developer` or `angular-new-app`

## 4. Final checks

- [x] 4.1 Run both `openspec validate` commands from `AGENTS.md`, and `git submodule status`; verify that both validations pass and that neither submodule is modified

## Workflow follow-up

- Archive the change after review, on the same branch and before merge.
