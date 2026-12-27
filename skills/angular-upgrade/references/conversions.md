# Optional conversions

None of these is needed to reach a version. Offer only those that the installed version has and that the project could still use. Run them one at a time.

## Code conversions

Run each with `npx ng generate @angular/core:<name>`. Use `--help` to see its options, such as `--path` for one folder.

| Name | What it does | From |
|---|---|---|
| `standalone` | Replaces NgModules with standalone components | 16 |
| `control-flow` | `*ngIf`, `*ngFor` and `ngSwitch` to `@if`, `@for` and `@switch` | 17 |
| `inject` | Constructor injection to `inject()` | 18 |
| `route-lazy-loading` | Eager routes to lazy routes | 18 |
| `signal-input-migration` | `@Input` to `input()` | 19 |
| `signal-queries-migration` | `@ViewChild` and similar to signal queries | 19 |
| `output-migration` | `@Output` to `output()` | 19 |
| `cleanup-unused-imports` | Removes unused imports from standalone components | 19 |
| `self-closing-tag` | `<app-user></app-user>` to `<app-user />` | 19 |
| `common-to-standalone` | `CommonModule` to single imports | 21 |
| `ngclass-to-class` | `ngClass` to `class` bindings | 21 |
| `ngstyle-to-style` | `ngStyle` to `style` bindings | 21 |
| `router-testing-module-migration` | Replaces `RouterTestingModule` in tests | 21 |
| `service` | `@Injectable` to `@Service` where possible | 22 |

- `standalone` has three modes. Run them in this order, and verify after each: `convert-to-standalone`, `prune-ng-modules`, `standalone-bootstrap`. Pass each with `--mode`.
- After `standalone-bootstrap`, check `main.ts` and `main.server.ts`. The conversion can drop `provideZoneChangeDetection()`, and with SSR it can leave the server importing the deleted `AppModule`.
- If the user picks both, run `standalone` before `route-lazy-loading`, which only handles standalone components.
- The signal conversions skip code they can't convert safely. Don't use `--best-effort-mode` unless the user asks.

## Tooling conversions

Run each with `npx ng update <package> --name <name>`.

| Package | Name | What it does | Installed major |
|---|---|---|---|
| `@angular/cli` | `use-application-builder` | Moves apps from webpack to the esbuild-based build system. Check custom webpack configuration first | 18 to 22 |
| `@angular/core` | `provide-initializer` | `APP_INITIALIZER` and similar to provider functions | 19 only |
| `@angular/core` | `router-current-navigation` | `getCurrentNavigation()` to the `currentNavigation` signal | 20 and 21 |
| `@angular/cli` | `migrate-karma-to-vitest` | Moves unit tests from Karma to Vitest | 22 |
| `@angular/cli` | `use-library-builder` | Moves libraries from `ng-packagr` to the new builder | 22.3 or newer |

These run only on the majors listed, because each Angular release carries only its own optional migrations. If the project has passed that major, offer to make the change by hand, or leave it out.

## Changes without a migration

These change how the app works, so treat each as its own project:

- `OnPush` change detection, by removing `ChangeDetectionStrategy.Eager` from one component at a time
- running without Zone.js, once components work with `OnPush`: https://angular.dev/guide/zoneless
- `strictTemplates: true`, fixing the errors it reports
