# Proposal

## Why

The repo is about to gain four stack skills, and nothing says what a valid skill looks like. Agreeing on the format first keeps the skills consistent and makes sure agents can find and load them.

## What Changes

- Define the format every skill in `skills/` follows: location, frontmatter, description and supporting files.
- Exempt empty `SKILL.md` files, so the existing placeholders stay valid until they are written.
- Add an "Authoring a skill" section to `AGENTS.md` that points to the spec.

Out of scope:
- Content for the Angular, React, .NET and Python skills.
- A script that checks skills against this format.

## Capabilities

### New Capabilities

- `skill-format`: the structure and metadata every skill in this repo must have.

### Modified Capabilities

None.

## Impact

- `AGENTS.md` gains one section.
- Every later skill change must comply with this spec.
- The four placeholder files are not changed.
