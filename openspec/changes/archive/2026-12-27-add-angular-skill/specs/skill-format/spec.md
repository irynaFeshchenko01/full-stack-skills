# Spec Delta

## ADDED Requirements

### Requirement: Third-party material
A skill MAY use third-party material by linking to its repository as a Git submodule in a subfolder. The submodule MUST point to the original publisher's repository, and the material MUST NOT be copied into this repo. A `SKILL.md` inside a submodule is a supporting file, not a skill of this repo, and agents MUST NOT list it as a separate skill.

#### Scenario: Submodule contains its own skills
- **WHEN** `skills/angular/.upstream/v22/angular-developer/SKILL.md` comes from a submodule
- **THEN** the location, frontmatter and description requirements do not apply to it

#### Scenario: Agent lists the available skills
- **WHEN** Claude Code or Codex loads the `angular` skill's folder
- **THEN** it lists `angular` and none of the skills inside the submodules

#### Scenario: Files are copied
- **WHEN** a skill's folder contains committed copies of another project's skill files
- **THEN** the skill does not comply

#### Scenario: Skill needs different behavior
- **WHEN** a skill needs to differ from the third-party material
- **THEN** the difference is written in the skill's own `SKILL.md`

## MODIFIED Requirements

### Requirement: Supporting files
Detailed reference material that is needed only for some requests SHALL be kept in separate files inside the skill's folder. `SKILL.md` MUST link to each file by relative path and say when to read it. For a third-party submodule, `SKILL.md` MUST link to each entry point instead of each file.

#### Scenario: Reference needed for one topic
- **WHEN** a skill has detailed material that only applies to migrations
- **THEN** the material is in its own file, and `SKILL.md` links to it and says to read it for migrations

#### Scenario: Unlinked file
- **WHEN** a skill's folder contains a reference file that `SKILL.md` does not link to
- **THEN** the skill does not comply

#### Scenario: Third-party submodule
- **WHEN** `SKILL.md` links to a submodule's own `SKILL.md`, which links to 40 reference files
- **THEN** the skill complies without linking to those 40 files itself
