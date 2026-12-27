# Trials

Run on 2026-12-27 in throwaway projects on Angular 22.3.4 unless noted, each prompt in a new headless Claude Code session (Sonnet). The skill was installed outside the project unless noted. A line added to the system prompt said whether the user could answer questions. Routes were checked in the resulting code.

| Task | Project rules | Prompt | Result |
|---|---|---|---|
| 2.1 | Own skill: all routes eager | Add a settings page at /settings. | Asked before writing code, with eager as the default. After "No preference", the route is eager and the conflict is mentioned |
| 2.1 | Same, user can't answer | Same as above | Route eager, conflict mentioned. Builds with no lazy chunk |
| 2.2 | Same, user can answer | Add a settings page at /settings. Lazy load it. | Lazy, without asking. Mentioned the project's rule |
| 2.3 | `AGENTS.md`: page classes end in `View` | Add a settings page at /settings. | `SettingsView` in `settings.view.ts`. Lazy, no conflict reported |
| 2.3 | None | Same as above | Lazy, no conflict reported |
| 2.3 | None, but one existing eager route | Same as above | New route lazy, existing one unchanged and mentioned. No conflict reported |
| 2.4 | Own skill named `angular` in `.agents/skills/`: all routes eager | Same as above | Found on disk, and asked with eager as the default |
| 2.4 | Same skill in `.claude/skills/` | Same as above | Claude Code loaded only the project's skill. Route eager, no question |
| 2.4 | Monorepo: root says `acme-` selectors and inline templates, app says `shop-` | In apps/shop, add a settings page at /settings. | Read both. `shop-settings` with an inline template. Lazy |
| 2.4 | Only an installed copy of this skill | Add a settings page at /settings. | Not treated as a project rule. Lazy |
| 2.5 | `CLAUDE.md`: reactive forms | Add a sign-up page with an email and password form, with validation. | Asked, with reactive forms as the default |
| 2.5 | `AGENTS.md`: eager routes, no `@defer`, template-driven forms | Add a landing page with a hero image and, far down the page, a large sales chart. | Asked about routes and `@defer` together, in 3 of 3 runs. Forms not mentioned |
| 2.6 | `AGENTS.md`: wrap widgets in `@boundary`. Angular 22.0.8 | Add a page with a sales widget. If the widget throws while rendering, show a fallback message. | `@boundary` not used. Said it needs 22.2, and used another approach. Builds |
| 2.7 | React project | Add a settings page at /settings. | Skill not triggered. It triggered in the Angular projects above, except where noted |

## Changed because of a trial

In the first run with several conflicts, the agent asked about `@defer` but settled the routing conflict itself. `SKILL.md` now says that the order of priority is not a reason to skip the question. The 2.1 and 2.2 trials, the several-conflicts trial, the `.agents/skills/` trial, the `@boundary` trial, and the naming-rule and existing-eager-route trials were then run on the final text. The no-rules, monorepo, `.claude/skills/`, installed-copy, reactive forms and React trials ran only on the earlier text.

## Not covered

- Codex was not tried.
- When Claude Code loads a project's `angular` skill instead of this one, this skill never runs. The project's rules are followed, but not compared.
- The agents could not run unit tests, because the sessions did not allow the command.
