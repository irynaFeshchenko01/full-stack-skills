# angular Specification

## Purpose

Defines when the Angular skill applies and what an agent does once it has loaded it: follow the official Angular guidance and this skill's version notes for the project's version, and lazy load every route.

## Requirements

### Requirement: Triggering
The skill SHALL trigger for work on Angular (version 2 or newer) applications and libraries, and for creating new Angular applications. It MUST NOT trigger for upgrades to another Angular major version, for AngularJS 1.x or for other frameworks.

#### Scenario: Work in an Angular project
- **WHEN** the user asks for a settings page in a project that depends on `@angular/core`
- **THEN** the skill triggers

#### Scenario: New Angular app
- **WHEN** the user asks to create a new Angular app
- **THEN** the skill triggers

#### Scenario: Upgrade to another major
- **WHEN** the user asks to upgrade an Angular 18 project to Angular 22
- **THEN** the skill does not trigger, because the `angular-upgrade` skill covers it

#### Scenario: React project
- **WHEN** the user asks for a new page in a React project
- **THEN** the skill does not trigger

#### Scenario: AngularJS project
- **WHEN** the user asks to fix a controller in an AngularJS 1.x project
- **THEN** the skill does not trigger

### Requirement: Version detection
Before giving guidance or writing code, the agent SHALL determine the project's Angular version. It MUST prefer the installed `@angular/core` nearest to the code being changed, then the lockfile, then the range in `package.json`.

#### Scenario: Installed version differs from the range
- **WHEN** `package.json` allows `^21.0.0` and the installed `@angular/core` is 21.2.28
- **THEN** the agent uses 21.2.28

#### Scenario: Dependencies are not installed
- **WHEN** `node_modules` is missing and the lockfile resolves `@angular/core` to 22.3.4
- **THEN** the agent uses 22.3.4

#### Scenario: New app
- **WHEN** the agent has just created a new Angular app
- **THEN** it reads the version that was installed before it writes further code

### Requirement: Supported versions
The skill SHALL support Angular 16 to 22. On 21 and 22 it SHALL use only the official guidance for the project's major version. On 16 to 20 it SHALL use the version notes for the project's major version together with the v21 guidance. For other versions it SHALL use the nearest supported major's guidance, and for versions older than 16 it MUST tell the user that the version is not fully supported.

#### Scenario: Angular 22
- **WHEN** the project runs Angular 22.x
- **THEN** the agent uses only the v22 guidance

#### Scenario: Angular 21
- **WHEN** the project runs Angular 21.x
- **THEN** the agent uses only the v21 guidance

#### Scenario: Angular 16 to 20
- **WHEN** the project runs Angular 18.x
- **THEN** the agent uses the v18 notes and the v21 guidance, and no other version's notes

#### Scenario: Older version
- **WHEN** the project runs Angular 15 or older
- **THEN** the agent uses the v16 notes and the v21 guidance, and tells the user that the version is not fully supported

#### Scenario: Newer version
- **WHEN** the project runs Angular 23 or newer
- **THEN** the agent uses the v22 guidance

#### Scenario: New app with no version requested
- **WHEN** the user asks for a new app without naming a version
- **THEN** the agent uses the v22 guidance to create it, then the guidance for the version that was installed

### Requirement: API availability
The agent MUST NOT use an API that the project's Angular version does not provide. When the project is not on Angular 21 or 22, or the guidance or version notes name a minimum version, the agent SHALL check the API against the installed `@angular/core` or the relevant Angular package before using it.

#### Scenario: Guidance is newer than the project
- **WHEN** the project runs Angular 20 and the v21 guidance recommends an API that Angular 20 lacks
- **THEN** the agent uses an alternative that Angular 20 provides

#### Scenario: Minimum minor version
- **WHEN** the project runs Angular 22.0 and the guidance says `@boundary` requires 22.2
- **THEN** the agent does not use `@boundary`

#### Scenario: Minimum minor version in the notes
- **WHEN** the project runs Angular 17.0 and the v17 notes say that `input()` requires 17.1
- **THEN** the agent uses the `@Input` decorator

### Requirement: Version notes
The skill SHALL provide notes for each major version from 16 to 20 that say how it differs from the v21 guidance and what to use instead. The agent SHALL read the notes for the project's version before the v21 guidance. Where they disagree, the notes win.

#### Scenario: Notes correct the official guidance
- **WHEN** the project runs Angular 16, the v21 guidance shows `@for` and signal inputs, and the user asks for a list page
- **THEN** the agent uses `*ngFor` and `@Input`

#### Scenario: Topic the notes don't correct
- **WHEN** the project runs Angular 19 and the notes don't correct the v21 guidance on route guards
- **THEN** the agent follows the v21 guidance on route guards

#### Scenario: Official guidance is not fetched
- **WHEN** the project runs Angular 18 and the v21 guidance folder is empty
- **THEN** the agent follows the v18 notes and the docs they link to, and gives the command that fetches the guidance

### Requirement: Documentation for the project's version
On Angular 16 to 20, when the agent needs official documentation, it SHALL use the documentation for the project's major version. It MUST NOT rely on angular.dev without a version, which describes the latest release.

#### Scenario: Version with its own docs site
- **WHEN** the project runs Angular 19 and the agent needs more detail on a topic
- **THEN** it reads the v19 documentation

#### Scenario: Version without a docs site
- **WHEN** the project runs Angular 17, whose docs address redirects to the latest version
- **THEN** the agent reads the v17 documentation from the Angular repository, as the v17 notes say

### Requirement: Preview APIs
On versions older than 21, the agent MUST NOT introduce an API that is in developer preview or experimental in the project's version, unless the user asks for it, a project rule requires it, or the project already uses it. `@defer` on Angular 17 is exempt, because the "Deferred content" requirement covers it.

#### Scenario: Preview API in the official guidance
- **WHEN** the project runs Angular 19, doesn't use `resource`, and the v21 guidance recommends it for loading data
- **THEN** the agent loads the data with a stable API

#### Scenario: Project already uses the API
- **WHEN** the project runs Angular 19 and already loads data with `resource`
- **THEN** the agent may use `resource` for a new page

#### Scenario: Deferred content on Angular 17
- **WHEN** the agent adds a large chart far down a page in an Angular 17 project
- **THEN** it uses `@defer`, although it is in developer preview

### Requirement: New app on an older version
When the user asks for a new app on Angular 16 to 20, the agent SHALL create it with that major version's CLI, and use only options which that CLI supports.

#### Scenario: Older version requested
- **WHEN** the user asks for a new Angular 18 app
- **THEN** the agent creates it with the Angular 18 CLI, and then uses the guidance for Angular 18

#### Scenario: Node.js version is not supported
- **WHEN** the user asks for a new Angular 16 app and the installed Node.js version is not supported by Angular 16
- **THEN** the agent tells the user which Node.js versions are supported

### Requirement: Lazy-loaded routes
Every application route that renders a component SHALL be lazy loaded, including the landing page, child routes and not-found pages. This rule overrides the official guidance. Only an explicit request from the user or a project rule overrides it.

#### Scenario: Landing page
- **WHEN** the agent adds a home page at the root path
- **THEN** the route uses `loadComponent`, although the official guidance recommends eager loading

#### Scenario: Feature area
- **WHEN** the agent adds an admin area with two child pages
- **THEN** the area uses `loadChildren` and each child page uses `loadComponent`

#### Scenario: Eager example in the official guidance
- **WHEN** the agent follows an official example that sets `component` on a route
- **THEN** it writes the route with `loadComponent` instead

#### Scenario: User asks for an eager route
- **WHEN** the user explicitly asks for one route to load eagerly
- **THEN** the agent makes that route eager and keeps the others lazy

#### Scenario: Version without standalone lazy loading
- **WHEN** the project runs Angular 13 or older, which has no `loadComponent`
- **THEN** the agent uses `loadChildren` with an NgModule

#### Scenario: Routes defined in a test
- **WHEN** the agent defines routes only inside a unit test
- **THEN** those routes may be eager

#### Scenario: Project rule asks for eager routes
- **WHEN** a project rule says that landing pages load eagerly, and the user chose that rule, has no preference, or cannot be asked
- **THEN** the landing page route is eager and the other routes are lazy

### Requirement: Existing eager routes
The agent SHALL point out existing eager routes that it finds while working on routing, and MUST NOT convert them unless the user asks.

#### Scenario: Adding a route beside eager ones
- **WHEN** the user asks for a new route in a file that has eager routes
- **THEN** the new route is lazy, the existing ones are unchanged, and the agent mentions them

### Requirement: Deferred content
On Angular 17 or newer, the agent SHALL use `@defer` for heavy content it adds that is not visible on first load. It MUST NOT defer content that is visible on first load.

#### Scenario: Heavy content below the fold
- **WHEN** the agent adds a large chart far down a page
- **THEN** it puts the chart in a `@defer` block

#### Scenario: Content visible on first load
- **WHEN** the agent adds a page's main heading and hero image
- **THEN** it does not defer them

### Requirement: Lazy loading is verified
After adding or changing routes, the agent SHALL build the application and confirm that each new lazy route has its own lazy chunk. If the build cannot run, it MUST say that this was not verified.

#### Scenario: Component is also imported eagerly
- **WHEN** a new route's component has no lazy chunk because another file imports it statically
- **THEN** the agent removes the static import, or tells the user why it must stay

### Requirement: Official guidance source
The official guidance SHALL come from the Angular team's own repository, linked at an exact commit for each major version it is used from, which are 21 and 22. This repo MUST NOT contain copies of it.

#### Scenario: Fetching the guidance
- **WHEN** a user clones this repo with its submodules
- **THEN** the v21 and v22 guidance is present and identical to the linked commits

#### Scenario: Angular publishes new guidance
- **WHEN** the Angular team updates its skills
- **THEN** the skill keeps using the linked commit until someone updates the link in this repo

### Requirement: Missing guidance
If the official guidance for the project's version has not been fetched, the agent SHALL say so and give the command that fetches it. It MUST still follow this skill's own rules, and use the documentation on angular.dev for the rest.

#### Scenario: Cloned without submodules
- **WHEN** the project runs Angular 22 and the v22 guidance folder is empty
- **THEN** the agent tells the user to run `git submodule update --init` in this repo, and still lazy loads the routes it adds

### Requirement: Project rules in Angular work
The skill SHALL give the project's rules priority over its own rules and the official Angular guidance, as the `skill-format` spec defines. A project rule does not override the API availability requirement: if it needs an API that the project's Angular version lacks, the agent MUST NOT use that API and MUST tell the user.

#### Scenario: Project skill requires eager routes
- **WHEN** the user asks for a new page and a project skill says that all routes load eagerly
- **THEN** the agent asks which rule to use, with eager loading as the default

#### Scenario: Eager routes in a non-interactive session
- **WHEN** the same project is used in a session where the agent cannot ask
- **THEN** the new route is eager, and the agent mentions that the skill recommends lazy loading

#### Scenario: Project rules don't mention routing
- **WHEN** the project's `AGENTS.md` only sets a naming convention for components
- **THEN** the agent follows the convention and lazy loads the new route

#### Scenario: Project differs from the official guidance
- **WHEN** the project's `CLAUDE.md` requires reactive forms and the official guidance recommends signal forms
- **THEN** the agent treats it as a conflict, with reactive forms as the default

#### Scenario: Project skill named angular
- **WHEN** the project has its own skill named `angular`
- **THEN** the agent finds it and follows it as a project rule

#### Scenario: Project rule needs a missing API
- **WHEN** a project rule requires `@boundary` and the project runs Angular 22.0
- **THEN** the agent does not use `@boundary`, and tells the user that it requires 22.2
