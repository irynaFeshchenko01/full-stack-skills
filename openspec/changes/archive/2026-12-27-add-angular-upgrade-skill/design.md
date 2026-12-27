# Design

## Context

See proposal.md for the motivation. These facts were checked on 2026-12-27 against the published packages and the Angular v22.3.4 source:

- `ng update` refuses to cross more than one major, and refuses to run on a dirty Git tree.
- Every major from 17 to 22 ships automated migrations in `@angular/core` and `@schematics/angular`.
- The official update guide is generated from one readable file, [`recommendations.ts`](https://raw.githubusercontent.com/angular/angular/v22.3.4/adev/src/app/features/update/recommendations.ts), with 16 to 37 entries for each of these majors.
- Each major needs a different TypeScript range, so TypeScript also moves step by step.

| Step | TypeScript | Node.js (CLI `engines`) | Main things to handle |
|---|---|---|---|
| 16 → 17 | >=5.2 <5.5 | ^18.13 or >=20.9 | `@` and `}` in templates are escaped; `@nguniversal` becomes `@angular/ssr` |
| 17 → 18 | >=5.4 <5.6 | ^18.19.1, ^20.11.1 or >=22 | HTTP modules become provider functions; new build system is offered |
| 18 → 19 | >=5.5 <5.9 | same as 18 | Standalone becomes the default; `standalone: false` is added where needed |
| 19 → 20 | >=5.8 <6.0 | ^20.19, ^22.12 or >=24 | `InjectFlags` and `TestBed.get` are replaced; `moduleResolution` becomes `bundler` |
| 20 → 21 | >=5.9 <6.1 | same as 20 | Control flow is converted; `provideZoneChangeDetection()` is needed to keep Zone.js |
| 21 → 22 | >=6.0 <6.1 | ^22.22.3, ^24.15 or >=26 | OnPush becomes the default (`Eager` is added); HTTP uses fetch (`withXhr` is added); `strictTemplates` becomes the default |

## Goals / Non-Goals

**Goals:**
- Use Angular's own tools and data, and add only the order, checks and decisions around them.
- Load the detail for one major at a time.

**Non-Goals:**
- Scripts of our own. The CLI and npm already provide the commands.
- Repeating the full official update guide.

## Decisions

### A separate skill named `angular-upgrade`

```
skills/angular-upgrade/
  SKILL.md                    rules, preflight, library check, loop, report
  references/v17.md … v22.md  one per target major, read when that step runs
  references/conversions.md   optional conversions, read at the end
```

An upgrade is rare and long, so it should not add to the everyday skill. The name `angular/upgrade` was requested, but `skill-format` allows only kebab-case names that match a folder directly under `skills/`.

Skills are installed separately, so the steps for project rules and version detection are repeated from `skills/angular/SKILL.md`. `angular` names the new skill as the place for upgrades; if it is not installed, `angular` tells the user and points to the official update guide.

### Our own short notes, linked to the official data

`skill-format` does not allow copies, and a submodule of `angular/angular` is about 685 MB. Each step file lists what the migrations do, what they miss and what to search for, in our own words. It links to `recommendations.ts` at the v22.3.4 tag for the full list. As in the official guide, an entry applies when its `necessaryAsOf` is above the current version and its `possibleIn` is not above the next one.

### Library check with npm metadata

1. List the direct dependencies, including dev dependencies, that have a dependency or peer dependency on `@angular/*` or `@angular-devkit/*`. Add tools that follow Angular's versions without declaring it, such as `angular-eslint`, and tools that limit the TypeScript version.
2. Leave out the packages Angular releases together with the framework. Other packages in the `@angular` scope, such as `@angular/fire` and `@angular/flex-layout`, are checked like any library.
3. For each major, use `npm view` to find the newest version whose range accepts it. A pre-release does not count.
4. A version must not be older than the one for the previous major. Old releases often declare an open range such as `>=16`, while newer ones of the same library stop at a tested major. `ngx-toastr` is an example: 20.0.5 accepts only 21, and 19.1.0 accepts 22 on paper.

A declared range is a claim, not proof, so the checks after each major still apply. An undeclared one is not enough to proceed: the user chose manual review for every library without a version that declares support.

### `ng update` for each major, `nx migrate` in Nx

For each major: update `@angular/core`, `@angular/cli` and the libraries that would otherwise conflict in one command, then the remaining libraries to the versions from the check, then make the manual changes, then verify. `ng update` needs a clean tree, so there may be commits in between. The last commit of each major is the one that passed the checks, which gives a point to return to.

### Continue while the checks pass

The user chose one agreement up front over a pause after each major. The agent stops only for a new failure it cannot fix safely, an unexpected conflict, or a decision that is the user's.

### Optional conversions come last

Running them during the upgrade would give a more modern result sooner, but would mix two kinds of change and make failures harder to trace.

## Risks / Trade-offs

- [One Node.js version may not work for the whole path] → 22.22.3 or a later 22.x satisfies the `engines` of every CLI from 16 to 22, but the official table does not list Node.js 22 for 16 and 17. A trial checks this. The fallback is to switch versions during the upgrade.
- [Runtime changes pass the build unnoticed] → Step files name them, and the report says what was not verified.
- [Many projects have an old library, so the upgrade often stops before it starts] → Accepted: the user asked for manual review in this case. All libraries are reported at once.
- [Step files become outdated when Angular releases new versions] → Links are fixed to a tag, and a new major needs a new change.
- [`nx migrate` works differently from `ng update`] → Kept to a short section, and covered by a trial.
- [Long upgrades fill the agent's context] → Only one step file is read at a time, and each major ends with a commit that a new session can continue from.
