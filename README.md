# full-stack-skills

Skills for AI coding agents: Angular, React, .NET and Python.

> The four skills are currently empty placeholders. Each will be written through the workflow below.

## Setup

You need Node.js 20.19 or later and the OpenSpec CLI:

```sh
npm install -g @fission-ai/openspec@1.15.0
```

The commands for Claude Code and Codex are already in the repo. OpenSpec collects anonymous usage data; set `OPENSPEC_TELEMETRY=0` to turn it off.

## Changing a skill

Every new or changed skill starts with a spec. For example, to write the Angular skill in Claude Code:

1. `/opsx:propose add-angular-skill` writes a proposal, specs and tasks to `openspec/changes/add-angular-skill/`.
2. Review those files and ask for edits until you agree with them.
3. `/opsx:apply add-angular-skill` writes `skills/angular/SKILL.md` and ticks off the tasks.
4. Review the skill.
5. `/opsx:archive add-angular-skill` merges the specs into `openspec/specs/` and archives the change. Do this before merging the pull request.

In Codex, use `$openspec-propose`, `$openspec-apply-change` and `$openspec-archive-change`.

Typos, formatting and repo tooling don't need a spec. See [AGENTS.md](AGENTS.md) for the full rules.

## Checks

CI validates the specs on every pull request. To run the same checks locally:

```sh
openspec validate --all --strict --no-interactive
openspec validate --archived --no-interactive
```

CI checks that specs are valid. It does not check that a skill change has a spec, so reviewers should.
