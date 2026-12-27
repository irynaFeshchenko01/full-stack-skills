# Design

## Context

See proposal.md for the motivation. The official skills are two folders, `angular-developer` (a `SKILL.md` and its references) and `angular-new-app` (one `SKILL.md`). They are written in `angular/angular`, and the Angular team publishes that folder to a small mirror, `angular/skills`, with branches and tags for each release. There is no npm package.

## Goals / Non-Goals

**Goals:**
- Our rules apply whenever the official guidance is used.
- No Angular files are committed to this repo.

**Non-Goals:**
- Supporting installs that do not use Git.

## Decisions

### One `angular` skill with nested submodules

```
.gitmodules
skills/angular/
  SKILL.md              our rules and links
  .upstream/v21/         submodule of angular/skills
  .upstream/v22/         submodule of angular/skills
```

Only `angular` triggers, so an agent cannot load the official guidance without our rules. The folder name starts with a dot because Codex searches skill folders recursively: it listed the official skills when the folder was named `upstream`, and skips hidden folders. Claude Code lists only `angular` either way.

Installing the official skills beside ours would need no submodules, but an agent could load `angular-developer` alone and follow its eager-loading advice.

### Submodules of the mirror

A submodule of `angular/angular` would download about 685 MB to use one folder; the mirror is about 1 MB. An npm workspace with Git dependencies was also considered, but it puts the files in `node_modules`, outside the skill's folder.

### One submodule per major version, at a release

| Folder | Mirror tag | Commit |
|---|---|---|
| `v21` | `21.2.28+sha-cd822a9` | `c923783396b6bebeda672ca8f3947bd8af6a48e5` |
| `v22` | `22.3.4+sha-ce8c867` | `b5d48f0ca5857934829a2b41b0656928a659932f` |

The mirror has several tags per version, one for each Angular commit. These two were built from the commits that Angular released as v21.2.28 and v22.3.4. Branch tips are not used, because `22.3.x` already covers features missing from v22.3.4. A single version would be simpler, but the official text does not label every API with its minimum version.

### Updating is a manual Git step

To update, check out a newer mirror tag inside the submodule and commit the new link. `README.md` gives the commands. A script is not needed, because Git records the source and commit, and `git submodule status` shows whether a checkout matches.

### Order of precedence in `SKILL.md`

The user's request, then our rules, then the official guidance. `SKILL.md` names the official files that show eager routes, so the agent expects the conflict: `loading-strategies.md`, `define-routes.md`, `data-resolvers.md`, `route-guards.md` and `show-routes-with-outlets.md`.

## Risks / Trade-offs

- [Someone clones without submodules, or adds a worktree, and the guidance folders are empty] → `README.md` gives the setup command, and the agent reports the missing guidance.
- [Zip downloads and some skill installers leave submodules out] → Documented as unsupported.
- [The Angular team removes or renames the mirror] → Existing clones keep working. New ones would need a new source.
- [Another tool may list the nested skills, or skip hidden folders when reading] → Checked in Claude Code and Codex only.
- [A lazy landing page adds a request on first load] → Accepted for consistency. The user can still ask for an eager route.
- [Guidance for unsupported versions may be wrong] → The agent checks APIs against the installed packages.
