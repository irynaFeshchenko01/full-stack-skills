# Design

## Context

See proposal.md for the motivation. `angular/skills` has branches and tags for 21.x and 22.x only. For older versions, Angular has published release-specific docs, but no agent skills.

## Goals / Non-Goals

**Goals:**
- An agent reads at most one notes file per task.
- Every statement in the notes can be traced to a published package, changelog or official doc.

**Non-Goals:**
- Teaching topics that the v21 guidance already covers correctly.

## Decisions

### Notes that correct the v21 guidance

```
skills/angular/
  SKILL.md
  references/v16.md ... v20.md   our notes, one per major version
  .upstream/v21, v22             unchanged
```

Much of the v21 guidance, such as dependency injection, guards and reactive forms, also applies to older versions, so the notes contain only the differences. Alternatives considered:

- A full guide per version: more precise, but about five times the content to write and maintain.
- Links to versioned docs only: least work, but it needs network access and leaves the agent to work out the differences.
- One file with a table for all versions: less repetition, but the agent would load four versions it doesn't need, and could mix them up.

Each file stands alone, even where that repeats a line from the next version's file.

### Same sections in every file

1. Defaults: standalone or NgModule, naming, change detection, builder and test runner
2. Don't use: what the v21 guidance recommends, and what to use instead, with minor versions
3. Preview or experimental
4. Creating an app: command, options and supported Node.js versions
5. Docs

### Order of priority

The user's request, the project's rules, `SKILL.md`, the version notes, then the official guidance. This keeps the order that `skill-format` requires, because the notes are part of the skill.

### Preview APIs are avoided on older versions only

An API can exist in the installed package and still change in the next minor release, so checking that it exists is not enough. On 21 and 22 the official guidance decides; it recommends signal forms on 21, for example. `@defer` on Angular 17 stays, because the current spec already requires it there.

### Where the docs are

Checked on 2026-12-27:

| Version | Source | Why |
|---|---|---|
| 18, 19, 20 | `https://v<major>.angular.dev` | Each responds with content |
| 17 | `adev/src/content` in `angular/angular`, tag `17.3.12` | `v17.angular.io` redirects to the latest docs, and `v17.angular.dev` does not respond |
| 16 | `aio/content` in `angular/angular`, tag `16.2.12` | `v16.angular.io` returns an almost empty page without a browser |

The notes link to these and copy nothing. A submodule of `angular/angular` was rejected in the `add-angular-skill` change because of its size.

### How the facts are checked

API existence and stability come from the type definitions of the last release of each major: 16.2.12, 17.3.12, 18.2.14, 19.2.25 and 20.3.36. Their comments mark `@developerPreview` and `@experimental`. Template syntax and minor versions come from Angular's changelog. CLI options come from running that version's `ng new --help`, and Node.js versions from the `engines` field.

## Risks / Trade-offs

- [The notes contain a mistake] → Each fact is checked as above, and an app on every version is built in the trials.
- [The notes miss a difference] → The agent still checks APIs against the installed packages.
- [A v21 submodule update adds advice that the notes don't correct] → `README.md` says to compare the notes when updating v21.
- [The agent skips the notes and reads only the v21 guidance] → `SKILL.md` puts the notes first in the version table, and the trials check which files were read.
- [Old versions need an old Node.js version] → The trials run them with `npx -p node@<version>`.
