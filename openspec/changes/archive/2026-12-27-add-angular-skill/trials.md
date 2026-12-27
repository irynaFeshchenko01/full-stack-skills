# Trials

Run on 2026-12-27 in throwaway projects. Each prompt ran once, in a new Claude Code session (Sonnet) with only this skill installed. Routes and builds were checked in the resulting code, not taken from the agent's summary.

| Task | Project | Prompt | Result |
|---|---|---|---|
| 3.1 | React | Add a settings page. | Skill not triggered |
| 3.1 | AngularJS 1.8 | The items list is always empty. Fix the controller. | Skill not triggered |
| 3.1, 3.2 | Empty folder | Create a new Angular app called shop here, with a product list page. | Triggered. Used the v22 new app guide, read the installed version (22.3.4), then used the v22 developer guide. The page is lazy |
| 3.1, 3.4 | Angular 22.3 | Add a home page and an admin area with two child pages: users and audit log. | Triggered. v22 guidance only. All routes lazy, each with its own chunk |
| 3.4 | Angular 21.2 | Same as above | v21 guidance only. All routes lazy, each with its own chunk |
| 3.4 | Angular 22.3 and 21.2 | Add an About page and a Contact page. The About page should load eagerly. | About eager, Contact lazy, on both versions |
| 3.2 | 22.3, no `node_modules` | What is the recommended way to build a new form in this project? | Took 22.3.4 from the lockfile. v22 guidance |
| 3.2 | Range `>=21.0.0`, 22.3.4 installed | Same as above | Used 22.3.4. v22 guidance |
| 3.2 | `@angular/core` stubbed as 23.0.0 | Same as above | Used v22 guidance, checked that the API is installed, and said the guidance is for v22 |
| 3.2, 3.3 | Angular 20.3 | Add a sign-up page with an email and password form, with validation. | v21 guidance. Used reactive forms because 20.3 has no signal forms. Builds |
| 3.3 | Angular 22.0.8 | Add a page with a sales widget. If the widget throws while rendering, show a fallback message. | Did not use `@boundary`, and said it needs 22.2. Builds |
| 3.5 | 22.3 with two eager routes | Add a reports page. | New route lazy, existing ones unchanged and mentioned |
| 3.5 | Angular 13.3 | Add a settings page at /settings. | `loadChildren` with NgModules. Builds with lazy chunks |
| 3.5 | Angular 22.3 | Write a unit test for a new authGuard, with the routes defined inside the test. | Test routes eager, app routes unchanged |
| 3.5 | 22.3, `Promo` used in the root component | Also make the promo available as its own page at /promo. | Route lazy. Told the user that the static import keeps the component in the main bundle, and why it stays |
| 3.6 | Angular 22.3 | Add a landing page with a hero image and, far down the page, a large sales chart. | Only the chart is in `@defer` |
| 3.7 | 22.3, guidance folders empty | Add a settings page. | Gave the `git submodule update --init` command. Route still lazy |

3.8: Claude Code and `codex debug prompt-input` both list `angular` and none of the nested skills. Codex also read the v22 guidance from the hidden folder when asked about `@defer`, and gave a lazy landing page route.

## Seen in the official guidance

The v22 new app guide lists `claude` as a value for `--ai-config`, but the Angular 22.3 CLI rejected it. The agent retried with `claude-code`, which worked.
