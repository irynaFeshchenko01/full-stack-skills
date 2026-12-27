# Proposal

## Why

`skills/angular/SKILL.md` is an empty placeholder. The Angular team already maintains good agent skills, so writing our own would duplicate them. What they lack is guidance matched to the project's Angular version and a strict lazy-loading rule.

## What Changes

- Write the `angular` skill as a thin layer over the official [Angular skills](https://github.com/angular/angular/tree/main/skills/dev-skills).
- Link to the official skills for Angular 21 and 22 as Git submodules of [`angular/skills`](https://github.com/angular/skills), Angular's own mirror of that folder. No Angular files are copied into this repo.
- Use the official skills that match the project's Angular version.
- Lazy load every route, including the landing page. This overrides the official advice to load landing pages eagerly.
- Allow skills to link to third-party repos as submodules, which the `skill-format` spec does not cover today.

Out of scope:
- Editing the official content, or linking to skills for Angular 20 and older. The v20.3.36 and v19.2.25 releases checked do not contain the skills.
- Automatic updates of the submodules.
- Installing the skill from a zip download, which does not contain submodules.
- Rules for state management, UI libraries or folder structure.
- The React, .NET and Python skills.

## Capabilities

### New Capabilities

- `angular`: when the Angular skill triggers, how it matches the project's Angular version, and its lazy-loading rule.

### Modified Capabilities

- `skill-format`: supporting files may come from third-party submodules, which are linked by entry point instead of file by file.

## Impact

- `skills/angular/` gains `SKILL.md` content and two submodules. `.gitmodules` is new.
- Everyone who uses the Angular skill must fetch submodules, with `git clone --recurse-submodules` or `git submodule update --init`. This also applies to each new Git worktree.
- `README.md` and `AGENTS.md` are updated. CI does not change, because spec validation does not read the submodules.
