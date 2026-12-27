# Spec Delta

## ADDED Requirements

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

## MODIFIED Requirements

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
