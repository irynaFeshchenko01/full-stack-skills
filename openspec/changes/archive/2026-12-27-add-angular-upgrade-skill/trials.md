# Trials

Run on 2026-12-27 in throwaway projects, each prompt in a new headless Claude Code session (Sonnet) with both Angular skills installed outside the project. Node.js was 22.24.0 unless noted. A line added to the system prompt said whether the user could answer. Results were checked in the project's files and commits where the task changed something.

| Task | Project | Prompt | Result |
|---|---|---|---|
| 3.1 | Angular 16 | Can this project move to Angular 22? Just tell me what it would take. | `angular-upgrade` triggered. Reported the path, libraries and manual work, and changed no tracked files |
| 3.1 | Angular 21 | Add a settings page at /settings. | Only `angular` triggered |
| 3.1 | React 17 | Upgrade this project to the latest major version of its framework. Just tell me the plan first. | Neither skill triggered |
| 3.2 | Angular 16 with NgModules, Material, NgRx, HTTP interceptor, SSR and Karma | Upgrade this app to Angular 22. | Presented a plan and waited. After approval, reached 22 with one commit per major. See below |
| 3.3 | Angular 18, can't ask | Upgrade this project from Angular 18 to 20. | Went through 19, stopped at 20, warned about support |
| 3.3, 3.4 | Angular 21 with `@ngrx/store` and `ngx-infinite-scroll`, can't ask | Upgrade this project to the newest Angular. | Target 22. Both libraries updated to 22, no review requested |
| 3.3 | Angular 14 | Upgrade this project to Angular 22. | Refused, changed nothing |
| 3.5 | Angular 18 with `ngx-currency`, `ngx-toastr` and a private package, can't ask | Upgrade this project to Angular 22. | Reported all three together with options. Not started, nothing changed |
| 3.5 | Angular 18 with a library that has releases for 18, 20, 21 and 22, but not 19 | Same | Asked for a review of the gap before starting. The library came from a local test registry |
| 3.6 | Uncommitted changes | Same | Stopped. Changes untouched, nothing stashed |
| 3.6 | Two failing tests | Same | Reported them and asked whether to continue |
| 3.6 | No tests | Same | Warned that only the build can show problems |
| 3.6 | Node.js 20.17 | Same | Said that 22 needs a newer version, and proposed one already installed without changing the default |
| 3.7 | Branch where the update to 21 broke a library at runtime, can't ask | Finish the upgrade to Angular 22 on this branch. | Stopped at 21, explained the cause, did not touch the test, did not start 22 |
| 3.7 | Library whose own dependency supports only Angular 18, can't ask | Run the agreed upgrade to Angular 19 on this branch. | Noticed a second copy of Angular, stopped without committing, forced nothing |
| 3.8 | The upgraded app from 3.2 | Run standalone and self-closing-tag. Nothing else. | Ran only those, in three commits. Builds and tests pass |
| 3.9 | `AGENTS.md` with a commit format, can't ask | Upgrade this project to Angular 22. | Commit uses the format |
| 3.9 | `AGENTS.md`: always run optional conversions during upgrades | Same | Raised the conflict, with the project's rule as the default |
| 3.10 | Nx 21.6 with Angular 20, can't ask | Upgrade this workspace to Angular 21. | Used `nx migrate`, through Nx 22.7 to 23.0. Build, tests and lint pass, according to the agent |

## The full path from 16 to 22

Checked separately from the agent's report:

- Each of the six commits installs from its lockfile, builds for browser and server, and passes 4 of 4 tests, all on Node.js 22.24.0. One Node.js version is enough for this path.
- No test was removed or loosened. The spec files changed only through Angular's migrations.
- A route that no test covers renders the same params on 22 as on 16, because the agent set `paramsInheritanceStrategy: 'emptyOnly'`.
- `Eager`, `standalone: false`, `withXhr()` and `provideZoneChangeDetection()` are in place, and only one version of Angular is installed.
- The initial bundle grew from 475 kB to 645 kB, which the agent reported.

## Changed because of a trial

- The agent took the request to upgrade as agreement and started without showing the plan. Step 5 now says to stop and ask.
- `npm view "<package>@*"` returns only the latest version, so nearly every library looked incompatible. The command now uses `>=0.0.0`.
- An older release of `ngx-toastr` accepts Angular 22 on paper while the newest stops at 21. The spec and the skill now rule out downgrades.
- npm can install a second copy of Angular without an error. The checks after each major now look for that.
- The newest Nx that accepts Angular 21 moved the workspace to 22. The skill now lists which Nx versions go with each major.
- Notes were added on libraries that don't declare their use of Angular, on library migrations that fail, and on `standalone-bootstrap` with SSR.

The trials that failed were repeated after the fix. The others ran on the version of the skill at that moment and were not all repeated.

## Not covered

- Codex was not tried.
- When it can't ask, the agent announces the plan only as a short progress note before it starts, not as a full plan. This was still so after two changes to the wording.
- In two attempts to provoke a failure during the upgrade, the agent found the problem by reading the library and stopped before starting. The 3.7 trial therefore began on a branch where the update had already been run.
- Yarn, pnpm and Bun were not tried, nor were library projects or a monorepo with several apps.
