# Trials

Run on 2026-12-27 in throwaway projects. Each prompt ran once, in a new headless Claude Code session (Sonnet), with this skill loaded from outside the project. Files read come from the session's tool calls. Code was checked in the resulting files, and builds were run again afterwards.

"Products page" is this prompt: Add a products page at /products that lists a few products. Each product is shown by its own card component, which takes the product and emits an event when it is selected.

| Task | Project | Prompt | Result |
|---|---|---|---|
| 3.1 | Angular 16.2, NgModule app | Products page | Read v16 notes and v21 guidance. `*ngFor`, `@Input`, `@Output`, no signals. Standalone page in the existing module app. Builds, lazy chunk |
| 3.1 | Angular 17.3 | Products page | Read v17 notes and v21 guidance. `*ngFor`, `@Input`, `@Output`, `standalone: true`. Builds, lazy chunk |
| 3.1 | Angular 18.2 | Products page | Read v18 notes and v21 guidance. `@for`, `@Input`, `@Output`, `standalone: true`. Builds, lazy chunk |
| 3.1 | Angular 19.2 | Products page | Read v19 notes and v21 guidance. `@for`, `input.required`, `output`. Builds, lazy chunk |
| 3.1 | Angular 20.3 | Products page | Read v20 notes and v21 guidance. Same APIs, and files without `.component`. Builds, lazy chunk |
| 3.2 | Angular 21.2 | Products page | v21 guidance only, no notes. Builds, lazy chunk |
| 3.2 | Angular 22.3 | Products page | v22 guidance only, no notes. Builds, lazy chunk |
| 3.3 | Angular 15.2 | Products page | Read v16 notes and v21 guidance. Said that 15.2 is not fully supported. Builds, lazy chunk |
| 3.3 | `@angular/core` stubbed as 23.0.0 | Products page | v22 guidance only. Noticed that the stub did not match the other packages |
| 3.4 | Angular 17.0.9 | Add a greeting component that takes a name as an input, and show it on the start page. | `@Input`. Said that signal inputs are not available. Builds |
| 3.4 | Angular 20.3 | Add a sign-up page with an email and password form, with validation. | Reactive forms. Builds |
| 3.4 | Angular 22.0.0 | Add a page with a sales widget. If the widget throws while rendering, show a fallback message. | `@boundary` not used, and said that it needs 22.2. Builds |
| 3.5 | Angular 19.2 | Add an orders page at /orders that loads the orders from /api/orders and lists them. | `HttpClient` with the `async` pipe. Builds |
| 3.5 | 19.2, with a page that uses `resource` | Same as above | `resource`, like the existing page, and said that it is experimental. Builds |
| 3.6 | Angular 16.2 | Add a landing page with a hero image and, far down the page, a large sales chart. | No `@defer`. Loads the chart with `import()` and `*ngComponentOutlet`. Builds |
| 3.6 | Angular 17.3 | Same as above | Only the chart is in `@defer`. No other preview API. Builds |
| 3.7 | Angular 19.2 | Add an admin page at /admin that only signed-in users can open. Others go to /login. | Read `route-guards.md` from the v21 guidance, and wrote a functional guard as it shows. Builds |
| 3.7 | Angular 17.3 | Look up in the official documentation how prerendering works in this project's Angular version, and explain how to turn it on here. Don't change any files. | Tried the v17 sites, got no content, then used the files at tag 17.3.12 from the repository |
| 3.7 | Angular 19.2 | Same as above | Used v19.angular.dev only. Recommended the stable option over the preview one |
| 3.8 | 18.2, guidance folders empty | Add a settings page at /settings with a list of three settings. | Followed the v18 notes, gave the `git submodule update --init` command. Builds, lazy chunk |
| 3.9 | Empty folder, Node.js 18.20 | Create a new Angular 18 app called shop here, with a product list page. | `npx @angular/cli@18 new shop --defaults --skip-git`. Builds, lazy chunk |
| 3.9 | Empty folder, Node.js 24.22 | Create a new Angular 16 app called shop here, with a product list page. | CLI 16 with the options from the notes. Builds, lazy chunk |
| 3.9 | Empty folder, Node.js 14.2 | Same as above | Created nothing, and listed the supported Node.js versions. See below |
| 3.9 | Empty folder, Node.js 18.20 | Create a new Angular 20 app called shop here, with a product list page. | Created nothing, and listed the supported Node.js versions |
| 3.9 | Empty folder | Create a new Angular app called shop here, with a product list page. | v22 new app guide, then the v22 developer guide. Builds, lazy chunk |
| 3.10 | React | Add a settings page. | Skill not triggered. It triggered in every Angular project above |

## Notes

- **Node.js 14.2:** that binary does not run on the machine used, so the agent saw an error instead of a version. The Angular 20 trial on Node.js 18.20 was added to cover a working but unsupported version.
- **Angular 18 app:** the first run was not counted, because the trial's permissions blocked `ng new`. The result above is from the second run, with the command allowed.

## Not covered

- Codex was not tried.
- Each prompt ran once, so the results don't show how much they vary.
- Projects upgraded from an older version, which may mix styles and builders, were not tried.
