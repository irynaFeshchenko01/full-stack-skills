# full-stack-skills

Skills for AI coding agents, one per stack. Every new or changed skill starts from an approved spec, managed with [OpenSpec](https://github.com/Fission-AI/OpenSpec).

## Layout

- `skills/<name>/SKILL.md`: the skills themselves. An empty file is a placeholder.
- `openspec/specs/`: current, agreed specs, one folder per capability.
- `openspec/changes/`: changes in progress. Finished ones are in `openspec/changes/archive/`.
- `openspec/config.yaml`: this project's rules for writing proposals, specs and tasks.
- `.claude/`, `.agents/`: OpenSpec commands and skills. These are generated: run `openspec update` rather than editing them.

## Workflow

| Step | Claude Code | Codex |
|---|---|---|
| 1. Explore an unclear idea (optional) | `/opsx:explore` | `$openspec-explore` |
| 2. Write the proposal, specs and tasks | `/opsx:propose` | `$openspec-propose` |
| 3. **Stop and wait for the user's approval** | | |
| 4. Do the tasks | `/opsx:apply` | `$openspec-apply-change` |
| 5. Merge the specs and archive the change | `/opsx:archive` | `$openspec-archive-change` |

- Do not create a skill, or change what a skill does, without an approved change in `openspec/changes/`.
- A request to write or change a skill is a request to start at step 2. It is not approval of the spec.
- If the work needs to diverge from the spec, update the spec first.
- Archive on the same branch as the change, after review and before merge.

No spec is needed for changes that leave a skill's behavior the same: typos, formatting, broken links, repo docs and tooling.

## Authoring a skill

Every skill must comply with the [skill-format spec](openspec/specs/skill-format/spec.md). In short:

- Put it in `skills/<name>/SKILL.md`, with a kebab-case name of at most 64 characters.
- Start with YAML frontmatter containing `name` (same as the folder) and `description`.
- In the description, say what the skill does and when to use it, in at most 1024 characters.
- Move detail that only some requests need into separate files in the skill's folder. Link to each from `SKILL.md` and say when to read it.
- An empty `SKILL.md` is a placeholder. Once it has any content, all of the above applies.

If this summary and the spec disagree, follow the spec.

## Checks

Run these before finishing. CI runs the same ones:

```sh
openspec validate --all --strict --no-interactive
openspec validate --archived --no-interactive
```
