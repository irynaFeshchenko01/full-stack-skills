---
name: angular-upgrade
description: Upgrades Angular projects from version 16-21 to a later major version, up to 22, one major at a time with Angular's official migrations. Checks third-party libraries first, verifies build, tests and lint after each major, and keeps the app's behavior. Use when the user wants to upgrade, update or migrate a project to a newer Angular major, or asks whether or how that is possible. Do not use for new features or fixes in an Angular project, for creating an app, for AngularJS (1.x), or for upgrading other frameworks such as React.
---

# Angular upgrade

This skill moves a project from Angular 16–21 to a later major, up to 22. Angular's own migrations do most of the work. This skill sets the order, the checks and the points where the user decides.

Follow instructions in this order:

1. The user's request
2. The project's rules
3. This file and its references
4. The official Angular documentation

If the user only asks whether an upgrade is possible, do steps 1 to 4 without changing the project, report, and stop.

## 1. Check the project's own rules

Project rules are the skills and instruction files that belong to the project you are working on. Existing code is not a rule.

**Find them** before giving advice or changing anything. In each folder from the one you are changing up to the project's root, look for these, and use all that exist:

- `CLAUDE.md` or `AGENTS.md`
- `.claude/skills/*/SKILL.md` or `.agents/skills/*/SKILL.md`

Search the disk, including hidden folders. Don't rely on your list of loaded skills, because a project skill with the same name as this one may be missing from it. Read the descriptions of the skills you find, then read in full those that are relevant to an upgrade. Ignore installed copies of this skill. If project rules disagree with each other, the one nearest to the code you are changing wins.

**Compare them** with this file on the topics the upgrade needs, such as commits, branches, commands and dependencies. If only one side covers a topic, follow it.

**When they conflict,** stop before changing anything. Describe both rules and ask which to use, with the project's rule as the default. Ask about all conflicts together. The order above sets the default answer; it is not a reason to skip the question.

- Don't ask if the user's request or an earlier answer already settles it.
- If you can't ask, or the user has no preference, follow the project's rule and mention the conflict in your reply.

## 2. Find the versions

**Current version.** Use the first of these that exists:

1. The `version` in `node_modules/@angular/core/package.json`, in the folder nearest to the app. In a monorepo, look in the app's folder first, then its parents.
2. The version of `@angular/core` in the lockfile.
3. The range for `@angular/core` in `package.json`.

`ng version` can report a globally installed CLI, so don't rely on it.

**Target.** Use the major the user names, or 22 if they name none.

- The current major must be 16 to 21, and the target a later major up to 22. Otherwise say that this skill does not support it, and change nothing.
- If the target is no longer supported by the Angular team, warn the user before starting that it gets no security fixes, then follow their choice. On 27 December 2026, 20 and older were out of support, and support for 21 was due to end in June 2027. Check the current state at https://angular.dev/reference/releases.

## 3. Preflight

Check all of these before changing anything, and report every problem together.

| Check | If it fails |
|---|---|
| `git status --porcelain` is empty | Stop and ask the user to commit or set the changes aside. Never discard or stash them yourself |
| Node.js suits every major on the path (table below) | Say which version is needed. Don't change the user's Node.js installation without asking |
| Dependencies are installed | Install them with the project's package manager and lockfile |
| Build, tests and lint pass | Record each failure as the baseline, and ask whether to continue |
| The project has tests | Warn that only the build can show problems |

Take the build, test and lint commands from `package.json` and `angular.json`. Run tests once, without watch mode and in a headless browser, for example `ng test --watch=false --browsers=ChromeHeadless` with Karma. Skip commands the project doesn't have, and note it for the report.

| Major | Node.js | TypeScript |
|---|---|---|
| 17 | ^18.13 or >=20.9 | >=5.2 <5.5 |
| 18 | ^18.19.1, ^20.11.1 or >=22 | >=5.4 <5.6 |
| 19 | ^18.19.1, ^20.11.1 or >=22 | >=5.5 <5.9 |
| 20 | ^20.19, ^22.12 or >=24 | >=5.8 <6.0 |
| 21 | ^20.19, ^22.12 or >=24 | >=5.9 <6.1 |
| 22 | ^22.22.3, ^24.15 or >=26 | >=6.0 <6.1 |

If one installed version suits every major on the path, use it throughout. `ng update` moves TypeScript and Zone.js along.

## 4. Check third-party libraries

Do this before any upgrade, for every major on the path, not only the target.

**Which packages.** Check every direct dependency and dev dependency, in every `package.json` of the workspace, that:

- has `@angular/*` or `@angular-devkit/*` in its `peerDependencies` or `dependencies`
- follows Angular's versions without declaring it, such as `angular-eslint` and `@angular-eslint/*`
- limits the TypeScript version, such as `typescript-eslint`
- imports `@angular/core` in its installed files without declaring it. Its support can't be determined

Leave out packages that don't depend on Angular, and those Angular releases together with the framework: `core`, `common`, `compiler`, `compiler-cli`, `forms`, `router`, `animations`, `platform-*`, `localize`, `service-worker`, `upgrade`, `language-service`, `elements`, `cli`, `build`, `ssr`, `material` and `cdk` in the `@angular` scope, `@angular-devkit/*` and `@schematics/angular`. Other packages in the `@angular` scope, such as `@angular/fire` and `@angular/flex-layout`, are libraries like any other. `@nguniversal/*` is replaced by a migration in 17.

**Which versions.** List the published versions with the ranges they declare:

```sh
npm view "<package>@>=0.0.0" version peerDependencies --json
```

For each major, take the newest stable version whose range accepts it. Match the ranges of `@angular/core` or `@angular-devkit/*`, and of `typescript`. For a package that follows Angular's versions, take the same major. Pre-releases don't count. Nor does a version that works in practice but doesn't declare support.

Never plan a downgrade. Old releases often declare an open range, such as `>=16`, while newer ones stop at the majors they were tested with. If the only version that accepts a major is older than the installed one, or than the one for the previous major, the library has no version for that major.

**What to do with the result:**

| Result | What to do |
|---|---|
| Every library has a version for every major | Put the versions in the plan. Don't ask for a review of libraries |
| A library has no version for at least one major, even an intermediate one | Manual review |
| You can't determine it, for example because a private package can't be looked up | Manual review |

**Manual review.** Change nothing until the user has decided. Report all such libraries in one message, with the majors that are missing and where the project uses the library. Offer these options for each:

- replace it, naming a candidate if you know one
- remove it
- keep it and override its peer dependency, at the risk that it fails to build or run
- stop at the last major that every library supports

If you can't ask, report the libraries and end there. Don't start the upgrade, not even up to the last major that works.

## 5. Agree on the plan

**Write the plan as a message before the first change to the project, in every session,** also when nobody can answer. The step is not done until that message is written; mentioning the plan in the final report does not count.

Present one plan: the majors, the library versions for each, the Node.js version, the branch, the manual work you already know of, and a warning if the target is out of support. Read the step files in step 6 for the majors on the path only as far as you need to find that work.

**Stop here and ask for agreement**, even if nothing is in the way. The request to upgrade is not agreement to the plan, because the user has not seen it yet. Don't create the branch or run `ng update` before the user answers. If the user already agreed to a plan, carry on.

- Ask once. After that, don't ask again before each major.
- If you can't ask, and preflight passed and nothing needs a decision, start once the plan is written.

Work on a branch other than the default one. Create one, such as `chore/angular-22`, unless the user is already on a suitable branch.

## 6. Upgrade one major at a time

Never skip a major. For each one, in order:

1. **Read its step file**, and only that one:

   | Moving to | Read |
   |---|---|
   | 17 | [v17.md](references/v17.md) |
   | 18 | [v18.md](references/v18.md) |
   | 19 | [v19.md](references/v19.md) |
   | 20 | [v20.md](references/v20.md) |
   | 21 | [v21.md](references/v21.md) |
   | 22 | [v22.md](references/v22.md) |

2. **Update** Angular together with the libraries whose installed version doesn't accept the new major, here for 18:

   ```sh
   npx ng update @angular/core@18 @angular/cli@18 <library>@<version>
   ```

   Include `@angular/material@18`, or `@angular/cdk@18` without Material, if the project uses it. Commit the result before any further `ng update`, because it needs a clean tree. Then update the remaining libraries to the versions from step 4.

   If a library's own migrations fail while the packages were updated, run them again with `npx ng update <library> --migrate-only --from <old version> --to <new version>`.

3. **Make the manual changes** from the step file that affect the project. Search the code for each item instead of guessing. The file links to the full official list; check it if something fails that the file doesn't explain.

4. **Verify**: build, tests and lint, compared with the baseline. Also check that `npm ls @angular/core`, or the same in the project's package manager, shows a single version. A library's own dependency can pull in a second copy of Angular without any error. Treat that as a conflict.

5. **Commit** once there are no new failures. The last commit of each major must be one that passed. Then continue with the next major without asking.

**Rules during the upgrade:**

- Don't use `--force`, `--legacy-peer-deps` or `overrides` unless the user agreed to it. If an update stops on a conflict that step 4 didn't find, stop and ask.
- Don't run optional migrations or modernize code. `ng update` lists optional migrations when it runs without a terminal; if it asks, select none. Note them for step 7.
- Keep what the migrations add to preserve behavior, such as `standalone: false`, `ChangeDetectionStrategy.Eager`, `withXhr()`, `strictTemplates: false` and `$safeNavigationMigration()`.
- If a migration converts code by itself, keep the result and mention it in the report.
- Fix a new failure in the code it comes from. Never delete, skip or loosen a test that passed before. Changing how a test sets up or waits is fine if it still checks the same thing.
- If the only fix changes what the app does, stop. Explain the failure and the options, and don't start the next major.

**Nx.** If the workspace has an `nx.json`, upgrade with Nx instead of `ng update`. Each Nx version moves the workspace to one Angular version, so the newest Nx that accepts a major usually goes past it. Use the newest stable release in this range:

| Angular | Nx |
|---|---|
| 17 | 17.1 to 19.0 |
| 18 | 19.1 to 20.1 |
| 19 | 20.2 to 21.1 |
| 20 | 21.2 to 22.2 |
| 21 | 22.3 to 23.0 |
| 22 | 23.1 or newer |

If that skips an Nx major, go through the newest release of each one in between.

```sh
npx nx migrate <nx-version>
# check that package.json has the intended Angular major, then install dependencies
npx nx migrate --run-migrations
```

Before running the migrations, check that `migrations.json` includes those of `@angular/core` for this major. Delete the file afterwards. The step files, verification and commits stay the same.

**Continuing an earlier upgrade.** The installed version and the commits show how far it got. Repeat steps 2 and 3, and continue from the last major that passed.

## 7. Offer optional conversions

Do this only once the target has been reached and verified. Read [conversions.md](references/conversions.md), and list the conversions that the installed version has and the project could use. Run only those the user picks, one at a time, each with its own verification and commit. If you can't ask, list them and run none.

## 8. Report

End with a report, also if you stopped early:

- the versions the project went through, and the branch
- libraries that were updated, replaced, removed or overridden
- manual changes, and conversions that a migration made by itself
- what was not verified, such as behavior in the browser, or lint if the project has none
- deprecated APIs that are left, and the optional conversions that were not run
- if you stopped early: the last major that passed its checks, and what blocks the next one
