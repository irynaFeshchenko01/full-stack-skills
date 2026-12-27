# skill-format Specification

## Purpose
Defines the structure and metadata every skill in this repo has, so that agents can find, load and use each skill in the same way.

## Requirements

### Requirement: Skill location
Each skill SHALL be defined in `skills/<name>/SKILL.md`, where `<name>` is in kebab-case and at most 64 characters long.

#### Scenario: Valid location
- **WHEN** a skill named `angular` is added
- **THEN** it is defined in `skills/angular/SKILL.md`

#### Scenario: Name is not kebab-case
- **WHEN** a skill is added in `skills/Angular_Forms/`
- **THEN** it does not comply, and the folder must be renamed to `angular-forms`

### Requirement: Frontmatter
Each `SKILL.md` SHALL start with YAML frontmatter containing a non-empty `name` and `description`. The `name` MUST be the same as the skill's folder name.

#### Scenario: Matching name
- **WHEN** `skills/react/SKILL.md` has `name: react` and a non-empty `description`
- **THEN** its frontmatter complies

#### Scenario: Name differs from folder
- **WHEN** `skills/react/SKILL.md` has `name: react-hooks`
- **THEN** it does not comply

### Requirement: Description supports triggering
The `description` SHALL state both what the skill does and when an agent should use it, in at most 1024 characters.

#### Scenario: Agent can decide from the description alone
- **WHEN** an agent has read only the skill's `name` and `description`
- **THEN** it can tell whether the skill applies to the current request

#### Scenario: Description omits when to use the skill
- **WHEN** a description says only "Angular best practices"
- **THEN** it does not comply, because it does not say when to use the skill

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

### Requirement: Placeholders
An empty `SKILL.md` SHALL be treated as a placeholder for an unwritten skill and is exempt from the frontmatter, description and supporting file requirements.

#### Scenario: Empty file
- **WHEN** `skills/python/SKILL.md` is empty
- **THEN** it is a valid placeholder and not a usable skill

#### Scenario: Partly written file
- **WHEN** a `SKILL.md` has any content
- **THEN** it is no longer a placeholder and all requirements apply
