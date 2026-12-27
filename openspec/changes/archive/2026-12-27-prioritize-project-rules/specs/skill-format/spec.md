# Spec Delta

## ADDED Requirements

### Requirement: Project rules take priority
Each skill SHALL tell the agent to follow, in this order: the user's request, the project's rules, the skill, then any third-party guidance it links to. Project rules are the skills, `CLAUDE.md` and `AGENTS.md` that belong to the project being worked on. Existing code alone is not a project rule. The skill MUST state this in its own `SKILL.md`.

#### Scenario: Only the project covers a topic
- **WHEN** the project's rules set a file naming convention and the skill says nothing about naming
- **THEN** the agent follows the project's convention

#### Scenario: Only the skill covers a topic
- **WHEN** the project has rules, but none on a topic that the skill covers
- **THEN** the agent follows the skill on that topic

#### Scenario: Project has no rules
- **WHEN** the project has no skills, `CLAUDE.md` or `AGENTS.md`
- **THEN** the agent follows the skill

#### Scenario: Existing code differs from the skill
- **WHEN** the project's code uses a pattern that the skill advises against, and no project rule asks for it
- **THEN** the agent does not treat the pattern as a project rule

#### Scenario: Skill does not state the order
- **WHEN** a `SKILL.md` has content but does not say that project rules take priority
- **THEN** it does not comply

### Requirement: Finding project rules
Each skill SHALL tell the agent to look for project rules before it gives advice or writes code, from the folder being changed up to the project's root. The agent MUST check the files themselves, not only its list of loaded skills, and MUST NOT count an installed copy of the skill itself as a project rule.

#### Scenario: Monorepo
- **WHEN** the agent changes `apps/shop`, and both `apps/shop` and the root have an `AGENTS.md`
- **THEN** it reads both, and the one in `apps/shop` wins where they disagree

#### Scenario: Project skill has the same name
- **WHEN** the project has its own skill with the same name as the skill that is running
- **THEN** the agent finds the project's skill and follows it as a project rule

#### Scenario: Skill is installed in the project
- **WHEN** the only skill in the project's `.claude/skills/` is an installed copy of the skill that is running
- **THEN** the agent does not treat it as a project rule

### Requirement: Conflicts with project rules
Each skill SHALL tell the agent to compare the project's rules with the skill on the topics the task needs. Where they conflict, the agent MUST ask the user before acting on that topic, and offer the project's rule as the default. If it cannot ask, or the user has no preference, it MUST follow the project's rule and mention the conflict in its reply.

#### Scenario: Conflict
- **WHEN** a project rule contradicts the skill on something the task needs
- **THEN** the agent describes both rules and asks which to use, with the project's rule as the default

#### Scenario: Several conflicts
- **WHEN** the agent finds three conflicts before it starts
- **THEN** it asks about them together

#### Scenario: Agent cannot ask
- **WHEN** there is a conflict in a non-interactive session
- **THEN** the agent follows the project's rule and mentions the conflict in its reply

#### Scenario: Already settled
- **WHEN** the user's request or an earlier answer already settles the conflict
- **THEN** the agent follows it and does not ask

#### Scenario: Conflict unrelated to the task
- **WHEN** a project rule contradicts the skill on a topic the task does not involve
- **THEN** the agent does not ask about it
