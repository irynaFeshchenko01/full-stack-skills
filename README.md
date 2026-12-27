# full-stack-skills

Skills for AI coding agents: Angular, React, .NET and Python.

> The Angular skills are ready to use: `angular` for everyday work on Angular 16 to 22, and `angular-upgrade` for moving a project from Angular 16–21 to a later major version, up to 22. Install both if you want upgrades. The React, .NET and Python skills are empty placeholders, and each will be written through the workflow below.

## Install

You need Node.js 22.20 or later. This command asks which skills and which coding agents to install for, and makes the skills available in all your projects:

```sh
npx skills add https://github.com/irynaFeshchenko01/full-stack-skills/tree/main/skills -g
```

Keep `/tree/main/skills` in the link. Without it, the menu also offers this repo's internal OpenSpec skills.

To install without questions, name the skills and agents:

```sh
npx skills add https://github.com/irynaFeshchenko01/full-stack-skills/tree/main/skills -g \
  --skill angular angular-upgrade -a claude-code -a codex -y
```

| Action | Command |
|---|---|
| See what is installed | `npx skills list -g` |
| Check for newer versions | `npx skills check -g` |
| Update | `npx skills update -g angular angular-upgrade` |
| Remove | `npx skills remove -g angular angular-upgrade` |

Without names, `update` updates every skill that the tool installed globally, including those from other repos, and `remove` asks which to remove. Start a new agent session after a change.

These commands use the open source [skills](https://github.com/vercel-labs/skills) CLI, which collects usage data. Set `DISABLE_TELEMETRY=1` to turn that off.

### Update notifications on macOS

From a clone of this repo, turn on a daily check at 10:00 that notifies you when an installed skill has a newer version. It never updates anything itself.

```sh
scripts/update-notifier.sh install     # turn on, or repair after changing Node.js versions
scripts/update-notifier.sh check       # check now
scripts/update-notifier.sh uninstall   # turn off
```

## Setup

This section is only for changing the skills. To use them, see [Install](#install).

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

## Publishing

A new version can be installed only after it is merged to `main`, because the install link points to that branch. Pull requests publish nothing, and there is no package to release. After each merge, the Install workflow installs, updates and removes them from GitHub to check that this works.

When a new skill is finished, add its name to the commands under [Install](#install).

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

CI validates the specs on every pull request. It tests the installation only after a merge to `main`, so run that check locally before merging:

```sh
openspec validate --all --strict --no-interactive
openspec validate --archived --no-interactive
scripts/test-install.sh
```

CI checks that specs are valid. It does not check that a skill change has a spec, so reviewers should.
