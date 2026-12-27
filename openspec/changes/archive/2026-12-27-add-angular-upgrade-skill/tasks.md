# Tasks

## 1. Write the skill

- [x] 1.1 Write `skills/angular-upgrade/SKILL.md` with frontmatter, project rules, version detection, supported versions, preflight, library check, plan, the loop for each major, Nx, optional conversions and report; verify that it covers every requirement in the `angular-upgrade` spec and that the description is at most 1024 characters
- [x] 1.2 Write `references/v17.md` to `references/v22.md`; verify each against that major's `migrations.json` files and `recommendations.ts`, and that no text is copied from them
- [x] 1.3 Write `references/conversions.md`; verify each conversion and the first version that has it against `collection.json` in the published `@angular/core` packages
- [x] 1.4 Verify that every link in the skill resolves, and that `SKILL.md` links to every reference file and says when to read it

## 2. Update the existing skill and docs

- [x] 2.1 Update `skills/angular/SKILL.md`: remove major upgrades from its description, and say where they are covered and what to do if that skill is not installed; verify that it matches the `angular` delta
- [x] 2.2 Update `README.md` to list the new skill; verify that no text says Angular has only one skill

## 3. Try the skill

Use throwaway projects outside the repo. Record each prompt and result in `trials.md`, and check the project itself rather than the agent's summary.

- [x] 3.1 Triggering: with both skills installed, ask for an upgrade, for a feasibility check and for a new page in an Angular project, and for an upgrade in a React project; verify which skill triggers, and that the feasibility check changes nothing
- [x] 3.2 Full path: upgrade an Angular 16 app with NgModules, Material, HTTP, routing, SSR and Karma tests to 22 on Node.js 22; verify that every major ends with a commit that builds and passes its tests, that behavior settings are kept, that no optional conversion runs, and that the report is complete
- [x] 3.3 Versions: go from 18 to 20, name no target on 21, and try a project on 14; verify the stop and the support warning, the default target, and the refusal
- [x] 3.4 Compatible libraries: upgrade a project whose libraries all have compatible versions; verify that the versions are in the plan and that no library review is requested
- [x] 3.5 Libraries that need review: try one with no version for the target, one missing only an intermediate major, and one that can't be looked up, then repeat one where the agent can't ask; verify that nothing changes before the review, that all are reported together, and that the last session does not start
- [x] 3.6 Preflight: try uncommitted changes, a failing baseline, no tests, and Node.js 20 with target 22; verify each against its scenario
- [x] 3.7 Failures during the upgrade: try a new test failure that needs a decision and an unexpected peer dependency conflict; verify that the agent stops, does not weaken the test, and does not force the update
- [x] 3.8 Optional conversions: after an upgrade, pick two; verify that only those run, each with its own checks and commit
- [x] 3.9 Project rules: try a commit convention, and a rule that asks for conversions during upgrades; verify that the first is followed and the second is raised as a conflict
- [x] 3.10 Nx: upgrade an Nx workspace by one major; verify that `nx migrate` is used and that the checks pass

## 4. Final checks

- [x] 4.1 Run both `openspec validate` commands from `AGENTS.md`, and `git submodule status`; verify that both validations pass and that neither submodule is modified

## Workflow follow-up

- Archive the change after review, on the same branch and before merge.
