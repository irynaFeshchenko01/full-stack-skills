# full-stack-skills

Skills for AI coding agents: Angular, React, .NET and Python.

> The Angular skills are ready to use: `angular` for everyday work on Angular 16 to 22, and `angular-upgrade` for moving a project from Angular 16–21 to a later major version, up to 22. Install both if you want upgrades. The React, .NET and Python skills are empty placeholders, and each will be written through the workflow below.

## Setup

The `angular` skill uses the Angular team's official skills for Angular 21 and 22, linked as Git submodules. For Angular 16 to 20 it adds notes of its own, in `skills/angular/references/`. Clone with them included:

```sh
git clone --recurse-submodules https://github.com/irynaFeshchenko01/full-stack-skills.git
```

In an existing clone, or in each new worktree, run:

```sh
git submodule update --init
```

A zip download of this repo does not include the submodules, so the `angular` skill is incomplete there.

To change skills, you also need Node.js 20.19 or later and the OpenSpec CLI:

```sh
npm install -g @fission-ai/openspec@1.15.0
```

The commands for Claude Code and Codex are already in the repo. OpenSpec collects anonymous usage data; set `OPENSPEC_TELEMETRY=0` to turn it off.

## Changing a skill

Every new or changed skill starts with a spec. For example, to write the React skill in Claude Code:

1. `/opsx:propose add-react-skill` writes a proposal, specs and tasks to `openspec/changes/add-react-skill/`.
2. Review those files and ask for edits until you agree with them.
3. `/opsx:apply add-react-skill` writes `skills/react/SKILL.md` and ticks off the tasks.
4. Review the skill.
5. `/opsx:archive add-react-skill` merges the specs into `openspec/specs/` and archives the change. Do this before merging the pull request.

In Codex, use `$openspec-propose`, `$openspec-apply-change` and `$openspec-archive-change`.

Typos, formatting and repo tooling don't need a spec. See [AGENTS.md](AGENTS.md) for the full rules.

## Updating the official Angular skills

`skills/angular/.upstream/v21` and `v22` each point to one release of [angular/skills](https://github.com/angular/skills). To move `v22` to a newer release:

1. Find the first 7 characters of the commit that Angular released, here for v22.3.4:

   ```sh
   git ls-remote https://github.com/angular/angular refs/tags/v22.3.4
   ```

2. Check out the `angular/skills` tag that ends with those characters, and stage the new link:

   ```sh
   git -C skills/angular/.upstream/v22 fetch --tags
   git -C skills/angular/.upstream/v22 checkout 22.3.4+sha-ce8c867
   git add skills/angular/.upstream/v22
   ```

Then review what changed upstream. After updating `v21`, also compare it with the notes in `skills/angular/references/`, because they correct the v21 guidance for Angular 16 to 20. If it affects what the `angular` skill does, start with a spec.

## Checks

CI validates the specs on every pull request. To run the same checks locally:

```sh
openspec validate --all --strict --no-interactive
openspec validate --archived --no-interactive
```

CI checks that specs are valid. It does not check that a skill change has a spec, so reviewers should.
