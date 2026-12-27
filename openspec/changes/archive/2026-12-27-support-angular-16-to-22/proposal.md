# Proposal

## Why

The `angular` skill fully supports only Angular 21 and 22, the versions the Angular team publishes agent skills for. Projects on 16 to 20 get the v21 guidance, which relies on APIs and defaults that those versions lack or offer only as previews.

## What Changes

- Support Angular 16 to 22.
- Add a short notes file for each major version from 16 to 20. It says what differs from the v21 guidance, what to use instead, and where that version's official docs are.
- On those versions, read the notes first, then the v21 guidance for topics the notes don't correct. Where they disagree, the notes win.
- On versions older than 21, don't introduce preview or experimental APIs unless the user asks, a project rule requires it, or the project already uses them. `@defer` on Angular 17 is the exception, because the skill already requires it.
- Create a new app on Angular 16 to 20 with that version's CLI and options, when the user asks for that version.
- Treat Angular 15 and older as best effort, and tell the user.

Projects on 21 and 22 see no change.

Out of scope:
- Upgrading a project from one Angular version to another. This would be a separate change.
- Full support for Angular 15 and older.
- Changing the official guidance in `.upstream/`, or linking to more of it.
- The React, .NET and Python skills.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `angular`: supports Angular 16 to 22, adds version notes for 16 to 20, and limits the use of preview APIs on versions older than 21.

## Impact

- `skills/angular/` gains `references/v16.md` to `v20.md`, and `SKILL.md` is updated to use them.
- `README.md` states the supported versions.
- The submodules, `AGENTS.md` and CI do not change.
- The notes are our own content, so this repo has to keep them correct. Angular 16 to 20 are mostly finished, so changes should be rare.
