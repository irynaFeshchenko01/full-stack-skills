# Proposal

## Why

Teams on Angular 16 to 21 need a safe way to reach Angular 22. The `angular` skill claims upgrades in its description but has no upgrade steps, and the official guidance it links to covers only optional code conversions. Angular 20 and older no longer get security fixes.

## What Changes

- Add a separate skill, `angular-upgrade`, that moves a project from Angular 16–21 to any later major up to 22.
- The agent upgrades one major at a time with Angular's own automated migrations, and verifies build, tests and lint after each one.
- Before upgrading, the agent checks that every third-party library that depends on Angular has a compatible version for each major on the path. If all do, no manual review of libraries is needed. If any does not, nothing changes until the user has reviewed it.
- The upgrade keeps the app's behavior. Afterwards the agent offers Angular's optional code conversions and runs only those the user picks.
- The `angular` skill hands major-version upgrades over to the new skill.

Out of scope:
- AngularJS, versions before 16, versions after 22, and downgrades.
- Replacing or removing a library without the user's decision.
- Minor and patch updates, which the `angular` skill still covers.
- Changing the official guidance in `skills/angular/.upstream/`.

## Capabilities

### New Capabilities

- `angular-upgrade`: when the upgrade skill applies, and how an agent checks, performs and verifies an upgrade between Angular majors.

### Modified Capabilities

- `angular`: no longer triggers for upgrades to another major version.

## Impact

- New files in `skills/angular-upgrade/`. `skills/angular/SKILL.md` and `README.md` are updated.
- Skills are installed separately, so users who want upgrades must install the new skill too.
- No new submodules or CI changes.
