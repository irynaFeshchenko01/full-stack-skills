# Differences from the v21 guidance

Collected on 2026-12-27 for task 1.2. The notes in `skills/angular/references/` are based on this list.

Sources:

- **T**: published type definitions of 16.0.0 to 21.2.28, every minor release and the last patch. Stability comes from `@developerPreview` and `@experimental`.
- **C**: Angular's `CHANGELOG.md`.
- **D**: Angular's docs at tags 17.3.12, 18.2.14 and v19.2.25, and 16.2.12 for v16.
- **A**: an app generated with that version's CLI, or the CLI's own option schema.
- **B**: a build that was run.

## APIs

"Preview" also covers "experimental".

| API or syntax | First version | Preview | Stable | Source |
|---|---|---|---|---|
| `signal`, `computed`, `untracked` | 16.0 | 16 | 17 | T, D |
| `toSignal`, `toObservable` | 16.0 | 16-19 | 20 | T, C, D |
| `takeUntilDestroyed` | 16.0 | 16-18 | 19 | T, C |
| `effect` | 16.0 | 16-19 | 20 | T, C |
| `@if`, `@for`, `@switch`, `@defer` | 17.0 | 17 | 18 | C, D |
| `input` | 17.1 | 17-18 | 19 | T, D |
| `model`, `viewChild` and the other signal queries | 17.2 | 17-18 | 19 | T, D |
| `output`, `outputToObservable` | 17.3 | 17-18 | 19 | T, D |
| `HostAttributeToken` | 17.3 | - | 17.3 | T |
| `@let` | 18.1 | 18 | 19 | C |
| `linkedSignal` | 19.0 | 19 | 20 | T, D |
| `resource`, `rxResource` | 19.0 | 19-21 | - | T, D |
| `httpResource` | 19.2 | 19-21 | - | T, C |
| `afterRenderEffect` | 19.0 | 19 | 20 | T |
| `afterNextRender` | 16.2 | 16-19 | 20 | T |
| `afterEveryRender` (was `afterRender`) | 20.0 | - | 20 | T, C |
| Signal forms (`@angular/forms/signals`) | 21.0 | 21 | - | T, C |
| `@angular/aria` | 21.0 | | | npm |
| `styleUrl`, and `styles` as a string | 17.0 | - | 17 | T, C |
| `standalone: true` as the default | 19.0 | - | 19 | C, A |
| `animate.enter`, `animate.leave` | 20.2 | - | 20.2 | C |
| `provideAnimationsAsync` | 17.0 | 17 | 18 | T |
| `withViewTransitions` | 17.0 | 17-20 | | T |
| `RedirectCommand`, and `redirectTo` as a function | 18.0 | - | 18 | T, C |
| `inject()` in `loadComponent` and `loadChildren` | 20.1 | - | 20.1 | C |
| `routerOutletData` | 19.0 | - | 19 | T, C |
| `events` on form controls | 18.0 | - | 18 | T, C |
| `HttpClient` without `provideHttpClient()` | 21.0 | - | 21 | C |
| `withEventReplay` | 18.0 | 18 | 19 | T |
| Render mode per route, incremental hydration | 19.0 | 19 | 20 | T, D |
| `provideClientHydration` | 16.0 | 16 | 17 | T, D |
| Zoneless change detection | 18.0 | 18.0-20.1 | 20.2 | T, C |
| `@default never` | 21.2 | - | 21.2 | C |
| `as` on `@else if` | 20.2 | - | 20.2 | C |
| Template literals in templates | 19.2 | - | 19.2 | C |
| `ExperimentalIsolatedShadowDom` | after 20 | | | T |

`resource` takes `request` on 19 and `params` from 20. `rxResource` takes `loader` on 19 and `stream` from 20 (T).

## CLI and defaults

| | 16 | 17 | 18 | 19 | 20 | Source |
|---|---|---|---|---|---|---|
| Node.js | ^16.14, >=18.10 | ^18.13, >=20.9 | ^18.19.1, ^20.11.1, >=22 | same as 18 | ^20.19, ^22.12, >=24 | npm `engines` |
| `ng new` creates | NgModule | standalone | standalone | standalone | standalone | A |
| Component files | `x.component.ts` | same | same | same | `x.ts` | A |
| Build builder | `browser` (webpack) | `application` | `application` | `application` | `application` from `@angular/build` | A |
| Test runner | Karma | Karma | Karma | Karma | Karma | A |
| zone.js | yes | yes | yes | yes | yes | A |
| `--ssr` | no | yes | yes | yes | yes | A |
| `--ai-config` | no | no | no | no | 20.2 | A |
| `ng mcp` | no | no | no | no | 20.1 | A |
| `ng add tailwindcss` built in | no | no | no | no | no | A |
| Tailwind CSS | 3 | 3 | 3 | 3 or 4 | 4 | B for 16-19, peer range |

Tailwind 4 on Angular 19 failed on Node.js 20.17 and built on 24.22 (B).

## v21 reference files checked

| File | Differs on 16-20 |
|---|---|
| angular-animations | Yes: `animate.enter`, `provideAnimationsAsync` |
| angular-aria | Yes: package is missing |
| cli | Yes: builder names, `ng add tailwindcss`, output path on 16 |
| component-harnesses | No |
| component-styling | Yes: `styles` and `styleUrl` on 16, `ExperimentalIsolatedShadowDom` |
| components | Yes: control flow, `standalone`, names |
| creating-services, defining-providers, di-fundamentals, hierarchical-injectors, injection-context | Only `HttpClient` needing `provideHttpClient()` |
| data-resolvers | Yes: `toSignal`, `input`, `RedirectCommand` |
| define-routes | No, except the rules in `SKILL.md` |
| e2e-testing | No. It describes Angular's own repository |
| effects | Yes: `effect`, `afterRenderEffect`, `viewChild` |
| host-elements | Yes: `HostAttributeToken`, signals on 16 |
| inputs, outputs | Yes |
| linked-signal, resource | Yes |
| loading-strategies | Yes: `inject()` in loaders |
| mcp | Yes: needs CLI 20.1 |
| navigate-to-routes | No |
| reactive-forms | Yes: `events`, `@for` |
| rendering-strategies | Yes: hydration features, packages |
| route-animations | Yes |
| route-guards | Yes: `RedirectCommand` |
| router-lifecycle | No |
| router-testing | No |
| show-routes-with-outlets | Yes: `routerOutletData` |
| signal-forms | Yes: package is missing |
| signals-overview | Yes: `effect`, all signals on 16 |
| tailwind-css | Yes |
| template-driven-forms | Yes: control flow |
| testing-fundamentals | Yes: Vitest, zoneless |
